import StageOne
set_option Elab.async false

/-! ## CubeUniform -/
namespace CubeUniform
open CubeZDirect CubeCongruence CubeNorm
set_option maxHeartbeats 1200000
local macro "upos" : tactic => `(tactic| (repeat' first | assumption | apply Int.mul_pos | apply Int.pow_pos | omega))
variable {m p q r a b x y u w d t : Int}

private theorem band (hm : 100 ≤ m) (hp : 0 < p)
    (hw : 0 < w) (hu : w < (2*m+2)*p)
    (hh : w^2 = (m*p+1)*t^2)
    (hD : p*d=p*(8*m^2+7*m-1)-8*m*w+t^2) :
    -81*m^2 < 10*d ∧ 10*d < 81*m^2 := by
  have hm2 := Int.mul_le_mul_of_nonneg_right hm (show 0 ≤ m by omega)
  rw [show m*m=m^2 by grind] at hm2
  have hu' := Int.mul_lt_mul_of_pos_right (show 2*m+2 < 3*m by omega) hp
  have ht : t^2 < 3*w := by
    have ht' := Int.lt_trans hu hu'
    apply Int.lt_of_mul_lt_mul_left _ (show 0 ≤ m*p+1 by have hh0 : 0 < m*p := Int.mul_pos (by omega) hp; omega)
    rw [←hh,show w^2=w*w by grind,show (m*p+1)*(3*w)=(3*m*p+3)*w by grind]
    exact Int.mul_lt_mul_of_pos_right (by omega) hw
  have ht0 : 0 ≤ t^2 := by
    by_cases pt : 0 < t
    · exact Int.le_of_lt (Int.pow_pos pt)
    by_cases pt0 : t=0
    · simp [pt0]
    rw [show t^2=(-t)^2 by grind]
    exact Int.le_of_lt (Int.pow_pos (by omega))
  have h1 := Int.mul_lt_mul_of_pos_left hu (show 0 < 8*m by omega)
  have h2 := Int.mul_lt_mul_of_pos_right (show 3 < 8*m by omega) hw
  rw [show 8*m*((2*m+2)*p)=p*(16*m^2+16*m) by grind] at h1
  have hhi : d < 8*m^2+7*m-1 := by
    apply Int.lt_of_mul_lt_mul_left _ (Int.le_of_lt hp)
    omega
  have hlo : -(8*m^2+9*m+1) < d := by
    apply Int.lt_of_mul_lt_mul_left _ (Int.le_of_lt hp)
    rw [show p*(-(8*m^2+9*m+1))=p*(8*m^2+7*m-1)-p*(16*m^2+16*m) by grind]
    omega
  omega

private theorem central (hm : 100 ≤ m) (hp : 1 < p) (hr : 0 < r)
    (hb : b^2=m*p+1) (hn : x^2-p*y^2= -((p-1)^3))
    (hw : 120*r*defect m p b x < 15*(8*m+7)*p*r+124*m*p^2)
    (hzero : N m p b x-Nstar m = 0) :
    r < 9*m*p := by
  let V := (4*m-1)*b-L m p b x
  have hd := balance (by omega) hb hn
  rw [hzero,show 4*m*b-L m p b x=V+b by unfold V;grind] at hd
  have hw0 : defect m p b x=b*V+m*p+1 := by unfold defect V;grind
  rw [hw0] at hd
  have hh : 2*(4*m-1)*(b*V)=(8*m-1)*(p-1)+V^2 := by grind
  have ht : 0 ≤ V^2 := by
    by_cases pt : 0 < V
    · exact Int.le_of_lt (Int.pow_pos pt)
    by_cases pt0 : V=0
    · simp [pt0]
    rw [show V^2=(-V)^2 by grind]
    exact Int.le_of_lt (Int.pow_pos (by omega))
  have h1 := Int.mul_lt_mul_of_pos_right (show 2*(4*m-1)<8*m-1 by omega)
    (show 0 < p-1 by omega)
  have h2 := Int.lt_of_mul_lt_mul_left
    (show 2*(4*m-1)*(p-1)<2*(4*m-1)*(b*V) by omega) (show 0 ≤ 2*(4*m-1) by omega)
  have h3 := Int.mul_lt_mul_of_pos_left (show (m+1)*p < defect m p b x by
    rw [hw0,show (m+1)*p=m*p+p by grind];omega) (show 0 < 120*r by upos)
  have h4 := Int.lt_trans h3 hw
  rw [show 120*r*((m+1)*p)=15*(8*m+7)*p*r+15*p*r by grind] at h4
  have h5 : 0 < m*p^2 := by upos
  apply Int.lt_of_mul_lt_mul_left _ (show 0 ≤ 15*p by omega)
  rw [show 15*p*(9*m*p)=135*(m*p^2) by grind]
  rw [show 124*m*p^2=124*(m*p^2) by grind] at h4
  omega

theorem z_limit (hm : 100 ≤ m) (hp : 1 < p) (hr : 0 < r)
    (hb : b^2=m*p+1) (hn : x^2-p*y^2= -((p-1)^3))
    (hd : 0 < u) (hdp : u ∣ p-1) (hdy : u ∣ y)
    (hg : 4*p*q < u^2*r) (hz : 64*m^4*u ≤ 640*m^4+p)
    (hw : 0 < defect m p b x) (hu : defect m p b x < (2*m+2)*p)
    (hcap : 120*r*defect m p b x < 15*(8*m+7)*p*r+124*m*p^2) :
    p*q < 17*m^4*r ∨ (500*m^6 < p ∧ r < 9*m*p) := by
  have m2 : 0 < m^2 := by upos
  have m4 : 0 < m^4 := by upos
  by_cases hd8 : 10*u ≤ 81*m^2
  · left
    have le := Int.mul_self_le_mul_self (show 0 ≤ 10*u by omega) hd8
    rw [show 10*u*(10*u)=100*u^2 by grind,show 81*m^2*(81*m^2)=6561*m^4 by grind] at le
    have less := Int.mul_lt_mul_of_pos_right (show u^2 < 68*m^4 by omega) hr
    rw [show 68*m^4*r=4*(17*m^4*r) by grind] at less
    rw [show 4*p*q=4*(p*q) by grind] at hg
    omega
  right
  have hdN := (congruences 0 (by omega) (by omega) hb hn hdp hdy).2.2.2
  have ht : (defect m p b x)^2=(m*p+1)*(4*m*b-L m p b x)^2 := by
    unfold defect
    rw [←hb]
    grind
  have hl := band hm (by omega) hw hu ht (balance (by omega) hb hn)
  have h0 : N m p b x-Nstar m=0 := by
    by_cases t : 0 < N m p b x-Nstar m
    · have := Int.le_of_dvd t hdN
      omega
    by_cases t' : N m p b x-Nstar m < 0
    · have := Int.le_of_dvd (show 0 < -(N m p b x-Nstar m) by omega) (Int.dvd_neg.mpr hdN)
      omega
    omega
  refine ⟨?_,central hm hp hr hb hn hcap h0⟩
  have lt := Int.mul_lt_mul_of_pos_left (show 81*m^2 < 10*u by omega) (show 0 < 64*m^4 by omega)
  rw [show 64*m^4*(81*m^2)=5184*m^6 by grind,show 64*m^4*(10*u)=10*(64*m^4*u) by grind] at lt
  have h6 := Int.mul_le_mul_of_nonneg_right (Int.mul_self_le_mul_self (show (0:Int) ≤ 100 by decide) hm) (Int.le_of_lt m4)
  rw [show m*m*m^4=m^6 by grind] at h6
  omega

#print axioms z_limit
end CubeUniform

/-! ## CubeJ -/

/-! An integer linear form eliminating the first-order square-root terms. -/
namespace CubeJ
set_option maxHeartbeats 1000000
local macro "jp" : tactic => `(tactic| (repeat' first | assumption | apply Int.mul_pos | apply Int.pow_pos | omega))

private def mag (x : Int) : Int := x.natAbs
private theorem mag0 (x : Int) : 0 ≤ mag x := by unfold mag; omega
private theorem mmul (x y : Int) : mag (x*y) = mag x * mag y := by
  unfold mag
  rw [Int.natAbs_mul, Int.natCast_mul]
private theorem mpos {x : Int} (h : 0 < x) : mag x = x := Int.natAbs_of_nonneg (Int.le_of_lt h)
private theorem madd (x y : Int) : mag (x+y) ≤ mag x + mag y := by
  unfold mag
  have := Int.natAbs_add_le x y
  omega
private theorem msub (x y : Int) : mag (x-y) ≤ mag x + mag y := by
  unfold mag
  have := Int.natAbs_sub_le x y
  omega
private theorem mle {x y : Int} (hl : -y ≤ x) (hu : x ≤ y) : mag x ≤ y := by
  unfold mag
  rcases Int.natAbs_eq x with h | h <;> omega

private theorem approx {n a e h X D B k t : Int}
    (ht : 100 ≤ t) (ha : 100 ≤ a) (he : 0 ≤ e) (he' : 100*(e*t) ≤ a)
    (hh : 0 < h) (hn : 1 ≤ n) (hk : 1 ≤ k) (hk' : k ≤ 5)
    (hx : 0 < X+(n*a+e)*h)
    (hnorm : X*(X+2*(n*a+e)*h) = a*D+B)
    (hd : mag (t*D) ≤ 5*n*h^2)
    (hb : mag (t^2*B) ≤ k*a*h^2) :
    mag (t^2*(2*n*h*X-D)) ≤ (k+1)*h^2 := by
  have hp : 0 < a := by omega
  have hp' : 0 < t := by omega
  have hp2 : 0 < h^2 := by jp
  have eh := Int.mul_nonneg he (Int.le_of_lt hh)
  have hs : n*a*h < X+2*(n*a+e)*h := by
    rw [show (n*a+e)*h=n*a*h+e*h by grind] at hx
    rw [show X+2*(n*a+e)*h=X+2*(n*a*h)+2*(e*h) by grind]
    omega
  have hs' : 0 < n*a*h := by jp
  have hb' : mag (t*B) ≤ n*a*h^2 := by
    apply Int.le_of_mul_le_mul_left _ hp'
    rw [show t*mag (t*B)=mag (t^2*B) by
      rw [show t^2*B=t*(t*B) by grind, mmul t (t*B), mpos hp']]
    apply Int.le_trans hb
    rw [show t*(n*a*h^2)=(t*n)*(a*h^2) by grind,Int.mul_assoc k]
    have ht' := Int.mul_le_mul_of_nonneg_left hn (Int.le_of_lt hp')
    rw [Int.mul_one] at ht'
    exact Int.mul_le_mul_of_nonneg_right (by omega) (Int.le_of_lt (by jp))
  have hx' : mag (t*X) ≤ 6*h := by
    apply Int.le_of_mul_le_mul_right _ hs'
    calc
      _ ≤ mag (t*X)*(X+2*(n*a+e)*h) := Int.mul_le_mul_of_nonneg_left (Int.le_of_lt hs) (mag0 _)
      _ = mag ((t*X)*(X+2*(n*a+e)*h)) := by
        rw [mmul (t*X), mpos (Int.lt_trans hs' hs)]
      _ = mag (a*(t*D)+t*B) := by rw [Int.mul_assoc, hnorm]; congr 1; grind
      _ ≤ mag (a*(t*D))+mag (t*B) := madd _ _
      _ ≤ a*(5*n*h^2)+n*a*h^2 := by
        rw [mmul a, mpos hp]
        exact Int.add_le_add (Int.mul_le_mul_of_nonneg_left hd (Int.le_of_lt hp)) hb'
      _ = _ := by grind
  have hrem : mag ((t*X)*(t*X+2*(e*t)*h)) ≤ a*h^2 := by
    have h1 : mag (2*(e*t)*h) = 2*(e*t)*h :=
      Int.natAbs_of_nonneg (Int.mul_nonneg
        (Int.mul_nonneg (by omega) (Int.mul_nonneg he (Int.le_of_lt hp'))) (Int.le_of_lt hh))
    have h2 := madd (t*X) (2*(e*t)*h)
    rw [h1] at h2
    calc
      _ = mag (t*X)*mag (t*X+2*(e*t)*h) := mmul _ _
      _ ≤ (6*h)*(6*h+2*(e*t)*h) := Int.mul_le_mul hx' (by omega) (mag0 _) (by omega)
      _ = (36+12*(e*t))*h^2 := by grind
      _ ≤ _ := Int.mul_le_mul_of_nonneg_right (by omega) (Int.le_of_lt hp2)
  apply Int.le_of_mul_le_mul_left _ hp
  calc
    _ = mag (a*(t^2*(2*n*h*X-D))) := by rw [mmul a, mpos hp]
    _ = mag (t^2*B - (t*X)*(t*X+2*(e*t)*h)) := by
      have hb0 : B = X*(X+2*(n*a+e)*h)-a*D := by omega
      rw [hb0]
      congr 1
      grind
    _ ≤ mag (t^2*B) + mag ((t*X)*(t*X+2*(e*t)*h)) := msub _ _
    _ ≤ k*a*h^2 + a*h^2 := Int.add_le_add hb hrem
    _ = _ := by grind

variable {t m p q r b c d e f g h : Int}

private theorem three {x y z : Int} (ht : 100 ≤ t) (hx : t ≤ x) (hy : t ≤ y) (hz : t ≤ z) :
    t^2*x ≤ x*y*z ∧ t*(y*z) ≤ x*y*z := by
  constructor
  · have u := Int.mul_le_mul hy hz (by omega) (by omega)
    rw [show t^2*x=t*t*x by grind, show x*y*z=y*z*x by grind]
    exact Int.mul_le_mul_of_nonneg_right u (by omega)
  · rw [Int.mul_assoc x]
    exact Int.mul_le_mul_of_nonneg_right hx (Int.le_of_lt (by jp))

private theorem sums (ht : 100 ≤ t) (hp : t ≤ p) (hq : t ≤ q) (hr : t ≤ r) :
    t^2*(q+r) ≤ 2*(p*q*r) ∧ t*(p*(q+r)) ≤ 2*(p*q*r) ∧
    t^2*(p+q+r) ≤ 3*(p*q*r) ∧ t*(p*q+p*r+q*r) ≤ 3*(p*q*r) := by
  obtain ⟨h1,h2⟩ := three ht hp hq hr
  obtain ⟨h3,h4⟩ := three ht hq hp hr
  obtain ⟨h5,h6⟩ := three ht hr hp hq
  rw [show q*p*r=p*q*r by grind] at h3 h4
  rw [show r*p*q=p*q*r by grind] at h5 h6
  rw [Int.mul_add (t^2),Int.mul_add p q r,Int.mul_add t,Int.mul_add (t^2),
    Int.mul_add (t^2),Int.mul_add t _ (q*r),Int.mul_add t (p*q)]
  omega

private theorem u_bound (hm : 100 ≤ m) (ht : 100 ≤ t)
    (hp : t ≤ p) (hq : t ≤ q) (hr : t ≤ r)
    (pb : 0 < b) (pc : 0 < c) (pd : 0 < d) (ph : 0 < h)
    (hb : b^2=m*p+1) (hc : c^2=m*q+1) (hd : d^2=m*r+1) (hh : h^2=m*p*q*r+1) :
    mag (t^2*(2*h*(b*c*d-m*h)-m*(p*q+p*r+q*r))) ≤ 2*h^2 := by
  have h0 : 0 < h^2 := by jp
  have h1 : 0 < m := by omega
  have h2 : 0 < p*q*r := by jp
  rw [show m*p*q*r=m*(p*q*r) by grind] at hh
  obtain ⟨_,_,h3,h4⟩ := sums ht hp hq hr
  have h3' := Int.mul_le_mul_of_nonneg_left h3 (Int.le_of_lt h1)
  have h4' := Int.mul_le_mul_of_nonneg_left h4 (Int.le_of_lt h1)
  rw [show m*(3*(p*q*r))=3*(m*(p*q*r)) by grind] at h3' h4'
  have h5 : t^2 ≤ p*q*r := by
    apply Int.le_trans _ (three ht hp hq hr).1
    have h5 := Int.mul_le_mul_of_nonneg_left (show 1 ≤ p by omega) (Int.le_of_lt (show 0 < t^2 by jp))
    rwa [Int.mul_one] at h5
  have h6 := Int.mul_le_mul_of_nonneg_left h5 (Int.le_of_lt h1)
  have h7 := Int.mul_le_mul_of_nonneg_right hm (Int.le_of_lt h0)
  have h8 := Int.mul_le_mul_of_nonneg_right hm (Int.le_of_lt h2)
  have h9 := Int.mul_le_mul_of_nonneg_left (show m*t^2 ≤ h^2 by omega) (Int.le_of_lt h1)
  have h00 : 0 < t^2 := by jp
  have h10 : 0 < m*(m*t^2) := by jp
  have h11 : 0 < m*(t^2*(p+q+r)) := by jp
  have hn : (b*c*d-m*h)*((b*c*d-m*h)+2*(1*m+0)*h) =
      m*(m*(p*q+p*r+q*r))+(m*(p+q+r)+1-m^2) := by
    calc
      _ = b^2*c^2*d^2-m^2*h^2 := by grind
      _ = _ := by rw [hb,hc,hd,hh]; grind
  have ha := approx (k:=1) ht hm (by omega) (by omega) ph (by omega) (by omega) (by omega)
    (by rw [show b*c*d-m*h+(1*m+0)*h=b*c*d by grind]; jp) hn
  rw [show 2*(1:Int)*h=2*h by grind, show ((1:Int)+1)=2 by rfl] at ha
  apply ha
  · rw [show t*(m*(p*q+p*r+q*r))=m*(t*(p*q+p*r+q*r)) by grind]
    rw [mpos (show 0 < m*(t*(p*q+p*r+q*r)) by
      have : 0 < p*q := by jp
      have : 0 < p*r := by jp
      have : 0 < q*r := by jp
      jp)]
    omega
  · rw [show t^2*(m*(p+q+r)+1-m^2)=m*(t^2*(p+q+r))+t^2-m*(m*t^2) by grind,
      Int.one_mul]
    apply mle <;> omega

private theorem v_bound (hm : 100 ≤ m) (ht : 100 ≤ t)
    (hp : t ≤ p) (hq : t ≤ q) (hr : t ≤ r)
    (pb : 0 < b) (pe : 0 < e) (pf : 0 < f) (ph : 0 < h)
    (hb : b^2=m*p+1) (he : e^2=m*p*q+1) (hf : f^2=m*p*r+1) (hh : h^2=m*p*q*r+1) :
    mag (t^2*(4*h*(2*b*e*f-(2*(m*p)+1)*h)-(4*m*p*(q+r)-q*r))) ≤ 5*h^2 := by
  have h0 : 0 < t^2 := by jp
  have h1 : 0 < m := by omega
  have h2 : 0 < p*q*r := by jp
  rw [show m*p*q*r=m*(p*q*r) by grind] at hh
  obtain ⟨h3,h4,_,_⟩ := sums ht hp hq hr
  obtain ⟨h5,h6⟩ := three ht hp hq hr
  have h7 := Int.mul_le_mul_of_nonneg_right hm (Int.le_of_lt h2)
  have h8 := Int.mul_le_mul_of_nonneg_left h4 (Int.le_of_lt h1)
  rw [show m*(2*(p*q*r))=2*(m*(p*q*r)) by grind] at h8
  have h9 := Int.mul_le_mul_of_nonneg_right hm (show 0 ≤ p by omega)
  have h10 := Int.mul_le_mul_of_nonneg_left h5 (Int.le_of_lt h1)
  rw [show m*(t^2*p)=m*p*t^2 by grind] at h10
  have h11 : 0 < t*(q*r) := by jp
  have h12 : 0 < m*(t*(p*(q+r))) := by jp
  have hn : (2*b*e*f-(2*(m*p)+1)*h)*((2*b*e*f-(2*(m*p)+1)*h)+2*(2*(m*p)+1)*h) =
      m*p*(4*m*p*(q+r)-q*r)+(4*(m*p)*(q+r)-4*(m*p)^2+3) := by
    calc
      _ = 4*b^2*e^2*f^2-(2*(m*p)+1)^2*h^2 := by grind
      _ = _ := by rw [hb,he,hf,hh]; grind
  have ha := approx (k:=4) ht (show 100 ≤ m*p by omega) (by omega) (by rw [Int.one_mul]; omega)
    ph (by omega) (by omega) (by omega)
    (by rw [show 2*b*e*f-(2*(m*p)+1)*h+(2*(m*p)+1)*h=2*b*e*f by grind]; jp) hn
  rw [show (2:Int)*2=4 by rfl, show ((4:Int)+1)=5 by rfl] at ha
  apply ha
  · rw [show t*(4*m*p*(q+r)-q*r)=4*(m*(t*(p*(q+r))))-t*(q*r) by grind]
    apply mle <;> omega
  · have h13 : 0 < m*p := by jp
    have h14 : 0 < t^2*(q+r) := by jp
    have h15 : t^2 ≤ p*q*r := by
      apply Int.le_trans _ h5
      have := Int.mul_le_mul_of_nonneg_left (show 1 ≤ p by omega) (Int.le_of_lt h0)
      rwa [Int.mul_one] at this
    have h16 := Int.mul_le_mul_of_nonneg_left (show m*p*t^2 ≤ h^2 by omega) (Int.le_of_lt h13)
    have h17 := Int.mul_le_mul_of_nonneg_left (show 4*(t^2*(q+r))+3*t^2 ≤ h^2 by omega)
      (Int.le_of_lt h13)
    rw [show m*p*(4*(t^2*(q+r))+3*t^2) = 4*(m*p*(t^2*(q+r)))+3*(m*p*t^2) by grind] at h17
    have h18 := Int.mul_le_mul_of_nonneg_right (show 1 ≤ m*p by omega) (Int.le_of_lt h0)
    rw [Int.one_mul] at h18
    have h19 : 0 < m*p*(t^2*(q+r)) := by jp
    have h20 : 0 < m*p*(m*p*t^2) := by jp
    rw [show t^2*(4*(m*p)*(q+r)-4*(m*p)^2+3) =
        4*(m*p*(t^2*(q+r)))-4*(m*p*(m*p*t^2))+3*t^2 by grind,
        show 4*(m*p)*h^2 = 4*(m*p*h^2) by grind]
    apply mle <;> omega

def J (m p q r b c d e f g h : Int) : Int :=
  (8*m-1)*(b*c*d-m*h)-2*m*((2*b*e*f-(2*(m*p)+1)*h)+
    (2*c*e*g-(2*(m*q)+1)*h)+(2*d*f*g-(2*(m*r)+1)*h))

private theorem nonzero (hm : 100 ≤ m)
    (hb : b^2=m*p+1) (hc : c^2=m*q+1) (hd : d^2=m*r+1) :
    J m p q r b c d e f g h ≠ 0 := by
  intro hj
  have hdiv : m ∣ b*c*d := by
    refine ⟨8*(b*c*d-m*h)+h-2*((2*b*e*f-(2*(m*p)+1)*h)+
      (2*c*e*g-(2*(m*q)+1)*h)+(2*d*f*g-(2*(m*r)+1)*h)), ?_⟩
    calc
      _ = J m p q r b c d e f g h + b*c*d := by rw [hj]; omega
      _ = _ := by unfold J; grind
  have hdiv' : m ∣ b^2*c^2*d^2 := by
    rw [show b^2*c^2*d^2=b*c*d*(b*c*d) by grind]
    exact Int.dvd_mul_of_dvd_left hdiv
  have hdiv'' : m ∣ b^2*c^2*d^2-1 := by
    refine ⟨p*c^2*d^2+q*d^2+r, ?_⟩
    rw [hb,hc,hd]
    grind
  have h1 := Int.dvd_sub hdiv' hdiv''
  rw [show b^2*c^2*d^2-(b^2*c^2*d^2-1)=1 by omega] at h1
  have := Int.le_of_dvd (by omega) h1
  omega

private theorem combine {X Y Z W : Int} (hm : 100 ≤ m) (ph : 0 < h)
    (hx : mag X ≤ 2*h^2) (hy : mag Y ≤ 5*h^2)
    (hz : mag Z ≤ 5*h^2) (hw : mag W ≤ 5*h^2) :
    mag ((8*m-1)*X-m*(Y+Z+W)) ≤ 32*m*h^2 := by
  have h1 := madd Y Z
  have h2 := madd (Y+Z) W
  have h3 : 0 < h^2 := by jp
  calc
    _ ≤ mag ((8*m-1)*X)+mag (m*(Y+Z+W)) := msub _ _
    _ = (8*m-1)*mag X + m*mag (Y+Z+W) := by
      rw [mmul,mmul m,mpos (show 0 < 8*m-1 by omega),mpos (show 0 < m by omega)]
    _ ≤ (8*m-1)*(2*h^2)+m*(15*h^2) := Int.add_le_add
      (Int.mul_le_mul_of_nonneg_left hx (by omega)) (Int.mul_le_mul_of_nonneg_left (by omega) (by omega))
    _ = (31*m-2)*h^2 := by grind
    _ ≤ _ := Int.mul_le_mul_of_nonneg_right (by omega) (Int.le_of_lt h3)

theorem estimate (hm : 100 ≤ m) (hp : 100 ≤ p) (hq : p ≤ q) (hr : p ≤ r)
    (pb : 0 < b) (pc : 0 < c) (pd : 0 < d) (pe : 0 < e) (pf : 0 < f) (pg : 0 < g) (ph : 0 < h)
    (hb : b^2=m*p+1) (hc : c^2=m*q+1) (hd : d^2=m*r+1) (he : e^2=m*p*q+1)
    (hf : f^2=m*p*r+1) (hg : g^2=m*q*r+1) (hh : h^2=m*p*q*r+1) :
    p^2 * ((J m p q r b c d e f g h).natAbs : Int) ≤ 16*m*h := by
  have he' : e^2=m*q*p+1 := by rw [he]; grind
  have hf' : f^2=m*r*p+1 := by rw [hf]; grind
  have hg' : g^2=m*r*q+1 := by rw [hg]; grind
  have h1 := u_bound hm hp (Int.le_refl _) hq hr pb pc pd ph hb hc hd hh
  have h2 := v_bound hm hp (Int.le_refl _) hq hr pb pe pf ph hb he hf hh
  have h3 := v_bound hm hp hq (Int.le_refl _) hr pc pe pg ph hc he' hg (by rw [hh]; grind)
  have h4 := v_bound hm hp hr (Int.le_refl _) hq pd pf pg ph hd hf' hg' (by rw [hh]; grind)
  have hs := combine hm ph h1 h2 h3 h4
  apply Int.le_of_mul_le_mul_left _ (show 0 < 2*h by omega)
  calc
    _ = mag ((2*h*p^2)*J m p q r b c d e f g h) := by
      rw [mmul, mpos (show 0 < 2*h*p^2 by jp),Int.mul_assoc (2*h)]
      rfl
    _ ≤ 32*m*h^2 := by
      refine Int.le_trans (Int.le_of_eq ?_) hs
      congr 1
      unfold J
      grind
    _ = _ := by grind

private theorem final_bound (hm : 100 ≤ m) (hp : 500*m^6 < p) (hq : p ≤ q) (hr : q ≤ r)
    (hh : h^2=m*p*q*r+1) (hj : p^2 ≤ 16*m*h) : 9*m*p < r := by
  have pm : 0 < m := by omega
  have pm6 : 0 < m^6 := by jp
  have pp : 0 < p := by omega
  have pj := Int.mul_self_le_mul_self (Int.le_of_lt (show 0 < p^2 by jp)) hj
  by_cases hv : 9*m*p < r
  · exact hv
  have h1 := Int.mul_le_mul (show q ≤ 9*m*p by omega) (show r ≤ 9*m*p by omega)
    (show 0 ≤ r by omega) (by omega)
  have h2 : h^2 ≤ 82*(m^3*p^3) := by
    have h0 : 0 < m^3*p^3 := by jp
    have h3 := Int.mul_le_mul_of_nonneg_left h1 (Int.le_of_lt (show 0 < m*p by jp))
    rw [show m*p*(9*m*p*(9*m*p))=81*(m^3*p^3) by grind,
        show m*p*(q*r)=m*p*q*r by grind] at h3
    omega
  have h3 : 20992*m^5 < p := by
    have h0 : 0 < m^5 := by jp
    have h4 := Int.mul_le_mul_of_nonneg_right hm (Int.le_of_lt h0)
    rw [show m*m^5=m^6 by grind] at h4
    omega
  have h4 := Int.mul_lt_mul_of_pos_right h3 (show 0 < p^3 by jp)
  have h5 : p^2*p^2 < p^2*p^2 := by
    calc
      _ ≤ 16*m*h*(16*m*h) := pj
      _ = (256*m^2)*h^2 := by grind
      _ ≤ (256*m^2)*(82*(m^3*p^3)) := Int.mul_le_mul_of_nonneg_left h2 (Int.le_of_lt (by jp))
      _ = 20992*m^5*p^3 := by grind
      _ < p*p^3 := h4
      _ = _ := by grind
  omega

theorem large_r (hm : 100 ≤ m) (hp : 500*m^6 < p) (hq : p < q) (hr : q < r)
    (pb : 0 < b) (pc : 0 < c) (pd : 0 < d) (pe : 0 < e) (pf : 0 < f) (pg : 0 < g) (ph : 0 < h)
    (hb : b^2=m*p+1) (hc : c^2=m*q+1) (hd : d^2=m*r+1) (he : e^2=m*p*q+1)
    (hf : f^2=m*p*r+1) (hg : g^2=m*q*r+1) (hh : h^2=m*p*q*r+1) : 9*m*p < r := by
  have h0 : 0 < m^6 := by jp
  have h1 := estimate hm (by omega) (by omega) (by omega) pb pc pd pe pf pg ph hb hc hd he hf hg hh
  have h2 : 1 ≤ ((J m p q r b c d e f g h).natAbs : Int) := by
    have h3 : J m p q r b c d e f g h ≠ 0 := nonzero hm hb hc hd
    omega
  have h4 := Int.mul_le_mul_of_nonneg_left h2 (Int.le_of_lt (show 0 < p^2 by jp))
  rw [Int.mul_one] at h4
  exact final_bound hm hp (Int.le_of_lt hq) (Int.le_of_lt hr) hh (Int.le_trans h4 h1)

#print axioms estimate
#print axioms large_r
end CubeJ


/-! ## CubeReduction -/

namespace CubeNatural
set_option maxHeartbeats 1200000
open CubeGap CubeNorm CubeCongruence

/-- The large-base range excluded in CubeAnalytic. Every inequality is integral. -/
def Region (m p q r : Nat) : Prop :=
  100 ≤ m ∧ 56*m^4 < p ∧ p < q ∧ q < r ∧ q < 17*m^2*p ∧ r < 100*m*p*q ∧
  p*q < 17*m^4*r ∧ 4*p*q*(64*m^4)^2 < (640*m^4+p)^2*r

def SmallBase (m : Nat) : Prop :=
  m=3 ∨ m=8 ∨ m=15 ∨ m=24 ∨ m=35 ∨ m=48 ∨ m=63 ∨ m=80 ∨ m=99

private theorem small_cases {a m : Int} (ha : a^2=m+1) (pa : 0 < a)
    (hm : 3 ≤ m) (hm' : m < 100) :
    m=3 ∨ m=8 ∨ m=15 ∨ m=24 ∨ m=35 ∨ m=48 ∨ m=63 ∨ m=80 ∨ m=99 := by
  have ha' : a ≤ 10 := by
    by_cases h : a ≤ 10
    · exact h
    have t := Int.mul_self_le_mul_self (show (0:Int) ≤ 11 by decide) (show 11 ≤ a by omega)
    rw [show a*a=a^2 by grind] at t
    omega
  have t : a=1 ∨ a=2 ∨ a=3 ∨ a=4 ∨ a=5 ∨ a=6 ∨ a=7 ∨ a=8 ∨ a=9 ∨ a=10 := by omega
  rcases t with e|e|e|e|e|e|e|e|e|e <;> rw [e] at ha <;> omega

theorem range_int {m p q r a b c d e f g h : Int}
    (hm : 0 < m) (hp : 5*m < p) (hp0 : 100000 < p) (hq : p < q) (hr : q < r)
    (pa : 0 < a) (pb : 0 < b) (pc : 0 < c) (pd : 0 < d)
    (pe : 0 < e) (pf : 0 < f) (pg : 0 < g) (ph : 0 < h)
    (ha : a^2=m+1) (hb : b^2=m*p+1) (hc : c^2=m*q+1) (hd : d^2=m*r+1)
    (he : e^2=m*p*q+1) (hf : f^2=m*p*r+1) (hg : g^2=m*q*r+1) (hh : h^2=m*p*q*r+1) :
    3 ≤ m ∧ 4*m^2 < p ∧ q < 17*m^2*p ∧ r < 100*m*p*q ∧
      (100 ≤ m → 56*m^4 < p ∧ p*q < 17*m^4*r ∧
        4*p*q*(64*m^4)^2 < (640*m^4+p)^2*r) := by
  obtain ⟨hm3,hp4,_,ht⟩ := reduce_bounds hm hp hp0 hq hr pa pb pc pd pe pf pg ph ha hb hc hd he hf hg hh
  by_cases hs : m < 100
  · obtain ⟨h1,h2⟩ := CubeHeightSmall.bounds hm3 hs hp0 hq hr pa pb pc pd pe pf pg ph ha hb hc hd he hf hg hh
    exact ⟨hm3,hp4,h1,h2,by omega⟩
  have hm100 : 100 ≤ m := by omega
  have pa1 : 1 < a := by
    by_cases t : a=1
    · rw [t] at ha
      omega
    omega
  obtain ⟨jump,height,u,v,rfl,rfl,gap,_,gap',_⟩ := ht hm100
  obtain ⟨hp56,hq17,_,hdcap,hsq⟩ := CubeFourth.large hm100 hp4 hq hr pa1 pb pc pd pe pf pg ph
    ha hb hc hd he hf hg hh jump gap gap'
  refine ⟨hm3,hp4,hq17,height,fun _ => ⟨hp56,?_,hsq⟩⟩
  have hp100 : 100*m^2 < p := by
    have h1 := Int.mul_self_le_mul_self (show (0:Int) ≤ 100 by decide) hm100
    rw [show m*m=m^2 by grind] at h1
    have h2 := Int.mul_le_mul_of_nonneg_right h1 (show 0 ≤ m^2 by omega)
    rw [show m^2*m^2=m^4 by grind] at h2
    omega
  obtain ⟨hw,hup,hw'⟩ := CubeWide.from_cube hm100 hp100 hq hr pb pc pd pe pf pg ph hb hc hd he hf hg hh
  have hl := CubeUniform.z_limit hm100 (by omega) (by omega) hb (norm hc hd he hf hg hh)
    (den_pos _ _ _ _ _ _ (by omega)) (Int.gcd_dvd_left _ _) (Int.gcd_dvd_right _ _) gap' hdcap hw hup hw'
  rcases hl with k|⟨hk,hk'⟩
  · exact k
  have := CubeJ.large_r hm100 hk hq hr pb pc pd pe pf pg ph hb hc hd he hf hg hh
  omega

private theorem getRoot {n : Nat} (h : step n) : ∃ x : Int, 0 < x ∧ x^2 = (n : Int)+1 := by
  obtain ⟨a,ha⟩ := h
  have hn : a ≠ 0 := by
    intro z
    rw [z] at ha
    simp at ha
  exact ⟨a, by omega, by rw [← Int.natCast_pow,ha]; simp⟩

/-- The natural-number statement directly under the eight original equations. -/
theorem reduction {m p q r : Nat} (hm : 0 < m) (hp : 1 < p) (hq : p < q) (hr : q < r)
    (cube : Cube m p q r) :
    100000 < p ∧ 4*m^2 < p ∧ q < 17*m^2*p ∧ r < 100*m*p*q ∧
    (SmallBase m ∨ Region m p q r) := by
  have h100 := least_gt_100000 hm hp hq hr cube
  have h5 := (growth hm hp (by omega) (by omega) cube).1
  obtain ⟨am,bm,cm,dm,em,fm,gm,hm'⟩ := cube
  obtain ⟨a,pa,ha⟩ := getRoot am
  obtain ⟨b,pb,hb⟩ := getRoot bm
  obtain ⟨c,pc,hc⟩ := getRoot cm
  obtain ⟨d,pd,hd⟩ := getRoot dm
  obtain ⟨e,pe,he⟩ := getRoot em
  obtain ⟨f,pf,hf⟩ := getRoot fm
  obtain ⟨g,pg,hg⟩ := getRoot gm
  obtain ⟨h,ph,hh⟩ := getRoot hm'
  simp only [Int.natCast_mul] at hb hc hd he hf hg hh
  obtain ⟨hm3,h4,h17,h100r,hl⟩ := range_int (m:=m) (p:=p) (q:=q) (r:=r)
    (by omega) (by omega) (by omega) (by omega) (by omega)
    pa pb pc pd pe pf pg ph ha hb hc hd he hf hg hh
  have hQ : q < 17*m^2*p := Int.ofNat_lt.mp (by simpa using h17)
  have hR : r < 100*m*p*q := Int.ofNat_lt.mp (by simpa using h100r)
  refine ⟨h100,Int.ofNat_lt.mp (by simpa using h4),hQ,hR,?_⟩
  by_cases hs : m < 100
  · left
    have h0 := small_cases ha pa hm3 (by omega)
    unfold SmallBase
    omega
  right
  obtain ⟨h56,hz,hd'⟩ := hl (by omega)
  exact ⟨by omega,Int.ofNat_lt.mp (by simpa using h56),hq,hr,hQ,hR,
    Int.ofNat_lt.mp (by simpa using hz),Int.ofNat_lt.mp (by simpa using hd')⟩

/-- Ordered form of the target proved in CubeThree. -/
def NoThree : Prop :=
  ∀ m p q r : Nat, 0 < m → 1 < p → p < q → q < r → ¬ Cube m p q r

/-- Small-base target, proved in SmallExclusion with no assumed upper bound on p. -/
def SmallExclusion : Prop :=
  ∀ m p q r : Nat, SmallBase m → 100000 < p → p < q → q < r →
    4*m^2 < p → q < 17*m^2*p → r < 100*m*p*q → ¬ Cube m p q r

def RegionExclusion : Prop :=
  ∀ m p q r : Nat, Region m p q r → ¬ Cube m p q r

/-- This equivalence is a reduction. It does not assert either exclusion. -/
theorem remaining : NoThree ↔ SmallExclusion ∧ RegionExclusion := by
  constructor
  · intro ht
    constructor
    · intro m p q r hs hp hq hr _ _ _
      unfold SmallBase at hs
      exact ht m p q r (by omega) (by omega) hq hr
    · intro m p q r h
      obtain ⟨hm,hp,hq,hr,_⟩ := h
      have h1 : 0 < m^4 := Nat.pow_pos (by omega)
      exact ht m p q r (by omega) (by omega) hq hr
  · rintro ⟨hs,hl⟩ m p q r hm hp hq hr hc
    obtain ⟨h100,h4,h17,hR,hcases⟩ := reduction hm hp hq hr hc
    rcases hcases with h|h
    · exact hs m p q r h h100 hq hr h4 h17 hR hc
    · exact hl m p q r h hc

#print axioms range_int
#print axioms reduction
#print axioms remaining

end CubeNatural
