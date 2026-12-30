import Cube3Range

/-! An integer linear form eliminating the first-order square-root terms. -/
namespace SmallJ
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
    (ht : 100 ≤ t) (ha : 3 ≤ a) (he : 0 ≤ e) (he' : 3*(e*t) ≤ a)
    (hh : 0 < h) (hn : 1 ≤ n) (hk : 1 ≤ k) (hk' : k ≤ 5)
    (hx : 0 < X+(n*a+e)*h)
    (hnorm : X*(X+2*(n*a+e)*h) = a*D+B)
    (hd : mag (t*D) ≤ 5*n*h^2)
    (hb : mag (t^2*B) ≤ k*a*h^2) :
    mag (t^2*(2*n*h*X-D)) ≤ (k+50)*h^2 := by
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
  have hrem : mag ((t*X)*(t*X+2*(e*t)*h)) ≤ 50*a*h^2 := by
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
    _ ≤ k*a*h^2 + 50*a*h^2 := Int.add_le_add hb hrem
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

private theorem u_bound (hm : 3 ≤ m) (ht : 100 ≤ t)
    (hp : t ≤ p) (hq : t ≤ q) (hr : t ≤ r)
    (pb : 0 < b) (pc : 0 < c) (pd : 0 < d) (ph : 0 < h)
    (hb : b^2=m*p+1) (hc : c^2=m*q+1) (hd : d^2=m*r+1) (hh : h^2=m*p*q*r+1) :
    mag (t^2*(2*h*(b*c*d-m*h)-m*(p*q+p*r+q*r))) ≤ 55*h^2 := by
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
  have ha := approx (k:=5) ht hm (by omega) (by omega) ph (by omega) (by omega) (by omega)
    (by rw [show b*c*d-m*h+(1*m+0)*h=b*c*d by grind]; jp) hn
  rw [show 2*(1:Int)*h=2*h by grind, show ((5:Int)+50)=55 by rfl] at ha
  apply ha
  · rw [show t*(m*(p*q+p*r+q*r))=m*(t*(p*q+p*r+q*r)) by grind]
    rw [mpos (show 0 < m*(t*(p*q+p*r+q*r)) by
      have : 0 < p*q := by jp
      have : 0 < p*r := by jp
      have : 0 < q*r := by jp
      jp)]
    omega
  · rw [show t^2*(m*(p+q+r)+1-m^2)=m*(t^2*(p+q+r))+t^2-m*(m*t^2) by grind,
      show (5:Int)*m*h^2 = 5*(m*h^2) by grind]
    apply mle <;> omega

private theorem v_bound (hm : 3 ≤ m) (ht : 100 ≤ t)
    (hp : t ≤ p) (hq : t ≤ q) (hr : t ≤ r)
    (pb : 0 < b) (pe : 0 < e) (pf : 0 < f) (ph : 0 < h)
    (hb : b^2=m*p+1) (he : e^2=m*p*q+1) (hf : f^2=m*p*r+1) (hh : h^2=m*p*q*r+1) :
    mag (t^2*(4*h*(2*b*e*f-(2*(m*p)+1)*h)-(4*m*p*(q+r)-q*r))) ≤ 55*h^2 := by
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
  have ha := approx (k:=5) ht (show 3 ≤ m*p by omega) (by omega) (by rw [Int.one_mul]; omega)
    ph (by omega) (by omega) (by omega)
    (by rw [show 2*b*e*f-(2*(m*p)+1)*h+(2*(m*p)+1)*h=2*b*e*f by grind]; jp) hn
  rw [show (2:Int)*2=4 by rfl, show ((5:Int)+50)=55 by rfl] at ha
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
    have h17 := Int.mul_le_mul_of_nonneg_left (show 4*(t^2*(q+r))+3*t^2 ≤ 5*h^2 by omega)
      (Int.le_of_lt h13)
    rw [show m*p*(4*(t^2*(q+r))+3*t^2) = 4*(m*p*(t^2*(q+r)))+3*(m*p*t^2) by grind,show m*p*(5*h^2)=5*(m*p*h^2) by grind] at h17
    have h18 := Int.mul_le_mul_of_nonneg_right (show 1 ≤ m*p by omega) (Int.le_of_lt h0)
    rw [Int.one_mul] at h18
    have h19 : 0 < m*p*(t^2*(q+r)) := by jp
    have h20 : 0 < m*p*(m*p*t^2) := by jp
    rw [show t^2*(4*(m*p)*(q+r)-4*(m*p)^2+3) =
        4*(m*p*(t^2*(q+r)))-4*(m*p*(m*p*t^2))+3*t^2 by grind,
        show 5*(m*p)*h^2 = 5*(m*p*h^2) by grind]
    apply mle <;> omega

def J (m p q r b c d e f g h : Int) : Int :=
  (8*m-1)*(b*c*d-m*h)-2*m*((2*b*e*f-(2*(m*p)+1)*h)+
    (2*c*e*g-(2*(m*q)+1)*h)+(2*d*f*g-(2*(m*r)+1)*h))

theorem nonzero (hm : 3 ≤ m)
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

private theorem combine {X Y Z W : Int} (hm : 3 ≤ m) (ph : 0 < h)
    (hx : mag X ≤ 55*h^2) (hy : mag Y ≤ 55*h^2)
    (hz : mag Z ≤ 55*h^2) (hw : mag W ≤ 55*h^2) :
    mag ((8*m-1)*X-m*(Y+Z+W)) ≤ 610*m*h^2 := by
  have h1 := madd Y Z
  have h2 := madd (Y+Z) W
  have h3 : 0 < h^2 := by jp
  calc
    _ ≤ mag ((8*m-1)*X)+mag (m*(Y+Z+W)) := msub _ _
    _ = (8*m-1)*mag X + m*mag (Y+Z+W) := by
      rw [mmul,mmul m,mpos (show 0 < 8*m-1 by omega),mpos (show 0 < m by omega)]
    _ ≤ (8*m-1)*(55*h^2)+m*(165*h^2) := Int.add_le_add
      (Int.mul_le_mul_of_nonneg_left hx (by omega)) (Int.mul_le_mul_of_nonneg_left (by omega) (by omega))
    _ = (605*m-55)*h^2 := by grind
    _ ≤ _ := Int.mul_le_mul_of_nonneg_right (by omega) (Int.le_of_lt h3)

theorem estimate (hm : 3 ≤ m) (hp : 100 ≤ p) (hq : p ≤ q) (hr : p ≤ r)
    (pb : 0 < b) (pc : 0 < c) (pd : 0 < d) (pe : 0 < e) (pf : 0 < f) (pg : 0 < g) (ph : 0 < h)
    (hb : b^2=m*p+1) (hc : c^2=m*q+1) (hd : d^2=m*r+1) (he : e^2=m*p*q+1)
    (hf : f^2=m*p*r+1) (hg : g^2=m*q*r+1) (hh : h^2=m*p*q*r+1) :
    p^2 * ((J m p q r b c d e f g h).natAbs : Int) ≤ 305*m*h := by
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
    _ ≤ 610*m*h^2 := by
      refine Int.le_trans (Int.le_of_eq ?_) hs
      congr 1
      unfold J
      grind
    _ = _ := by grind


end SmallJ
namespace SmallJ
set_option maxHeartbeats 900000

theorem height {m p q r b c d e f g h : Int}
    (hm : 3 ≤ m) (hm' : m ≤ 100) (hp : 100 ≤ p) (hq : p ≤ q) (hr : q ≤ r)
    (hq' : q ≤ 10^6*p)
    (pb : 0 < b) (pc : 0 < c) (pd : 0 < d) (pe : 0 < e) (pf : 0 < f) (pg : 0 < g) (ph : 0 < h)
    (hb : b^2=m*p+1) (hc : c^2=m*q+1) (hd : d^2=m*r+1) (he : e^2=m*p*q+1)
    (hf : f^2=m*p*r+1) (hg : g^2=m*q*r+1) (hh : h^2=m*p*q*r+1) :
    p^2 ≤ 10^20*r := by
  have hp2 : 0 < p^2 := Int.pow_pos (by omega)
  have hpr : 0 < p^2*r := Int.mul_pos hp2 (by omega)
  have hj := estimate hm hp hq (by omega) pb pc pd pe pf pg ph hb hc hd he hf hg hh
  have hn := nonzero (e:=e) (f:=f) (g:=g) (h:=h) hm hb hc hd
  have h1 : 1 ≤ ((J m p q r b c d e f g h).natAbs : Int) := by omega
  have h2 := Int.mul_le_mul_of_nonneg_left h1 (Int.le_of_lt hp2)
  rw [Int.mul_one] at h2
  have h3 := Int.mul_le_mul_of_nonneg_right hm' (Int.le_of_lt ph)
  rw [show 305*m*h=305*(m*h) by grind] at hj
  have h4 := Int.mul_self_le_mul_self (Int.le_of_lt hp2) (show p^2 ≤ 30500*h by omega)
  rw [show 30500*h*(30500*h) = 930250000*h^2 by grind] at h4
  have h5 := Int.mul_le_mul hm' hq' (show 0 ≤ q by omega) (by omega)
  have h6 := Int.mul_le_mul_of_nonneg_right h5 (show 0 ≤ p*r from Int.le_of_lt
      (Int.mul_pos (by omega) (by omega)))
  rw [show m*q*(p*r) = m*p*q*r by grind, show 100*(10^6*p)*(p*r)=10^8*(p^2*r) by grind] at h6
  apply Int.le_of_mul_le_mul_left _ hp2
  rw [show p^2*(10^20*r)=10^20*(p^2*r) by grind]
  omega

#print axioms height
end SmallJ
