import SmallUpper

/-! Integral bounds and congruences for the conic reduction. -/
namespace SCNorm
open CubeCongruence CubeNorm
set_option maxHeartbeats 1300000
local macro "spos" : tactic => `(tactic| (repeat' first | assumption | apply Int.mul_pos | apply Int.pow_pos | omega))
variable {m p q r x y b u l w n : Int}

private theorem cut (hm : 3 ≤ m) (hp : 100000 < p) (hr : p < r)
    (hw : 8*r*w < (8*m+7)*p*r+(8*m+8)*p^2) :
    8*w < (16*m+15)*p := by
  have h1 := Int.mul_lt_mul_of_pos_left hr (show 0 < (8*m+8)*p by spos)
  rw [show (8*m+8)*p*p=(8*m+8)*p^2 by grind] at h1
  apply Int.lt_of_mul_lt_mul_right _ (show 0 ≤ r by omega)
  rw [show 8*w*r=8*r*w by grind,show (16*m+15)*p*r=(8*m+7)*p*r+(8*m+8)*p*r by grind]
  omega

private theorem limit (hm : 3 ≤ m) (hp : 100000 < p)
    (hb : b^2=m*p+1) (hl : l^2-16*m^2=p*n) (pb : 0 < b)
    (hw : 0 < b*(4*m*b-l)) (hu : 8*(b*(4*m*b-l)) < (16*m+15)*p) :
    0 < l ∧ 0 < 16*m^3-n ∧ 8*(16*m^3-n) ≤ 128*m^2+90*m-75 := by
  let t := 4*m*b-l
  let s := 16*m^3-n
  have hb0 : b*t=b*(4*m*b-l) := rfl
  have mt := Int.mul_le_mul_of_nonneg_right hm (show 0 ≤ m by omega)
  rw [show m*m=m^2 by grind] at mt
  have h1 := Int.mul_lt_mul_of_pos_right (show 16*m+15 < 32*m^2 by omega) (show 0 < p by omega)
  have h2 : 8*(b*(4*m*b-l))=32*m^2*p+32*m-8*(b*l) := by
    rw [show 8*(b*(4*m*b-l))=32*m*b^2-8*(b*l) by grind,hb]
    grind
  have pl : 0 < l := Int.pos_of_mul_pos_right (show 0 < b*l by omega) pb
  have pt : 0 < t := Int.pos_of_mul_pos_right hw pb
  have he : p*s=8*m*(b*t)-t^2 := by
    unfold s t
    rw [show p*(16*m^3-n)=16*m^3*p-p*n by grind,←hl]
    rw [show 8*m*(b*(4*m*b-l))-(4*m*b-l)^2=16*m^2*b^2-l^2 by grind,hb]
    grind
  have ps : 0 < s := by
    apply Int.pos_of_mul_pos_right _ (show 0 < p by omega)
    rw [he,show 8*m*(b*t)-t^2=t*(4*m*b+l) by unfold t;grind]
    exact Int.mul_pos pt (Int.add_pos (by spos) pl)
  have h3 := SMag.nn (2*t-5*b)
  rw [show (2*t-5*b)^2=4*t^2-20*(b*t)+25*b^2 by grind,hb] at h3
  have h4 := Int.mul_lt_mul_of_pos_left hu (show 0 < 8*m-5 by omega)
  rw [←hb0,show (8*m-5)*(8*(b*t))=8*(8*m*(b*t))-40*(b*t) by grind,
    show (8*m-5)*((16*m+15)*p)=(128*m^2+90*m-75)*p-50*(m*p) by grind] at h4
  refine ⟨pl,ps,?_⟩
  by_cases hs : 8*s ≤ 128*m^2+90*m-75
  · exact hs
  have h5 := Int.mul_le_mul_of_nonneg_right (show 128*m^2+90*m-75+1 ≤ 8*s by omega)
    (show 0 ≤ p by omega)
  rw [Int.add_mul,Int.one_mul,show 8*s*p=8*(p*s) by grind] at h5
  omega

theorem n_bounds (hm : 3 ≤ m) (hp : 100000 < p) (hr : p < r)
    (pb : 0 < b) (hb : b^2=m*p+1)
    (hn : x^2-p*y^2= -((p-1)^3))
    (hw : 0 < b*(4*m*b-L m p b x))
    (hu : 8*r*(b*(4*m*b-L m p b x)) < (8*m+7)*p*r+(8*m+8)*p^2) :
    let s := 16*m^3-N m p b x
    0 < L m p b x ∧ 0 < s ∧ s < 16*m^2+12*m ∧ (m=3 → s ≤ 168) := by
  intro s
  have hnorm := expand hb hn
  rw [←exact_N (by omega) hb hn] at hnorm
  obtain ⟨pl,ps,hs⟩ := limit hm hp hb hnorm pb hw (cut hm hp hr hu)
  change 8*s ≤ 128*m^2+90*m-75 at hs
  exact ⟨pl,ps,by omega,fun h => by rw [h] at hs;omega⟩

private theorem sq_mod (x : Int) : ∃ k : Int, x^2=x%2+4*k := by
  let t := x/2
  have h : x%2=0 ∨ x%2=1 := by omega
  rcases h with h|h
  · refine ⟨t^2,?_⟩
    rw [h,show x=2*t by unfold t;omega]
    grind
  · refine ⟨t^2+t,?_⟩
    rw [h,show x=2*t+1 by unfold t;omega]
    grind

theorem mod4 (_hm : 3 ≤ m) (hp : 100000 < p) (hb : b^2=m*p+1)
    (hn : x^2-p*y^2= -((p-1)^3)) :
    ∃ k : Int, N m p b x = p+m*(p%2+4*k) := by
  have h0 := exact_N (show p ≠ 0 by omega) hb hn
  obtain ⟨t,ht⟩ := sq_mod p
  refine ⟨4*m*(y^2-p^2+3*p-3)-2*(4*m-1)*b*x+(4*m-2)*p+(4*m^2-2*m)*p^2+t,?_⟩
  rw [h0,show p%2=p^2-4*t by omega]
  unfold Q
  grind

theorem odd (hm : 3 ≤ m) (hp : 100000 < p) (hb : b^2=m*p+1)
    (hn : x^2-p*y^2= -((p-1)^3)) (hmo : m%4=3) :
    4 ∣ 16*m^3-N m p b x := by
  obtain ⟨t,ht⟩ := mod4 hm hp hb hn
  obtain ⟨k,hk⟩ := sq_mod b
  let z := m/4
  have he : m=4*z+3 := by unfold z;omega
  have hm1 : m*p=4*(z*p+p)-p := by rw [he];grind
  have hp1 : p%4=0 ∨ p%4=1 := by
    have h1 : b%2=0 ∨ b%2=1 := by omega
    have h2 : p=4*(z*p+p-k)+1-b%2 := by omega
    rcases h1 with h|h <;> omega
  have ht1 : m*(p%2+4*t)=4*(z*(p%2+4*t)+p%2+3*t)-p%2 := by rw [he];grind
  omega

#print axioms n_bounds
#print axioms mod4
#print axioms odd
end SCNorm
