import Defs

/-!
# Error of one finite expansion step

All terms are integers. Subset ratios are compared after taking floored,
scaled roots using CubeRatio.bracket. The index check ensures that every
shift introduces exactly one power of 4*X into the denominator.
-/
namespace Cert
open CubeRatio CubeTaylor
set_option maxHeartbeats 1400000
variable {m p q r X F G M i l g j delta k : Nat}

private theorem snoc (f : Nat → Int) (s j n k : Nat) :
    poly f s j n (k+1) =
      poly f s j n k + coeff (n+k) * f (j+k*s) := by
  induction k generalizing j n with
  | zero => simp [poly]
  | succ k ih =>
    rw [poly,ih (j+s) (n+1),poly]
    rw [show n+1+k=n+(k+1) by omega,
      show j+s+k*s=j+(k+1)*s by grind]
    rw [Int.add_assoc]

private theorem formula (w : Nat → Int) (delta j n X : Nat)
    (hs : ∀ t < n, w (j+t*delta) = (4*(X:Int))*w (j+(t+1)*delta)) :
    poly w delta j 0 (n+1) = P X n * w (j+n*delta) := by
  induction n with
  | zero => simp [poly,P,coeff]
  | succ n ih =>
    rw [snoc,ih (fun t ht => hs t (by omega)), hs n (by omega),P,Nat.zero_add]
    grind

private theorem power (w : Nat → Int) (delta j n X : Nat)
    (hs : ∀ t < n, w (j+t*delta) = (4*(X:Int))*w (j+(t+1)*delta)) :
    w j = (4*(X:Int))^n*w (j+n*delta) := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [ih (fun t ht => hs t (by omega)), hs n (by omega), Int.pow_succ]
    ac_rfl

private theorem squeeze {u v c s : Int}
    (hs : s=1 ∨ s= -1) (h1 : 0 ≤ s*(u-v)) (h2 : 0 ≤ -s*(u-(v+c))) :
    (u-v).natAbs ≤ c.natAbs := by
  rcases hs with h|h <;> rw [h] at h1 h2 <;> simp at h1 h2 <;> omega

private theorem compare (hX : 0 < X) (hF : 0 < F) (hG : 0 < G)
    (rel : X*F=(X+1)*G) (big : (4*X)^100*(F+G+2)^4 < M)
    (hk : 0 < k) (hk' : k ≤ 24)
    (w : Nat → Int) (W : Int)
    (hw : ∀ t, 0 ≤ w t)
    (hs : ∀ t < k, w (j+t*delta) = 4*(X:Int)*w (j+(t+1)*delta))
    (h0 : W*T M G = w j*T M F) :
    (W-poly w delta j 0 k).natAbs ≤ (coeff k).natAbs * (w (j+k*delta)).toNat := by
  obtain ⟨o,eo⟩ : ∃ o, k=o+1 := ⟨k-1,by omega⟩
  subst k
  have hT : 0 < T M G := by
    have hm : 0 < M := by omega
    have h1 := upper M G
    have h2 : 0 < G*M^2 := Nat.mul_pos hG (Nat.pow_pos hm)
    by_cases z : T M G = 0
    · rw [z] at h1
      omega
    omega
  have hp : ∀ t, t ≤ o+1 →
      0 ≤ (-1:Int)^t*(W - P X t * w (j+t*delta)) := by
    intro t ht
    have hh := bracket hX hF hG rel big (show t ≤ 24 by omega)
    have h1 := Int.mul_le_mul_of_nonneg_right hh (hw (j+t*delta))
    have h2 := power w delta j t X (fun i hi => hs i (by omega))
    rw [h2] at h0
    apply Int.le_of_mul_le_mul_left _ (show 0 < (T M G:Int) by omega)
    rw [Int.mul_zero]
    rw [Int.zero_mul] at h1
    have e : (T M G:Int) * ((-1:Int)^t*(W - P X t * w (j+t*delta))) =
        (-1:Int)^t * ((4*(X:Int))^t * ↑(T M F) - P X t * ↑(T M G)) * w (j+t*delta) := by
      rw [show (T M G:Int) * ((-1:Int)^t*(W - P X t * w (j+t*delta))) =
        (-1:Int)^t * (W * T M G - P X t * w (j+t*delta) * T M G) by grind,h0]
      grind
    rw [e]
    exact h1
  have hprev := hp o (by omega)
  have hnext := hp (o+1) (by omega)
  have e1 := formula w delta j o X (fun t ht => hs t (by omega))
  have e2 := formula w delta j (o+1) X hs
  rw [← e1] at hprev
  rw [← e2,snoc,Nat.zero_add,Int.pow_succ,Int.mul_neg_one] at hnext
  have sign : (-1:Int)^o = 1 ∨ (-1:Int)^o= -1 := by
    have p : ∀ t : Nat, (-1:Int)^t = 1 ∨ (-1:Int)^t = -1 := by
      intro t
      induction t with
      | zero => simp
      | succ s ih =>
        rw [Int.pow_succ]
        rcases ih with h|h <;> rw [h] <;> decide
    exact p o
  have h := squeeze sign hprev hnext
  rw [Int.natAbs_mul] at h
  have heq : (w (j+(o+1)*delta)).natAbs = (w (j+(o+1)*delta)).toNat := by
    have := hw (j+(o+1)*delta)
    omega
  rwa [heq] at h

private theorem unpack (hi : i ≤ 1) (hl : l ≤ 1) (hg : g ≤ 1)
    (hd : delta=1+64*i+4096*l+262144*g) (hc : ac delta j k = true) :
    j%64 + k ≤ 63 ∧ j/64%64 + k*i ≤ 63 ∧
    j/4096%64 + k*l ≤ 63 ∧ j/262144%64 + k*g ≤ 63 := by
  simp only [ac,Bool.and_eq_true,Nat.ble_eq] at hc
  have h1 : delta/64%64=i := by omega
  have h2 : delta/4096%64=l := by omega
  have h3 : delta/262144%64=g := by omega
  rw [h1,h2,h3] at hc
  exact ⟨hc.1.1.1,hc.1.1.2,hc.1.2,hc.2⟩

private theorem digit (u s z : Nat) (h : u%64+s ≤ 63) :
    (u+s+64*z)%64=u%64+s ∧ (u+s+64*z)/64=u/64+z := by
  rw [Nat.add_mul_mod_self_left,Nat.add_mul_div_left _ _ (by decide : 0 < 64)]
  omega

private theorem coords {t : Nat}
    (hd : delta=1+64*i+4096*l+262144*g)
    (ha : j%64 + k ≤ 63) (hb : j/64%64 + k*i ≤ 63)
    (hc : j/4096%64 + k*l ≤ 63) (he : j/262144%64 + k*g ≤ 63)
    (ht : t ≤ k) :
    (j+t*delta)%64 = j%64+t ∧
    (j+t*delta)/64%64 = j/64%64+t*i ∧
    (j+t*delta)/4096%64 = j/4096%64+t*l ∧
    (j+t*delta)/262144%64 = j/262144%64+t*g := by
  have ht1 := Nat.mul_le_mul_right i ht
  have ht2 := Nat.mul_le_mul_right l ht
  have ht3 := Nat.mul_le_mul_right g ht
  have a1 : j%64+t ≤ 63 := Nat.le_trans (Nat.add_le_add_left ht _) ha
  have a2 : j/64%64+t*i ≤ 63 := Nat.le_trans (Nat.add_le_add_left ht1 _) hb
  have a3 : j/4096%64+t*l ≤ 63 := Nat.le_trans (Nat.add_le_add_left ht2 _) hc
  have a4 : j/262144%64+t*g ≤ 63 := Nat.le_trans (Nat.add_le_add_left ht3 _) he
  have e : j+t*delta = j+t+64*(t*i+64*(t*l+64*(t*g))) := by
    rw [hd]
    grind
  obtain ⟨x1,x2⟩ := digit j t (t*i+64*(t*l+64*(t*g))) a1
  obtain ⟨y1,y2⟩ := digit (j/64) (t*i) (t*l+64*(t*g)) a2
  obtain ⟨z1,z2⟩ := digit (j/4096) (t*l) (t*g) a3
  rw [←Nat.add_assoc] at x2 y2
  rw [Nat.div_div_eq_div_mul] at y2 z2
  change _ = j/4096+t*l+64*(t*g) at y2
  change _ = j/262144+t*g at z2
  rw [e,←show (j+t+64*(t*i+64*(t*l+64*(t*g)))) /64/64 =
    (j+t+64*(t*i+64*(t*l+64*(t*g)))) /4096 from Nat.div_div_eq_div_mul _ 64 64,
    ←show (j+t+64*(t*i+64*(t*l+64*(t*g)))) /64/64/64 =
    (j+t+64*(t*i+64*(t*l+64*(t*g)))) /262144 by
       rw [Nat.div_div_eq_div_mul,Nat.div_div_eq_div_mul],
    x1,x2,y1,y2,z1,z2]
  have w4 := (digit (j/262144) (t*g) 0 a4).1
  simp only [Nat.mul_zero,Nat.add_zero] at w4
  exact ⟨rfl,rfl,rfl,w4⟩

theorem atom_nonneg (m p q r M F j : Nat) : 0 ≤ atom m p q r M F j := by
  unfold atom
  exact Int.natCast_nonneg _

private theorem within {x y t k : Nat} (h : x+k*y ≤ 63) (ht : t < k) :
    x+t*y+y ≤ 64 := by
  have h' := Nat.mul_le_mul_right y (show t+1 ≤ k from ht)
  rw [Nat.add_mul,Nat.one_mul] at h'
  omega

private theorem within1 {x t k : Nat} (h : x+k ≤ 63) (ht : t < k) :
    x+t+1 ≤ 64 := by omega

theorem atom_step (hX : X=m*p^i*q^l*r^g)
    (hi : i ≤ 1) (hl : l ≤ 1) (hg : g ≤ 1)
    (hd : delta=1+64*i+4096*l+262144*g) (hc : ac delta j k = true)
    (t : Nat) (ht : t < k) :
    atom m p q r M G (j+t*delta) =
      4*(X:Int) * atom m p q r M G (j+(t+1)*delta) := by
  obtain ⟨ha,hb,hd',he⟩ := unpack hi hl hg hd hc
  obtain ⟨w1,w2,w3,w4⟩ := coords hd ha hb hd' he (Nat.le_of_lt ht)
  obtain ⟨x1,x2,x3,x4⟩ := coords hd ha hb hd' he (show t+1 ≤ k by omega)
  unfold atom
  simp only [w1,w2,w3,w4,x1,x2,x3,x4,hX]
  simp only [Nat.add_mul t 1, Nat.one_mul, ← Nat.add_assoc]
  have step := weight_step (m:=m) (p:=p) (q:=q) (r:=r) (M:=M) (F:=G)
    (within1 ha ht) (within hb ht) (within hd' ht) (within he ht)
  have step' := Int.ofNat_inj.mpr step
  simp only [Int.natCast_mul] at step'
  exact step'

theorem atom_error
    (hm : 0 < m) (hp : 0 < p) (hq : 0 < q) (hr : 0 < r)
    (hX : X=m*p^i*q^l*r^g) (hi : i ≤ 1) (hl : l ≤ 1) (hg : g ≤ 1)
    (hd : delta=1+64*i+4096*l+262144*g)
    (hF : 0 < F) (hG : 0 < G) (rel : X*F=(X+1)*G)
    (big : (4*X)^100*(F+G+2)^4 < M)
    (hk : 0 < k) (hk' : k ≤ 24)
    (hc : ac delta j k = true) :
    (atom m p q r M F j - poly (atom m p q r M G) delta j 0 k).natAbs ≤
      (coeff k).natAbs * (atom m p q r M G (j+k*delta)).toNat := by
  have hx : 0 < X := by
    rw [hX]
    repeat' first | assumption | apply Nat.mul_pos | apply Nat.pow_pos
  refine compare hx hF hG rel big hk hk' _ _ (atom_nonneg _ _ _ _ _ _)
    (atom_step hX hi hl hg hd hc) ?_
  unfold atom weight
  simp only [Int.natCast_mul]
  ac_rfl

#print axioms atom_step
#print axioms atom_error

end Cert
