import CFStart
import CFFacts
namespace SmallCF
set_option maxHeartbeats 1200000
variable {D H a b k A B m N s U p : Nat}
variable {t y w c d : Int}

theorem round (ha : 0 < a) (hb : 4*a < 3*H)
    (hk : k=(H+(b+b)+a)/(a+a)) (hB : B=a*k-b) :
    0 < k ∧ H < 2*B+a ∧ 2*B ≤ H+a ∧ (B:Int)=a*(k:Int)-b := by
  have ha2 : 0 < a+a := by omega
  have hl := Nat.div_mul_le_self (H+(b+b)+a) (a+a)
  have hu := Nat.lt_mul_div_succ (H+(b+b)+a) ha2
  rw [←hk, show k*(a+a)=2*(a*k) by grind] at hl
  rw [←hk, show (a+a)*(k+1)=2*(a*k)+2*a by grind] at hu
  have hpos : 0 < k := by
    by_cases h : k=0
    · rw [h,Nat.mul_zero] at hu
      omega
    omega
  refine ⟨hpos,by omega,by omega,?_⟩
  rw [←Int.natCast_mul]
  omega

theorem exactA (_ha : 0 < a) (hb : (a:Int) ∣ (b:Int)^2-(D:Int))
    (hB : (B:Int)=a*(k:Int)-b)
    (hA : A=((D-B*B)+(B*B-D))/a) :
    (B:Int)^2-(D:Int)=(a:Int)*(if B*B < D then -(A:Int) else (A:Int)) ∧
    (A:Int) ∣ (B:Int)^2-(D:Int) := by
  have h : (a:Int) ∣ (B:Int)^2-(D:Int) := by
    obtain ⟨r,hr⟩ := hb
    refine ⟨r + a*(k:Int)^2 -2*k*(b:Int),?_⟩
    rw [hB]
    grind
  let e := D-B*B+(B*B-D)
  have eq : (B:Int)^2=(↑(B*B):Int) := by rw [Int.natCast_mul]; grind
  rw [eq] at h ⊢
  have hd : a ∣ e := by
    apply Int.ofNat_dvd.mp
    by_cases lt : B*B<D
    · rw [show (e:Int)= -((↑(B*B):Int)-D) by unfold e;omega]
      exact Int.dvd_neg.mpr h
    rw [show (e:Int)=(↑(B*B):Int)-D by unfold e;omega]
    exact h
  have t := Nat.mul_div_cancel' hd
  change A=e/a at hA
  rw [← hA] at t
  have z : (a:Int)*A=(e:Int) := by rw [← Int.natCast_mul,t]
  by_cases lt : B*B < D
  · rw [if_pos lt, Int.mul_neg,z]
    have k : (↑(B*B):Int)-D= -(e:Int) := by unfold e;omega
    exact ⟨k,⟨-(a:Int), by rw [k,←z];grind⟩⟩
  rw [if_neg lt,z]
  have k : (↑(B*B):Int)-D= (e:Int) := by unfold e;omega
  exact ⟨k,⟨(a:Int),by rw [k,←z];grind⟩⟩

theorem nextU (hk : 0 < k) (hw : w=(k:Int)*y-t)
    (hu : t ≤ U) (h : 2*w ≤ y) :
    y ≤ (((U+U)/(k+k-1):Nat):Int) := by
  have hy : y*((k:Int)+k-1) ≤ (U:Int)+U := by
    rw [show y*((k:Int)+k-1)=2*((k:Int)*y)-y by grind]
    omega
  by_cases h0 : 0 ≤ y
  · have h1 : y.toNat*(k+k-1) ≤ U+U := by
      apply Int.ofNat_le.mp
      rw [Int.natCast_mul,Int.toNat_of_nonneg h0,Int.natCast_sub (by omega),
        Int.natCast_add,Int.natCast_one,Int.natCast_add]
      exact hy
    have h2 := (Nat.le_div_iff_mul_le (show 0 < k+k-1 by omega)).mpr h1
    omega
  exact Int.le_trans (show y ≤ 0 by omega) (Int.natCast_nonneg _)

theorem final_value (ha : 0 < a) (hs : 0 < s)
    (hy : 0 < y) (hA : (B:Int)^2-(D:Int)=(a:Int)*((A:Int)) ∨
      (B:Int)^2-(D:Int)= -((a:Int)*A))
    (hv : ((B:Int)*y)^2-(D:Int)*y^2=(a:Int)*s ∨
      ((B:Int)*y)^2-(D:Int)*y^2= -((a:Int)*s)) :
    0 < A ∧ (A:Int)*y^2=s := by
  have e : ((B:Int)*y)^2-(D:Int)*y^2=((B:Int)^2-D)*y^2 := by grind
  rw [e] at hv
  have f : (a:Int)*(A*y^2)=(a:Int)*s := by
    have h1 : 0 ≤ (a:Int)*(A*y^2) := Int.mul_nonneg (by omega) (Int.mul_nonneg (by omega) (Int.sq_nonneg _))
    have h2 : 0 < (a:Int)*s := Int.mul_pos (by omega) (by omega)
    rw [← Int.mul_assoc] at h1 ⊢
    rcases hA with k|k
    · rw [k] at hv; omega
    · rw [k,Int.neg_mul] at hv; omega
  have h := Int.eq_of_mul_eq_mul_left (by omega : (a:Int) ≠ 0) f
  refine ⟨?_,h⟩
  have h3 := Int.pos_of_mul_pos_left (show 0 < (A:Int)*y^2 by omega) (Int.pow_pos hy)
  omega

theorem terminal (hm : 0 < m) (hp : 100000 < p)
    (he : p%m=N%m) (hx : CubeNatural.Audit.test m p = false)
    (ha : 0 < A) (hy : 0 < y)
    (h1 : (A:Int)*y^2=s) (h2 : (c*y)^2=(m:Int)*p+1) :
    (!Nat.beq (Nat.mod s A) 0 || last m N s A c) = false := by
  let u := y.natAbs
  have heq : (u:Int)=y := Int.natAbs_of_nonneg (by omega)
  have ht : s = u^2*A := by
    apply Int.natCast_inj.mp
    rw [Int.natCast_mul,Int.natCast_pow,heq,Int.mul_comm, h1]
  have hq : s/A=u^2 := Nat.div_eq_of_eq_mul_left ha ht
  have hs : (s/A).sqrt = u := by
    rw [hq]
    have z := CubeNatural.Audit.squareOk u
    exact Nat.mul_self_inj.mp (by simpa only [Nat.pow_two] using z)
  have hc : (c.natAbs*u)*(c.natAbs*u)=m*p+1 := by
    apply Int.natCast_inj.mp
    unfold u
    rw [←Nat.pow_two,←Int.natAbs_mul]
    have k := Int.natAbs_eq (c*y)
    rw [Int.natCast_pow,Int.natCast_add,Int.natCast_mul,Int.natCast_one]
    rcases k with j|j <;> rw [j] at h2 <;> grind
  have h0 : (c.natAbs*u)*(c.natAbs*u)-1=p*m := by rw [hc,Nat.add_sub_cancel,Nat.mul_comm]
  have hmod : s%A=0 := by rw [ht,Nat.mul_mod_left]
  unfold last
  simp only [show Nat.mod s A=0 from hmod,hs,h0,Nat.mul_mod_left,Nat.mul_div_cancel _ hm,he,hx]
  simp [show ¬p ≤ 100000 by omega]
  simpa only [Nat.pow_two] using ht.symm

end SmallCF

