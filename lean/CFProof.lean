import CFNat
namespace SmallCF
set_option maxHeartbeats 1500000
variable {D H a b k A B m N s U p : Nat}
variable {t y w c d : Int}

def Witness (m p D s a b U : Nat) (c d : Int) : Prop :=
  ∃ t y : Int,
    0 < t ∧ t ≤ U ∧ 0 < y ∧
    (c*t+d*y)^2 = (m:Int)*p + 1 ∧
    0 < (a:Int)*t-b*y ∧
    (((a:Int)*t-b*y)^2-(D:Int)*y^2=(a:Int)*s ∨
      ((a:Int)*t-b*y)^2-(D:Int)*y^2= -((a:Int)*s))

private theorem oriented (ht : t ≤ U) (hy : 0 < y)
    (h0 : (c*t+d*y)^2=(m:Int)*p+1) (h1 : 0 < (a:Int)*t-b*y)
    (h2 : ((a:Int)*t-b*y)^2-(D:Int)*y^2=(a:Int)*s ∨
      ((a:Int)*t-b*y)^2-(D:Int)*y^2= -((a:Int)*s)) :
    Witness m p D s a b U c d := by
  have hb : 0 ≤ (b:Int)*y := Int.mul_nonneg (by omega) (by omega)
  have hp : 0 < (a:Int)*t := by omega
  have ha : 0 < (a:Int) := by
    by_cases h : a=0
    · simp [h] at hp
    omega
  exact ⟨t,y,Int.pos_of_mul_pos_right hp ha,ht,hy,h0,h1,h2⟩

private theorem flip (ht : t ≤ U) (ht' : -t ≤ U) (hw : w ≠ 0)
    (h0 : (c*t+d*w)^2=(m:Int)*p+1)
    (h1 : 0 < w → 0 < (a:Int)*t-b*w)
    (h1' : w < 0 → (a:Int)*t-b*w < 0)
    (h2 : ((a:Int)*t-b*w)^2-(D:Int)*w^2=(a:Int)*s ∨
      ((a:Int)*t-b*w)^2-(D:Int)*w^2= -((a:Int)*s)) :
    Witness m p D s a b U c d := by
  by_cases h : 0 < w
  · exact oriented ht h h0 (h1 h) h2
  have hn := h1' (by omega)
  refine oriented (t:= -t) (y:= -w) ht' (by omega) ?_ ?_ ?_
  · rw [show c*(-t)+d*(-w)= -(c*t+d*w) by grind]
    grind
  · rw [Int.mul_neg,Int.mul_neg]
    omega
  rw [show ((a:Int)*(-t)-b*(-w))^2=((a:Int)*t-b*w)^2 by grind,show (-w)^2=w^2 by grind]
  exact h2

private theorem step_sign {z χ : Int}
    (ht : y ≤ U) (hy : 0 < y) (hw : w ≠ 0)
    (h0 : (c*y+d*w)^2=(m:Int)*p+1)
    (h1 : 0 < w → 0 < z*y-b*w)
    (h1' : w < 0 → z*y-b*w < 0)
    (h2 : (z*y-b*w)^2-(D:Int)*w^2=z*s ∨
      (z*y-b*w)^2-(D:Int)*w^2= -(z*s))
    (h3 : (z=(a:Int) ∧ χ=c) ∨ (z= -(a:Int) ∧ χ= -c)) :
    Witness m p D s a b U χ d := by
  rcases h3 with ⟨rfl,rfl⟩|⟨rfl,rfl⟩
  · exact flip ht (by omega) hw h0 h1 h1' h2
  apply flip (t:=-y) (w:=w) (by omega) (by omega) hw
  · rw [show (-c)*(-y)=c*y by grind];exact h0
  · rw [show (a:Int)*(-y)= -(a:Int)*y by grind];exact h1
  · rw [show (a:Int)*(-y)= -(a:Int)*y by grind];exact h1'
  rw [show (a:Int)*(-y)= -(a:Int)*y by grind]
  rw [Int.neg_mul (a:Int) (s:Int)] at h2
  omega

private theorem not_zero {m : Nat} (hm : 0 < m) : Nat.beq m 0=false := by
  apply Bool.eq_false_iff.mpr
  intro h
  rw [Nat.beq_eq] at h
  omega

theorem walk_sound (hm : 0 < m) (hp : 100000 < p) (he : p%m=N%m)
    (hx : CubeNatural.Audit.test m p = false)
    (hs : 0 < s) (hsH : 4*s ≤ H)
    (hl : (H:Int)^2 ≤ 4*D) (hu : 4*(D:Int) < ((H:Int)+1)^2)
    (i : Nat)
    (ha : 0 < a) (haH : 4*a < 3*H) (hb : (a:Int) ∣ (b:Int)^2-(D:Int))
    (hW : Witness m p D s a b U c d) :
    walk m N s H D i a b U c d = false := by
  induction i generalizing a b U c d with
  | zero =>
    obtain ⟨t,y,ht,ht',_⟩ := hW
    have hU : 0 < U := by omega
    rw [walk,not_zero hU,not_zero ha]; rfl
  | succ i ih =>
    obtain ⟨t,y,ht,ht',hy,h0,hv,hn⟩ := hW
    have hU : 0 < U := by omega
    let k := (H+(b+b)+a)/(a+a)
    let B := a*k-b
    let A := (D-B*B+(B*B-D))/a
    let V := (U+U)/(k+k-1)
    let v := (a:Int)*t-b*y
    let w := (k:Int)*y-t
    let c' := c*(k:Int)+d
    let χ := if B*B<D then -c' else c'
    let z := if B*B<D then -(A:Int) else (A:Int)
    have hz : (z=(A:Int) ∧ χ=c') ∨ (z= -(A:Int) ∧ χ= -c') := by
      unfold z χ
      split <;> simp
    obtain ⟨hk,hlo,hhi,hB⟩ := round (a:=a) (b:=b) (k:=k) (B:=B) ha haH rfl rfl
    obtain ⟨hZ,hdiv⟩ := exactA (A:=A) ha hb hB rfl
    change (B:Int)^2-(D:Int)=(a:Int)*z at hZ
    have hA : (B:Int)^2-(D:Int)=(a:Int)*A ∨ (B:Int)^2-(D:Int)= -((a:Int)*A) := by
      rw [hZ]
      rcases hz with ⟨h,_⟩|⟨h,_⟩
      · rw [h];exact Or.inl rfl
      · rw [h,Int.mul_neg]; exact Or.inr rfl
    have hvw : v=(B:Int)*y-a*w := by rw [hB]; unfold v w; grind
    have hu' := nextA (by omega) (by omega) hl hu (by omega) (by omega) hA
    change v^2-(D:Int)*y^2=(a:Int)*s ∨ v^2-(D:Int)*y^2= -((a:Int)*s) at hn
    have pos : 0 < (a:Int)*s := Int.mul_pos (by omega) (by omega)
    have v0 : 0 < v := hv
    have low : -((a:Int)*s) ≤ v^2-(D:Int)*y^2 := by omega
    have high : v^2-(D:Int)*y^2 ≤ (a:Int)*s := by omega
    have hlin := linear_lower (by omega) (by omega) (by omega) (by omega) hl hy v0 low
    obtain ⟨_,hres⟩ := residual (by omega) (by omega) (by omega) hl hu hy hlin low high
      (by omega) (by omega) hvw
    have hlift : (c'*y+(-c)*w)^2=(m:Int)*p+1 := by
      rw [show c'*y+(-c)*w=c*t+d*y by unfold c' w;grind];exact h0
    rw [walk, Bool.or_eq_false_iff]
    refine ⟨?_,?_⟩
    · rw [not_zero hU,not_zero ha]; rfl
    change ((!Nat.beq (Nat.mod s A) 0 || last m N s A c') &&
      walk m N s H D i A B V χ (-c)) = false
    rw [Bool.and_eq_false_iff]
    by_cases hw : w=0
    · left
      rw [hw,Int.mul_zero,Int.add_zero] at hlift
      rw [hw,Int.mul_zero,Int.sub_zero] at hvw
      rw [hvw] at hn
      obtain ⟨hpA,hAy⟩ := final_value ha hs hy hA hn
      exact terminal hm hp he hx hpA hy hAy hlift
    right
    have hV : y ≤ (V:Int) := nextU hk (by rfl : w=(k:Int)*y-t) ht' hres
    obtain ⟨hz2,hzpos,hzneg⟩ := linear_step (by omega) (by omega) hy hlin hvw hn hZ
    have hwit := step_sign hV hy hw hlift hzpos hzneg hz2 hz
    have pa : 0 < A := by
      obtain ⟨x,j,_,_,pj,_,g,_⟩ := hwit
      have hbj := Int.mul_nonneg (Int.natCast_nonneg B) (Int.le_of_lt pj)
      by_cases hg : A=0
      · rw [hg,Int.natCast_zero,Int.zero_mul] at g
        omega
      exact Nat.pos_of_ne_zero hg
    exact ih pa (by omega) hdiv hwit

#print axioms walk_sound
end SmallCF

