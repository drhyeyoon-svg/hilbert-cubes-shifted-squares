import SmallJ
import SmallR

/-! The odd integral resultant applied in both directions. -/
namespace SmallUpper
open CubeNatural CubeNorm CubeCongruence
set_option maxHeartbeats 900000

theorem int_bound {m p q r b c d e f g h : Int}
    (hm : 3 ≤ m) (hm' : m ≤ 100) (hq : p < q) (hr : q < r)
    (hq' : q < 17*m^2*p)
    (pb : 0 < b) (pc : 0 < c) (pd : 0 < d) (pe : 0 < e) (pf : 0 < f) (pg : 0 < g) (ph : 0 < h)
    (hb : b^2=m*p+1) (hc : c^2=m*q+1) (hd : d^2=m*r+1) (he : e^2=m*p*q+1)
    (hf : f^2=m*p*r+1) (hg : g^2=m*q*r+1) (hh : h^2=m*p*q*r+1) :
    p < 10^120 := by
  by_cases hsmall : p < 10^120
  · exact hsmall
  have hp : 10^120 ≤ p := by omega
  have h1 := SMag.sq (show 0 ≤ m by omega) hm'
  have hq6 := Int.le_trans (Int.le_of_lt hq')
    (Int.mul_le_mul_of_nonneg_right (show 17*m^2 ≤ 10^6 by omega) (show 0 ≤ p by omega))
  have hp6 : p ≤ 10^6*p := by omega
  have hr2 := SmallJ.height hm hm' (by omega) (by omega) (by omega) hq6
    pb pc pd pe pf pg ph hb hc hd he hf hg hh
  have hF := SmallR.bound hm hm' hp (Int.le_refl _) (by omega) hp6 hq6 (by omega) hr hr2
    pb pc pd pe pf pg ph hb hc hd he hf hg hh
  have hG := SmallR.bound hm hm' hp (by omega) (Int.le_refl _) hq6 hp6 hr (by omega) hr2
    pc pb pd pe pg pf ph hc hb hd (by rw [he];grind) hg hf (by rw [hh];grind)
  exact False.elim (SmallRes.resultant hm hm' hp (by omega) hq6 hF hG)
theorem root {n : Nat} (h : step n) : ∃ x : Int, 0 < x ∧ x^2 = (n : Int)+1 := by
  obtain ⟨a,ha⟩ := h
  have hn : a ≠ 0 := by
    intro z
    rw [z] at ha
    simp at ha
  exact ⟨a, by omega, by rw [← Int.natCast_pow,ha]; simp⟩

theorem bound {m p q r : Nat} (hm : SmallBase m) (hq : p < q) (hr : q < r)
    (hq' : q < 17*m^2*p) (cube : Cube m p q r) : p < 10^120 := by
  obtain ⟨_,bm,cm,dm,em,fm,gm,hm'⟩ := cube
  obtain ⟨b,pb,hb⟩ := root bm
  obtain ⟨c,pc,hc⟩ := root cm
  obtain ⟨d,pd,hd⟩ := root dm
  obtain ⟨e,pe,he⟩ := root em
  obtain ⟨f,pf,hf⟩ := root fm
  obtain ⟨g,pg,hg⟩ := root gm
  obtain ⟨h,ph,hh⟩ := root hm'
  simp only [Int.natCast_mul] at hb hc hd he hf hg hh
  unfold SmallBase at hm
  have t := int_bound (m:=m) (p:=p) (q:=q) (r:=r) (by omega) (by omega) (by omega) (by omega)
    (by simpa using Int.ofNat_lt.mpr hq') pb pc pd pe pf pg ph hb hc hd he hf hg hh
  omega

theorem from_cube {m p q r : Nat} (hm : SmallBase m) (hp : 1 < p) (hq : p < q) (hr : q < r)
    (cube : Cube m p q r) :
    100000 < p ∧ p < 10^120 ∧ q < 10^126 ∧ r < 10^250 := by
  have hm0 : 0 < m := by unfold SmallBase at hm;omega
  obtain ⟨h100,_,h17,hR,_⟩ := reduction hm0 hp hq hr cube
  have hP := bound hm hq hr h17 cube
  have hm100 : m ≤ 100 := by unfold SmallBase at hm;omega
  have h1 := Nat.pow_le_pow_left hm100 2
  have h2 := Nat.mul_le_mul (show 17*m^2 ≤ 170000 by omega) (Nat.le_of_lt hP)
  have hQ : q < 10^126 := by omega
  have h3 := Nat.mul_le_mul (Nat.mul_le_mul (show 100*m ≤ 10000 by omega) (Nat.le_of_lt hP)) (Nat.le_of_lt hQ)
  exact ⟨h100,hP,hQ,by omega⟩

#print axioms int_bound
#print axioms bound
#print axioms from_cube
end SmallUpper
