import EightMinors
/-!
# Algebraic obstruction for the shifted square cube

P0,P1,P2,P3,P4,P7,P8,P9 keep the monomials of the certificate with no m factor.
The corresponding R forms multiply them by b*c and reduce modulo m. The four new
variables E,F,G,H denote a*b*c*e, a*b*d*f, a*c*d*g, b*c*d*h respectively.
The theorem modular_obstruction rules out simultaneous divisibility by m.
-/
namespace CubeObstruction
set_option maxHeartbeats 4000000
set_option maxRecDepth 4000
set_option Elab.async false

private def eqm (m x y : Int) := m ∣ x-y

private theorem plus {m x y a b : Int} (hx : eqm m x a) (hy : eqm m y b) :
    eqm m (x+y) (a+b) := by
  unfold eqm at *
  rw [show x+y-(a+b) = (x-a)+(y-b) by omega]
  exact Int.dvd_add hx hy

private theorem times {m x y a b : Int} (hx : eqm m x a) (hy : eqm m y b) :
    eqm m (x*y) (a*b) := by
  unfold eqm at *
  rw [show x*y-a*b = (x-a)*y+a*(y-b) by grind]
  exact Int.dvd_add (Int.dvd_mul_of_dvd_left hx) (Int.dvd_mul_of_dvd_right hy)

private theorem refl {m x : Int} : eqm m x x := by
  unfold eqm
  simp

private theorem divide {m x y : Int} (h : eqm m x y) (hx : m ∣ x) : m ∣ y := by
  unfold eqm at h
  have := Int.dvd_sub hx h
  rwa [show x-(x-y) = y by omega] at this

private theorem down {m n x y : Int} (h : n ∣ m) (hx : eqm m x y) : eqm n x y :=
  Int.dvd_trans h hx

private theorem sign {m x : Int} (hm : 1 < m) (hx : m ∣ x^2-1) :
    ∃ n v : Int, 1 < n ∧ n ∣ m ∧ (v = 1 ∨ v = -1) ∧ eqm n x v := by
  by_cases hg : Int.gcd m (x-1) = 1
  · refine ⟨m,-1,hm,Int.dvd_refl _,Or.inr rfl,?_⟩
    unfold eqm
    rw [show x-(-1) = x+1 by omega]
    rw [show x^2-1 = (x-1)*(x+1) by grind] at hx
    have hz := Int.dvd_gcd_mul_iff_dvd_mul.mpr hx
    rwa [hg, Int.ofNat_one, Int.one_mul] at hz
  · have nz : Int.gcd m (x-1) ≠ 0 := by
      intro heq; have := Int.gcd_eq_zero_iff.mp heq
      omega
    exact ⟨↑(Int.gcd m (x-1)),1,by omega,Int.gcd_dvd_left _ _,Or.inl rfl,
      Int.gcd_dvd_right _ _⟩

private theorem four {m e f g h : Int} (hm : 1 < m)
    (he : m ∣ e^2-1) (hf : m ∣ f^2-1) (hg : m ∣ g^2-1) (hh : m ∣ h^2-1) :
    ∃ n u v w z : Int, 1 < n ∧ n ∣ m ∧
      (u = 1 ∨ u = -1) ∧ (v = 1 ∨ v = -1) ∧ (w = 1 ∨ w = -1) ∧ (z = 1 ∨ z = -1) ∧
      eqm n e u ∧ eqm n f v ∧ eqm n g w ∧ eqm n h z := by
  obtain ⟨a,u,ha,hma,hu,hea⟩ := sign hm he
  obtain ⟨b,v,hb,hab,hv,hfb⟩ := sign ha (Int.dvd_trans hma hf)
  have hmb := Int.dvd_trans hab hma
  obtain ⟨c,w,hc,hbc,hw,hgc⟩ := sign hb (Int.dvd_trans hmb hg)
  have hmc := Int.dvd_trans hbc hmb
  obtain ⟨n,z,hn,hcn,hz,hhn⟩ := sign hc (Int.dvd_trans hmc hh)
  have hbn := Int.dvd_trans hcn hbc
  exact ⟨n,u,v,w,z,hn,Int.dvd_trans hcn hmc,hu,hv,hw,hz,
    down (Int.dvd_trans hbn hab) hea,down hbn hfb,down hcn hgc,hhn⟩

def R0 (p q r e f g h : Int) : Int :=
  ((((((((57)*(p*q))*(g*f)) +
    ((((1746)*p)*(g*f)) +
    (((-281)*q)*(g*f)))) +
    (((((74)*r)*(g*f)) +
    ((-19192)*(g*f))) +
    ((((201)*p)*(g*(e*h))) +
    ((1920)*(g*(e*h)))))) +
    ((((((-315)*q)*(f*(e*h))) +
    ((-5733)*(f*(e*h)))) +
    ((((-682)*(p*q))*1) +
    (((-6413)*p)*1))) +
    (((((3219)*q)*1) +
    (((67)*r)*1)) +
    (((35818)*1) +
    (((-19)*(p*q))*h))))) +
    (((((((-1170)*p)*h) +
    (((583)*q)*h)) +
    ((((-74)*r)*h) +
    ((19719)*h))) +
    (((((-67)*(p*q))*(f*e)) +
    (((-430)*p)*(f*e))) +
    ((((-3092)*q)*(f*e)) +
    ((-6860)*(f*e))))) +
    ((((((105)*(p*q))*(g*e)) +
    (((2185)*p)*(g*e))) +
    ((((-86)*q)*(g*e)) +
    ((-1227)*(g*e)))) +
    ((((-8798)*(g*(f*h))) +
    (((-123)*(p*q))*e)) +
    ((((48)*(p*r))*e) +
    (((-1952)*p)*e)))))) +
    (((((((-12)*(q*r))*e) +
    ((((5961)*q)*e) +
    (((-21)*r)*e))) +
    ((((-24741)*e) +
    (((-64)*p)*(f*h))) +
    ((((-2032)*q)*(f*h)) +
    (((32)*r)*(f*h))))) +
    (((((-2326)*(f*h)) +
    (((-510)*p)*(g*h))) +
    ((((16)*q)*(g*h)) +
    (((-8)*r)*(g*h)))) +
    ((((4678)*(g*h)) +
    (((253)*p)*(g*(f*e)))) +
    ((((1783)*q)*(g*(f*e))) +
    (((-96)*r)*(g*(f*e))))))) +
    ((((((33493)*(g*(f*e))) +
    ((3708)*((g*f)*(e*h)))) +
    ((((1268)*(p*q))*g) +
    (((-32)*(p*r))*g))) +
    (((((5257)*p)*g) +
    (((747)*q)*g)) +
    (((-8286)*g) +
    (((-208)*(p*q))*f)))) +
    ((((((69)*p)*f) +
    (((8)*(q*r))*f)) +
    ((((-5194)*q)*f) +
    ((2884)*f))) +
    (((((629)*p)*(e*h)) +
    (((-1765)*q)*(e*h))) +
    ((((96)*r)*(e*h)) +
    ((-24790)*(e*h))))))))
private theorem substitute0 {n p q r e f g h u v w z : Int}
    (he : eqm n e u) (hf : eqm n f v) (hg : eqm n g w) (hh : eqm n h z) :
    eqm n (R0 p q r e f g h) (R0 p q r u v w z) := by
  unfold R0
  exact (plus (plus (plus (plus (plus (times refl (times hg hf)) (plus (times refl (times hg hf)) (times refl (times hg hf)))) (plus (plus (times refl (times hg hf)) (times refl (times hg hf))) (plus (times refl (times hg (times he hh))) (times refl (times hg (times he hh)))))) (plus (plus (plus (times refl (times hf (times he hh))) (times refl (times hf (times he hh)))) (plus (times refl refl) (times refl refl))) (plus (plus (times refl refl) (times refl refl)) (plus (times refl refl) (times refl hh))))) (plus (plus (plus (plus (times refl hh) (times refl hh)) (plus (times refl hh) (times refl hh))) (plus (plus (times refl (times hf he)) (times refl (times hf he))) (plus (times refl (times hf he)) (times refl (times hf he))))) (plus (plus (plus (times refl (times hg he)) (times refl (times hg he))) (plus (times refl (times hg he)) (times refl (times hg he)))) (plus (plus (times refl (times hg (times hf hh))) (times refl he)) (plus (times refl he) (times refl he)))))) (plus (plus (plus (plus (times refl he) (plus (times refl he) (times refl he))) (plus (plus (times refl he) (times refl (times hf hh))) (plus (times refl (times hf hh)) (times refl (times hf hh))))) (plus (plus (plus (times refl (times hf hh)) (times refl (times hg hh))) (plus (times refl (times hg hh)) (times refl (times hg hh)))) (plus (plus (times refl (times hg hh)) (times refl (times hg (times hf he)))) (plus (times refl (times hg (times hf he))) (times refl (times hg (times hf he))))))) (plus (plus (plus (plus (times refl (times hg (times hf he))) (times refl (times (times hg hf) (times he hh)))) (plus (times refl hg) (times refl hg))) (plus (plus (times refl hg) (times refl hg)) (plus (times refl hg) (times refl hf)))) (plus (plus (plus (times refl hf) (times refl hf)) (plus (times refl hf) (times refl hf))) (plus (plus (times refl (times he hh)) (times refl (times he hh))) (plus (times refl (times he hh)) (times refl (times he hh))))))))
def R1 (p q r e f g h : Int) : Int :=
  ((((((((837)*(p*q))*(g*f)) +
    ((((2107)*p)*(g*f)) +
    (((290)*q)*(g*f)))) +
    (((((91)*r)*(g*f)) +
    ((-9899)*(g*f))) +
    ((((81)*p)*(g*(e*h))) +
    ((-1851)*(g*(e*h)))))) +
    ((((((-1755)*q)*(f*(e*h))) +
    ((-10047)*(f*(e*h)))) +
    ((((-1146)*(p*q))*1) +
    (((-5790)*p)*1))) +
    (((((766)*q)*1) +
    (((-256)*r)*1)) +
    (((51098)*1) +
    (((-279)*(p*q))*h))))) +
    (((((((-2332)*p)*h) +
    (((-491)*q)*h)) +
    ((((-91)*r)*h) +
    ((18438)*h))) +
    (((((-27)*(p*q))*(f*e)) +
    (((-418)*p)*(f*e))) +
    ((((636)*q)*(f*e)) +
    ((-10448)*(f*e))))) +
    ((((((585)*(p*q))*(g*e)) +
    (((5428)*p)*(g*e))) +
    ((((806)*q)*(g*e)) +
    ((-5036)*(g*e)))) +
    ((((-5770)*(g*(f*h))) +
    (((-209)*(p*q))*e)) +
    ((((36)*(p*r))*e) +
    (((-1665)*p)*e)))))) +
    (((((((3)*(q*r))*e) +
    ((((4104)*q)*e) +
    (((223)*r)*e))) +
    ((((-26496)*e) +
    (((-48)*p)*(f*h))) +
    ((((-2026)*q)*(f*h)) +
    (((24)*r)*(f*h))))) +
    (((((-238)*(f*h)) +
    (((-1041)*p)*(g*h))) +
    ((((-4)*q)*(g*h)) +
    (((2)*r)*(g*h)))) +
    ((((640)*(g*h)) +
    (((-192)*p)*(g*(f*e)))) +
    ((((1206)*q)*(g*(f*e))) +
    (((-104)*r)*(g*(f*e))))))) +
    ((((((24813)*(g*(f*e))) +
    ((-4504)*((g*f)*(e*h)))) +
    ((((1018)*(p*q))*g) +
    (((-24)*(p*r))*g))) +
    (((((2031)*p)*g) +
    (((888)*q)*g)) +
    (((-3852)*g) +
    (((-205)*(p*q))*f)))) +
    ((((((602)*p)*f) +
    (((-2)*(q*r))*f)) +
    ((((-2674)*q)*f) +
    ((4448)*f))) +
    (((((1136)*p)*(e*h)) +
    (((-1090)*q)*(e*h))) +
    ((((104)*r)*(e*h)) +
    ((-22277)*(e*h))))))))
private theorem substitute1 {n p q r e f g h u v w z : Int}
    (he : eqm n e u) (hf : eqm n f v) (hg : eqm n g w) (hh : eqm n h z) :
    eqm n (R1 p q r e f g h) (R1 p q r u v w z) := by
  unfold R1
  exact (plus (plus (plus (plus (plus (times refl (times hg hf)) (plus (times refl (times hg hf)) (times refl (times hg hf)))) (plus (plus (times refl (times hg hf)) (times refl (times hg hf))) (plus (times refl (times hg (times he hh))) (times refl (times hg (times he hh)))))) (plus (plus (plus (times refl (times hf (times he hh))) (times refl (times hf (times he hh)))) (plus (times refl refl) (times refl refl))) (plus (plus (times refl refl) (times refl refl)) (plus (times refl refl) (times refl hh))))) (plus (plus (plus (plus (times refl hh) (times refl hh)) (plus (times refl hh) (times refl hh))) (plus (plus (times refl (times hf he)) (times refl (times hf he))) (plus (times refl (times hf he)) (times refl (times hf he))))) (plus (plus (plus (times refl (times hg he)) (times refl (times hg he))) (plus (times refl (times hg he)) (times refl (times hg he)))) (plus (plus (times refl (times hg (times hf hh))) (times refl he)) (plus (times refl he) (times refl he)))))) (plus (plus (plus (plus (times refl he) (plus (times refl he) (times refl he))) (plus (plus (times refl he) (times refl (times hf hh))) (plus (times refl (times hf hh)) (times refl (times hf hh))))) (plus (plus (plus (times refl (times hf hh)) (times refl (times hg hh))) (plus (times refl (times hg hh)) (times refl (times hg hh)))) (plus (plus (times refl (times hg hh)) (times refl (times hg (times hf he)))) (plus (times refl (times hg (times hf he))) (times refl (times hg (times hf he))))))) (plus (plus (plus (plus (times refl (times hg (times hf he))) (times refl (times (times hg hf) (times he hh)))) (plus (times refl hg) (times refl hg))) (plus (plus (times refl hg) (times refl hg)) (plus (times refl hg) (times refl hf)))) (plus (plus (plus (times refl hf) (times refl hf)) (plus (times refl hf) (times refl hf))) (plus (plus (times refl (times he hh)) (times refl (times he hh))) (plus (times refl (times he hh)) (times refl (times he hh))))))))
def R2 (p q r e f g h : Int) : Int :=
  ((((((((192)*(p*q))*(g*f)) +
    ((((-202)*p)*(g*f)) +
    (((152)*q)*(g*f)))) +
    (((((-6)*r)*(g*f)) +
    ((-25766)*(g*f))) +
    ((((453)*p)*(g*(e*h))) +
    ((-2306)*(g*(e*h)))))) +
    ((((((-837)*q)*(f*(e*h))) +
    ((-3198)*(f*(e*h)))) +
    ((((-908)*(p*q))*1) +
    (((-6842)*p)*1))) +
    (((((-7385)*q)*1) +
    (((-118)*r)*1)) +
    (((43700)*1) +
    (((-64)*(p*q))*h))))) +
    ((((((-437)*p)*h) +
    ((((-344)*q)*h) +
    (((6)*r)*h))) +
    ((((28521)*h) +
    (((-151)*(p*q))*(f*e))) +
    ((((-278)*p)*(f*e)) +
    (((2596)*q)*(f*e))))) +
    (((((1462)*(f*e)) +
    (((279)*(p*q))*(g*e))) +
    ((((2793)*p)*(g*e)) +
    (((582)*q)*(g*e)))) +
    ((((379)*(g*e)) +
    ((-4160)*(g*(f*h)))) +
    ((((-15)*(p*r))*e) +
    (((780)*p)*e)))))) +
    (((((((12)*(q*r))*e) +
    ((((-75)*q)*e) +
    (((148)*r)*e))) +
    ((((-25864)*e) +
    (((20)*p)*(f*h))) +
    ((((-267)*q)*(f*h)) +
    (((-10)*r)*(f*h))))) +
    (((((-5028)*(f*h)) +
    (((-210)*p)*(g*h))) +
    ((((-16)*q)*(g*h)) +
    (((8)*r)*(g*h)))) +
    ((((-7134)*(g*h)) +
    (((442)*p)*(g*(f*e)))) +
    ((((520)*q)*(g*(f*e))) +
    (((8)*r)*(g*(f*e))))))) +
    ((((((31071)*(g*(f*e))) +
    ((4842)*((g*f)*(e*h)))) +
    ((((223)*(p*q))*g) +
    (((10)*(p*r))*g))) +
    (((((4060)*p)*g) +
    (((-26)*q)*g)) +
    (((-535)*g) +
    (((209)*(p*q))*f)))) +
    ((((((40)*p)*f) +
    (((-8)*(q*r))*f)) +
    ((((6679)*q)*f) +
    ((-7364)*f))) +
    (((((-412)*p)*(e*h)) +
    (((-452)*q)*(e*h))) +
    ((((-8)*r)*(e*h)) +
    ((-32114)*(e*h))))))))
private theorem substitute2 {n p q r e f g h u v w z : Int}
    (he : eqm n e u) (hf : eqm n f v) (hg : eqm n g w) (hh : eqm n h z) :
    eqm n (R2 p q r e f g h) (R2 p q r u v w z) := by
  unfold R2
  exact (plus (plus (plus (plus (plus (times refl (times hg hf)) (plus (times refl (times hg hf)) (times refl (times hg hf)))) (plus (plus (times refl (times hg hf)) (times refl (times hg hf))) (plus (times refl (times hg (times he hh))) (times refl (times hg (times he hh)))))) (plus (plus (plus (times refl (times hf (times he hh))) (times refl (times hf (times he hh)))) (plus (times refl refl) (times refl refl))) (plus (plus (times refl refl) (times refl refl)) (plus (times refl refl) (times refl hh))))) (plus (plus (plus (times refl hh) (plus (times refl hh) (times refl hh))) (plus (plus (times refl hh) (times refl (times hf he))) (plus (times refl (times hf he)) (times refl (times hf he))))) (plus (plus (plus (times refl (times hf he)) (times refl (times hg he))) (plus (times refl (times hg he)) (times refl (times hg he)))) (plus (plus (times refl (times hg he)) (times refl (times hg (times hf hh)))) (plus (times refl he) (times refl he)))))) (plus (plus (plus (plus (times refl he) (plus (times refl he) (times refl he))) (plus (plus (times refl he) (times refl (times hf hh))) (plus (times refl (times hf hh)) (times refl (times hf hh))))) (plus (plus (plus (times refl (times hf hh)) (times refl (times hg hh))) (plus (times refl (times hg hh)) (times refl (times hg hh)))) (plus (plus (times refl (times hg hh)) (times refl (times hg (times hf he)))) (plus (times refl (times hg (times hf he))) (times refl (times hg (times hf he))))))) (plus (plus (plus (plus (times refl (times hg (times hf he))) (times refl (times (times hg hf) (times he hh)))) (plus (times refl hg) (times refl hg))) (plus (plus (times refl hg) (times refl hg)) (plus (times refl hg) (times refl hf)))) (plus (plus (plus (times refl hf) (times refl hf)) (plus (times refl hf) (times refl hf))) (plus (plus (times refl (times he hh)) (times refl (times he hh))) (plus (times refl (times he hh)) (times refl (times he hh))))))))
def R3 (p q r e f g h : Int) : Int :=
  ((((((((465)*(p*q))*(g*f)) +
    ((((811)*p)*(g*f)) +
    (((1171)*q)*(g*f)))) +
    (((((28)*r)*(g*f)) +
    ((-12060)*(g*f))) +
    ((((-846)*p)*(g*(e*h))) +
    ((-3655)*(g*(e*h)))))) +
    ((((((-84)*q)*(f*(e*h))) +
    ((-2537)*(f*(e*h)))) +
    ((((-643)*(p*q))*1) +
    (((-1953)*p)*1))) +
    (((((-5409)*q)*1) +
    (((235)*r)*1)) +
    (((34249)*1) +
    (((-155)*(p*q))*h))))) +
    (((((((-832)*p)*h) +
    (((-1296)*q)*h)) +
    ((((-28)*r)*h) +
    ((12755)*h))) +
    (((((282)*(p*q))*(f*e)) +
    (((452)*p)*(f*e))) +
    ((((2810)*q)*(f*e)) +
    ((29)*(f*e))))) +
    ((((((28)*(p*q))*(g*e)) +
    (((1875)*p)*(g*e))) +
    ((((-56)*q)*(g*e)) +
    ((-1185)*(g*e)))) +
    ((((-2622)*(g*(f*h))) +
    (((-184)*(p*q))*e)) +
    ((((24)*(p*r))*e) +
    (((2439)*p)*e)))))) +
    (((((((-21)*(q*r))*e) +
    ((((-139)*q)*e) +
    (((-135)*r)*e))) +
    ((((-27154)*e) +
    (((-32)*p)*(f*h))) +
    ((((-624)*q)*(f*h)) +
    (((16)*r)*(f*h))))) +
    (((((104)*(f*h)) +
    (((-1135)*p)*(g*h))) +
    ((((28)*q)*(g*h)) +
    (((-14)*r)*(g*h)))) +
    ((((-3601)*(g*h)) +
    (((-89)*p)*(g*(f*e)))) +
    ((((-817)*q)*(g*(f*e))) +
    (((-8)*r)*(g*(f*e))))))) +
    ((((((17249)*(g*(f*e))) +
    ((-4250)*((g*f)*(e*h)))) +
    ((((7)*(p*q))*g) +
    (((-16)*(p*r))*g))) +
    (((((-999)*p)*g) +
    (((745)*q)*g)) +
    (((2431)*g) +
    (((421)*(p*q))*f)))) +
    ((((((713)*p)*f) +
    (((14)*(q*r))*f)) +
    ((((3308)*q)*f) +
    ((3016)*f))) +
    (((((-77)*p)*(e*h)) +
    (((693)*q)*(e*h))) +
    ((((8)*r)*(e*h)) +
    ((-16449)*(e*h))))))))
private theorem substitute3 {n p q r e f g h u v w z : Int}
    (he : eqm n e u) (hf : eqm n f v) (hg : eqm n g w) (hh : eqm n h z) :
    eqm n (R3 p q r e f g h) (R3 p q r u v w z) := by
  unfold R3
  exact (plus (plus (plus (plus (plus (times refl (times hg hf)) (plus (times refl (times hg hf)) (times refl (times hg hf)))) (plus (plus (times refl (times hg hf)) (times refl (times hg hf))) (plus (times refl (times hg (times he hh))) (times refl (times hg (times he hh)))))) (plus (plus (plus (times refl (times hf (times he hh))) (times refl (times hf (times he hh)))) (plus (times refl refl) (times refl refl))) (plus (plus (times refl refl) (times refl refl)) (plus (times refl refl) (times refl hh))))) (plus (plus (plus (plus (times refl hh) (times refl hh)) (plus (times refl hh) (times refl hh))) (plus (plus (times refl (times hf he)) (times refl (times hf he))) (plus (times refl (times hf he)) (times refl (times hf he))))) (plus (plus (plus (times refl (times hg he)) (times refl (times hg he))) (plus (times refl (times hg he)) (times refl (times hg he)))) (plus (plus (times refl (times hg (times hf hh))) (times refl he)) (plus (times refl he) (times refl he)))))) (plus (plus (plus (plus (times refl he) (plus (times refl he) (times refl he))) (plus (plus (times refl he) (times refl (times hf hh))) (plus (times refl (times hf hh)) (times refl (times hf hh))))) (plus (plus (plus (times refl (times hf hh)) (times refl (times hg hh))) (plus (times refl (times hg hh)) (times refl (times hg hh)))) (plus (plus (times refl (times hg hh)) (times refl (times hg (times hf he)))) (plus (times refl (times hg (times hf he))) (times refl (times hg (times hf he))))))) (plus (plus (plus (plus (times refl (times hg (times hf he))) (times refl (times (times hg hf) (times he hh)))) (plus (times refl hg) (times refl hg))) (plus (plus (times refl hg) (times refl hg)) (plus (times refl hg) (times refl hf)))) (plus (plus (plus (times refl hf) (times refl hf)) (plus (times refl hf) (times refl hf))) (plus (plus (times refl (times he hh)) (times refl (times he hh))) (plus (times refl (times he hh)) (times refl (times he hh))))))))
def R4 (p q r e f g h : Int) : Int :=
  ((((((((-219)*(p*q))*(g*f)) +
    ((((642)*p)*(g*f)) +
    (((132)*q)*(g*f)))) +
    (((((-8)*r)*(g*f)) +
    ((-11960)*(g*f))) +
    ((((585)*p)*(g*(e*h))) +
    ((-176)*(g*(e*h)))))) +
    ((((((-147)*q)*(f*(e*h))) +
    ((6)*(f*(e*h)))) +
    ((((420)*(p*q))*1) +
    (((-4682)*p)*1))) +
    (((((-4910)*q)*1) +
    (((169)*r)*1)) +
    (((22717)*1) +
    (((73)*(p*q))*h))))) +
    (((((((-396)*p)*h) +
    (((22)*q)*h)) +
    ((((8)*r)*h) +
    ((10000)*h))) +
    (((((-195)*(p*q))*(f*e)) +
    (((-358)*p)*(f*e))) +
    ((((783)*q)*(f*e)) +
    ((1596)*(f*e))))) +
    ((((((49)*(p*q))*(g*e)) +
    (((736)*p)*(g*e))) +
    ((((130)*q)*(g*e)) +
    ((997)*(g*e)))) +
    ((((1334)*(g*(f*h))) +
    (((144)*(p*q))*e)) +
    ((((6)*(p*r))*e) +
    (((-754)*p)*e)))))) +
    (((((((-12)*(q*r))*e) +
    ((((-677)*q)*e) +
    (((-142)*r)*e))) +
    ((((-19339)*e) +
    (((-8)*p)*(f*h))) +
    ((((784)*q)*(f*h)) +
    (((4)*r)*(f*h))))) +
    (((((-4061)*(f*h)) +
    (((1001)*p)*(g*h))) +
    ((((16)*q)*(g*h)) +
    (((-8)*r)*(g*h)))) +
    ((((-3428)*(g*h)) +
    (((-308)*p)*(g*(f*e)))) +
    ((((210)*q)*(g*(f*e))) +
    (((16)*r)*(g*(f*e))))))) +
    ((((((14878)*(g*(f*e))) +
    ((3492)*((g*f)*(e*h)))) +
    ((((-144)*(p*q))*g) +
    (((-4)*(p*r))*g))) +
    (((((3889)*p)*g) +
    (((-550)*q)*g)) +
    (((1049)*g) +
    (((-313)*(p*q))*f)))) +
    ((((((-574)*p)*f) +
    (((8)*(q*r))*f)) +
    ((((4581)*q)*f) +
    ((-997)*f))) +
    (((((56)*p)*(e*h)) +
    (((-294)*q)*(e*h))) +
    ((((-16)*r)*(e*h)) +
    ((-14777)*(e*h))))))))
private theorem substitute4 {n p q r e f g h u v w z : Int}
    (he : eqm n e u) (hf : eqm n f v) (hg : eqm n g w) (hh : eqm n h z) :
    eqm n (R4 p q r e f g h) (R4 p q r u v w z) := by
  unfold R4
  exact (plus (plus (plus (plus (plus (times refl (times hg hf)) (plus (times refl (times hg hf)) (times refl (times hg hf)))) (plus (plus (times refl (times hg hf)) (times refl (times hg hf))) (plus (times refl (times hg (times he hh))) (times refl (times hg (times he hh)))))) (plus (plus (plus (times refl (times hf (times he hh))) (times refl (times hf (times he hh)))) (plus (times refl refl) (times refl refl))) (plus (plus (times refl refl) (times refl refl)) (plus (times refl refl) (times refl hh))))) (plus (plus (plus (plus (times refl hh) (times refl hh)) (plus (times refl hh) (times refl hh))) (plus (plus (times refl (times hf he)) (times refl (times hf he))) (plus (times refl (times hf he)) (times refl (times hf he))))) (plus (plus (plus (times refl (times hg he)) (times refl (times hg he))) (plus (times refl (times hg he)) (times refl (times hg he)))) (plus (plus (times refl (times hg (times hf hh))) (times refl he)) (plus (times refl he) (times refl he)))))) (plus (plus (plus (plus (times refl he) (plus (times refl he) (times refl he))) (plus (plus (times refl he) (times refl (times hf hh))) (plus (times refl (times hf hh)) (times refl (times hf hh))))) (plus (plus (plus (times refl (times hf hh)) (times refl (times hg hh))) (plus (times refl (times hg hh)) (times refl (times hg hh)))) (plus (plus (times refl (times hg hh)) (times refl (times hg (times hf he)))) (plus (times refl (times hg (times hf he))) (times refl (times hg (times hf he))))))) (plus (plus (plus (plus (times refl (times hg (times hf he))) (times refl (times (times hg hf) (times he hh)))) (plus (times refl hg) (times refl hg))) (plus (plus (times refl hg) (times refl hg)) (plus (times refl hg) (times refl hf)))) (plus (plus (plus (times refl hf) (times refl hf)) (plus (times refl hf) (times refl hf))) (plus (plus (times refl (times he hh)) (times refl (times he hh))) (plus (times refl (times he hh)) (times refl (times he hh))))))))
def R7 (p q r e f g h : Int) : Int :=
  ((((((((-216)*(p*q))*(g*f)) +
    ((((-404)*p)*(g*f)) +
    (((-329)*q)*(g*f)))) +
    (((((100)*r)*(g*f)) +
    ((14731)*(g*f))) +
    ((((429)*p)*(g*(e*h))) +
    ((767)*(g*(e*h)))))) +
    (((((3)*q)*(f*(e*h))) +
    (((-5342)*(f*(e*h))) +
    (((-271)*(p*q))*1))) +
    (((((-1720)*p)*1) +
    (((5177)*q)*1)) +
    ((((-240)*r)*1) +
    ((-22594)*1))))) +
    ((((((72)*(p*q))*h) +
    ((((338)*p)*h) +
    (((873)*q)*h))) +
    (((((-100)*r)*h) +
    ((-3244)*h)) +
    ((((-143)*(p*q))*(f*e)) +
    (((-686)*p)*(f*e))))) +
    ((((((-1647)*q)*(f*e)) +
    ((-6632)*(f*e))) +
    ((((-1)*(p*q))*(g*e)) +
    (((2815)*p)*(g*e)))) +
    (((((-402)*q)*(g*e)) +
    ((-7838)*(g*e))) +
    (((954)*(g*(f*h))) +
    (((87)*(p*q))*e)))))) +
    (((((((45)*(p*r))*e) +
    ((((-854)*p)*e) +
    (((2624)*q)*e))) +
    (((((137)*r)*e) +
    ((34905)*e)) +
    ((((-60)*p)*(f*h)) +
    (((-671)*q)*(f*h))))) +
    (((((30)*r)*(f*h)) +
    (((-308)*(f*h)) +
    (((1117)*p)*(g*h)))) +
    ((((4638)*(g*h)) +
    (((202)*p)*(g*(f*e)))) +
    ((((874)*q)*(g*(f*e))) +
    (((-120)*r)*(g*(f*e))))))) +
    (((((-10286)*(g*(f*e))) +
    (((2112)*((g*f)*(e*h))) +
    (((460)*(p*q))*g))) +
    (((((-30)*(p*r))*g) +
    (((-639)*p)*g)) +
    ((((96)*q)*g) +
    ((-4224)*g)))) +
    ((((((-590)*(p*q))*f) +
    (((-1002)*p)*f)) +
    ((((-4998)*q)*f) +
    ((-12222)*f))) +
    (((((328)*p)*(e*h)) +
    (((-764)*q)*(e*h))) +
    ((((120)*r)*(e*h)) +
    ((13616)*(e*h))))))))
private theorem substitute7 {n p q r e f g h u v w z : Int}
    (he : eqm n e u) (hf : eqm n f v) (hg : eqm n g w) (hh : eqm n h z) :
    eqm n (R7 p q r e f g h) (R7 p q r u v w z) := by
  unfold R7
  exact (plus (plus (plus (plus (plus (times refl (times hg hf)) (plus (times refl (times hg hf)) (times refl (times hg hf)))) (plus (plus (times refl (times hg hf)) (times refl (times hg hf))) (plus (times refl (times hg (times he hh))) (times refl (times hg (times he hh)))))) (plus (plus (times refl (times hf (times he hh))) (plus (times refl (times hf (times he hh))) (times refl refl))) (plus (plus (times refl refl) (times refl refl)) (plus (times refl refl) (times refl refl))))) (plus (plus (plus (times refl hh) (plus (times refl hh) (times refl hh))) (plus (plus (times refl hh) (times refl hh)) (plus (times refl (times hf he)) (times refl (times hf he))))) (plus (plus (plus (times refl (times hf he)) (times refl (times hf he))) (plus (times refl (times hg he)) (times refl (times hg he)))) (plus (plus (times refl (times hg he)) (times refl (times hg he))) (plus (times refl (times hg (times hf hh))) (times refl he)))))) (plus (plus (plus (plus (times refl he) (plus (times refl he) (times refl he))) (plus (plus (times refl he) (times refl he)) (plus (times refl (times hf hh)) (times refl (times hf hh))))) (plus (plus (times refl (times hf hh)) (plus (times refl (times hf hh)) (times refl (times hg hh)))) (plus (plus (times refl (times hg hh)) (times refl (times hg (times hf he)))) (plus (times refl (times hg (times hf he))) (times refl (times hg (times hf he))))))) (plus (plus (plus (times refl (times hg (times hf he))) (plus (times refl (times (times hg hf) (times he hh))) (times refl hg))) (plus (plus (times refl hg) (times refl hg)) (plus (times refl hg) (times refl hg)))) (plus (plus (plus (times refl hf) (times refl hf)) (plus (times refl hf) (times refl hf))) (plus (plus (times refl (times he hh)) (times refl (times he hh))) (plus (times refl (times he hh)) (times refl (times he hh))))))))
def R8 (p q r e f g h : Int) : Int :=
  ((((((((-21)*(p*q))*(g*f)) +
    ((((2548)*p)*(g*f)) +
    (((-863)*q)*(g*f)))) +
    (((((52)*r)*(g*f)) +
    ((-4769)*(g*f))) +
    ((((978)*p)*(g*(e*h))) +
    ((4220)*(g*(e*h)))))) +
    ((((((-936)*q)*(f*(e*h))) +
    ((-5395)*(f*(e*h)))) +
    ((((356)*(p*q))*1) +
    (((-4628)*p)*1))) +
    (((((6548)*q)*1) +
    (((-40)*r)*1)) +
    (((19155)*1) +
    (((7)*(p*q))*h))))) +
    (((((((-1767)*p)*h) +
    (((1107)*q)*h)) +
    ((((-52)*r)*h) +
    ((3628)*h))) +
    (((((-326)*(p*q))*(f*e)) +
    (((-860)*p)*(f*e))) +
    ((((-4452)*q)*(f*e)) +
    ((-8143)*(f*e))))) +
    ((((((312)*(p*q))*(g*e)) +
    (((1773)*p)*(g*e))) +
    ((((416)*q)*(g*e)) +
    ((708)*(g*e)))) +
    ((((-3778)*(g*(f*h))) +
    (((47)*(p*q))*e)) +
    ((((42)*(p*r))*e) +
    (((-4984)*p)*e)))))) +
    (((((((-6)*(q*r))*e) +
    ((((5188)*q)*e) +
    (((-56)*r)*e))) +
    ((((-15573)*e) +
    (((-56)*p)*(f*h))) +
    ((((-1001)*q)*(f*h)) +
    (((28)*r)*(f*h))))) +
    (((((-47)*(f*h)) +
    (((652)*p)*(g*h))) +
    ((((8)*q)*(g*h)) +
    (((-4)*r)*(g*h)))) +
    ((((7001)*(g*h)) +
    (((-417)*p)*(g*(f*e)))) +
    ((((2147)*q)*(g*(f*e))) +
    (((-96)*r)*(g*(f*e))))))) +
    ((((((14426)*(g*(f*e))) +
    ((1594)*((g*f)*(e*h)))) +
    ((((1021)*(p*q))*g) +
    (((-28)*(p*r))*g))) +
    (((((4871)*p)*g) +
    (((-79)*q)*g)) +
    (((-7329)*g) +
    (((-885)*(p*q))*f)))) +
    ((((((-465)*p)*f) +
    (((4)*(q*r))*f)) +
    ((((-7030)*q)*f) +
    ((9740)*f))) +
    (((((1437)*p)*(e*h)) +
    (((-2085)*q)*(e*h))) +
    ((((96)*r)*(e*h)) +
    ((-8823)*(e*h))))))))
private theorem substitute8 {n p q r e f g h u v w z : Int}
    (he : eqm n e u) (hf : eqm n f v) (hg : eqm n g w) (hh : eqm n h z) :
    eqm n (R8 p q r e f g h) (R8 p q r u v w z) := by
  unfold R8
  exact (plus (plus (plus (plus (plus (times refl (times hg hf)) (plus (times refl (times hg hf)) (times refl (times hg hf)))) (plus (plus (times refl (times hg hf)) (times refl (times hg hf))) (plus (times refl (times hg (times he hh))) (times refl (times hg (times he hh)))))) (plus (plus (plus (times refl (times hf (times he hh))) (times refl (times hf (times he hh)))) (plus (times refl refl) (times refl refl))) (plus (plus (times refl refl) (times refl refl)) (plus (times refl refl) (times refl hh))))) (plus (plus (plus (plus (times refl hh) (times refl hh)) (plus (times refl hh) (times refl hh))) (plus (plus (times refl (times hf he)) (times refl (times hf he))) (plus (times refl (times hf he)) (times refl (times hf he))))) (plus (plus (plus (times refl (times hg he)) (times refl (times hg he))) (plus (times refl (times hg he)) (times refl (times hg he)))) (plus (plus (times refl (times hg (times hf hh))) (times refl he)) (plus (times refl he) (times refl he)))))) (plus (plus (plus (plus (times refl he) (plus (times refl he) (times refl he))) (plus (plus (times refl he) (times refl (times hf hh))) (plus (times refl (times hf hh)) (times refl (times hf hh))))) (plus (plus (plus (times refl (times hf hh)) (times refl (times hg hh))) (plus (times refl (times hg hh)) (times refl (times hg hh)))) (plus (plus (times refl (times hg hh)) (times refl (times hg (times hf he)))) (plus (times refl (times hg (times hf he))) (times refl (times hg (times hf he))))))) (plus (plus (plus (plus (times refl (times hg (times hf he))) (times refl (times (times hg hf) (times he hh)))) (plus (times refl hg) (times refl hg))) (plus (plus (times refl hg) (times refl hg)) (plus (times refl hg) (times refl hf)))) (plus (plus (plus (times refl hf) (times refl hf)) (plus (times refl hf) (times refl hf))) (plus (plus (times refl (times he hh)) (times refl (times he hh))) (plus (times refl (times he hh)) (times refl (times he hh))))))))
def R9 (p q r e f g h : Int) : Int :=
  ((((((((-63)*(p*q))*(g*f)) +
    ((((-277)*p)*(g*f)) +
    (((131)*q)*(g*f)))) +
    (((((-1)*r)*(g*f)) +
    ((-508)*(g*f))) +
    ((((42)*p)*(g*(e*h))) +
    ((-786)*(g*(e*h)))))) +
    ((((((84)*q)*(f*(e*h))) +
    ((279)*(f*(e*h)))) +
    ((((-139)*(p*q))*1) +
    (((1477)*p)*1))) +
    (((((-1892)*q)*1) +
    (((-137)*r)*1)) +
    (((-2627)*1) +
    (((21)*(p*q))*h))))) +
    (((((((258)*p)*h) +
    (((-122)*q)*h)) +
    ((((1)*r)*h) +
    ((2198)*h))) +
    (((((-14)*(p*q))*(f*e)) +
    (((-24)*p)*(f*e))) +
    ((((826)*q)*(f*e)) +
    ((-749)*(f*e))))) +
    ((((((-28)*(p*q))*(g*e)) +
    (((-458)*p)*(g*e))) +
    ((((-52)*q)*(g*e)) +
    ((-419)*(g*e)))) +
    ((((-1116)*(g*(f*h))) +
    (((8)*(p*q))*e)) +
    ((((-3)*(p*r))*e) +
    (((1526)*p)*e)))))) +
    (((((((9)*(q*r))*e) +
    ((((-667)*q)*e) +
    (((60)*r)*e))) +
    ((((2460)*e) +
    (((4)*p)*(f*h))) +
    ((((321)*q)*(f*h)) +
    (((-2)*r)*(f*h))))) +
    (((((2238)*(f*h)) +
    (((-428)*p)*(g*h))) +
    ((((-12)*q)*(g*h)) +
    (((6)*r)*(g*h)))) +
    ((((-2181)*(g*h)) +
    (((606)*p)*(g*(f*e)))) +
    ((((-216)*q)*(g*(f*e))) +
    (((-16)*r)*(g*(f*e))))))) +
    ((((((2139)*(g*(f*e))) +
    ((1150)*((g*f)*(e*h)))) +
    ((((-217)*(p*q))*g) +
    (((2)*(p*r))*g))) +
    (((((-1922)*p)*g) +
    (((-176)*q)*g)) +
    (((-39)*g) +
    (((305)*(p*q))*f)))) +
    ((((((84)*p)*f) +
    (((-6)*(q*r))*f)) +
    ((((1779)*q)*f) +
    ((1596)*f))) +
    (((((-524)*p)*(e*h)) +
    (((284)*q)*(e*h))) +
    ((((16)*r)*(e*h)) +
    ((-3719)*(e*h))))))))
private theorem substitute9 {n p q r e f g h u v w z : Int}
    (he : eqm n e u) (hf : eqm n f v) (hg : eqm n g w) (hh : eqm n h z) :
    eqm n (R9 p q r e f g h) (R9 p q r u v w z) := by
  unfold R9
  exact (plus (plus (plus (plus (plus (times refl (times hg hf)) (plus (times refl (times hg hf)) (times refl (times hg hf)))) (plus (plus (times refl (times hg hf)) (times refl (times hg hf))) (plus (times refl (times hg (times he hh))) (times refl (times hg (times he hh)))))) (plus (plus (plus (times refl (times hf (times he hh))) (times refl (times hf (times he hh)))) (plus (times refl refl) (times refl refl))) (plus (plus (times refl refl) (times refl refl)) (plus (times refl refl) (times refl hh))))) (plus (plus (plus (plus (times refl hh) (times refl hh)) (plus (times refl hh) (times refl hh))) (plus (plus (times refl (times hf he)) (times refl (times hf he))) (plus (times refl (times hf he)) (times refl (times hf he))))) (plus (plus (plus (times refl (times hg he)) (times refl (times hg he))) (plus (times refl (times hg he)) (times refl (times hg he)))) (plus (plus (times refl (times hg (times hf hh))) (times refl he)) (plus (times refl he) (times refl he)))))) (plus (plus (plus (plus (times refl he) (plus (times refl he) (times refl he))) (plus (plus (times refl he) (times refl (times hf hh))) (plus (times refl (times hf hh)) (times refl (times hf hh))))) (plus (plus (plus (times refl (times hf hh)) (times refl (times hg hh))) (plus (times refl (times hg hh)) (times refl (times hg hh)))) (plus (plus (times refl (times hg hh)) (times refl (times hg (times hf he)))) (plus (times refl (times hg (times hf he))) (times refl (times hg (times hf he))))))) (plus (plus (plus (plus (times refl (times hg (times hf he))) (times refl (times (times hg hf) (times he hh)))) (plus (times refl hg) (times refl hg))) (plus (plus (times refl hg) (times refl hg)) (plus (times refl hg) (times refl hf)))) (plus (plus (plus (times refl hf) (times refl hf)) (plus (times refl hf) (times refl hf))) (plus (plus (times refl (times he hh)) (times refl (times he hh))) (plus (times refl (times he hh)) (times refl (times he hh))))))))

/- Each specialization identifies all eight polynomial values with the evaluations of
   the certified rows. No weights or Bézout identity are supplied to the proof. -/

private theorem sign0 {n p q r : Int}
    (h0 : n ∣ R0 p q r 1 1 1 1)
    (h1 : n ∣ R1 p q r 1 1 1 1)
    (h2 : n ∣ R2 p q r 1 1 1 1)
    (h3 : n ∣ R3 p q r 1 1 1 1)
    (h4 : n ∣ R4 p q r 1 1 1 1)
    (h7 : n ∣ R7 p q r 1 1 1 1)
    (h8 : n ∣ R8 p q r 1 1 1 1)
    (h9 : n ∣ R9 p q r 1 1 1 1)
    : n ∣ 1 := by
  have eq0 : R0 p q r 1 1 1 1 = EightMinors.ev p q r EightMinors.b0_0 := by
    simp only [R0, EightMinors.ev, EightMinors.b0_0]
    grind
  rw [eq0] at h0
  have eq1 : R1 p q r 1 1 1 1 = EightMinors.ev p q r EightMinors.b0_1 := by
    simp only [R1, EightMinors.ev, EightMinors.b0_1]
    grind
  rw [eq1] at h1
  have eq2 : R2 p q r 1 1 1 1 = EightMinors.ev p q r EightMinors.b0_2 := by
    simp only [R2, EightMinors.ev, EightMinors.b0_2]
    grind
  rw [eq2] at h2
  have eq3 : R3 p q r 1 1 1 1 = EightMinors.ev p q r EightMinors.b0_3 := by
    simp only [R3, EightMinors.ev, EightMinors.b0_3]
    grind
  rw [eq3] at h3
  have eq4 : R4 p q r 1 1 1 1 = EightMinors.ev p q r EightMinors.b0_4 := by
    simp only [R4, EightMinors.ev, EightMinors.b0_4]
    grind
  rw [eq4] at h4
  have eq7 : R7 p q r 1 1 1 1 = EightMinors.ev p q r EightMinors.b0_5 := by
    simp only [R7, EightMinors.ev, EightMinors.b0_5]
    grind
  rw [eq7] at h7
  have eq8 : R8 p q r 1 1 1 1 = EightMinors.ev p q r EightMinors.b0_6 := by
    simp only [R8, EightMinors.ev, EightMinors.b0_6]
    grind
  rw [eq8] at h8
  have eq9 : R9 p q r 1 1 1 1 = EightMinors.ev p q r EightMinors.b0_7 := by
    simp only [R9, EightMinors.ev, EightMinors.b0_7]
    grind
  rw [eq9] at h9
  exact EightMinors.obstruction EightMinors.checked0 h0 h1 h2 h3 h4 h7 h8 h9

private theorem sign1 {n p q r : Int}
    (h0 : n ∣ R0 p q r 1 1 1 (-1))
    (h1 : n ∣ R1 p q r 1 1 1 (-1))
    (h2 : n ∣ R2 p q r 1 1 1 (-1))
    (h3 : n ∣ R3 p q r 1 1 1 (-1))
    (h4 : n ∣ R4 p q r 1 1 1 (-1))
    (h7 : n ∣ R7 p q r 1 1 1 (-1))
    (h8 : n ∣ R8 p q r 1 1 1 (-1))
    (h9 : n ∣ R9 p q r 1 1 1 (-1))
    : n ∣ 1 := by
  have eq0 : R0 p q r 1 1 1 (-1) = EightMinors.ev p q r EightMinors.b1_0 := by
    simp only [R0, EightMinors.ev, EightMinors.b1_0]
    grind
  rw [eq0] at h0
  have eq1 : R1 p q r 1 1 1 (-1) = EightMinors.ev p q r EightMinors.b1_1 := by
    simp only [R1, EightMinors.ev, EightMinors.b1_1]
    grind
  rw [eq1] at h1
  have eq2 : R2 p q r 1 1 1 (-1) = EightMinors.ev p q r EightMinors.b1_2 := by
    simp only [R2, EightMinors.ev, EightMinors.b1_2]
    grind
  rw [eq2] at h2
  have eq3 : R3 p q r 1 1 1 (-1) = EightMinors.ev p q r EightMinors.b1_3 := by
    simp only [R3, EightMinors.ev, EightMinors.b1_3]
    grind
  rw [eq3] at h3
  have eq4 : R4 p q r 1 1 1 (-1) = EightMinors.ev p q r EightMinors.b1_4 := by
    simp only [R4, EightMinors.ev, EightMinors.b1_4]
    grind
  rw [eq4] at h4
  have eq7 : R7 p q r 1 1 1 (-1) = EightMinors.ev p q r EightMinors.b1_5 := by
    simp only [R7, EightMinors.ev, EightMinors.b1_5]
    grind
  rw [eq7] at h7
  have eq8 : R8 p q r 1 1 1 (-1) = EightMinors.ev p q r EightMinors.b1_6 := by
    simp only [R8, EightMinors.ev, EightMinors.b1_6]
    grind
  rw [eq8] at h8
  have eq9 : R9 p q r 1 1 1 (-1) = EightMinors.ev p q r EightMinors.b1_7 := by
    simp only [R9, EightMinors.ev, EightMinors.b1_7]
    grind
  rw [eq9] at h9
  exact EightMinors.obstruction EightMinors.checked1 h0 h1 h2 h3 h4 h7 h8 h9

private theorem sign2 {n p q r : Int}
    (h0 : n ∣ R0 p q r 1 1 (-1) 1)
    (h1 : n ∣ R1 p q r 1 1 (-1) 1)
    (h2 : n ∣ R2 p q r 1 1 (-1) 1)
    (h3 : n ∣ R3 p q r 1 1 (-1) 1)
    (h4 : n ∣ R4 p q r 1 1 (-1) 1)
    (h7 : n ∣ R7 p q r 1 1 (-1) 1)
    (h8 : n ∣ R8 p q r 1 1 (-1) 1)
    (h9 : n ∣ R9 p q r 1 1 (-1) 1)
    : n ∣ 1 := by
  have eq0 : R0 p q r 1 1 (-1) 1 = EightMinors.ev p q r EightMinors.b2_0 := by
    simp only [R0, EightMinors.ev, EightMinors.b2_0]
    grind
  rw [eq0] at h0
  have eq1 : R1 p q r 1 1 (-1) 1 = EightMinors.ev p q r EightMinors.b2_1 := by
    simp only [R1, EightMinors.ev, EightMinors.b2_1]
    grind
  rw [eq1] at h1
  have eq2 : R2 p q r 1 1 (-1) 1 = EightMinors.ev p q r EightMinors.b2_2 := by
    simp only [R2, EightMinors.ev, EightMinors.b2_2]
    grind
  rw [eq2] at h2
  have eq3 : R3 p q r 1 1 (-1) 1 = EightMinors.ev p q r EightMinors.b2_3 := by
    simp only [R3, EightMinors.ev, EightMinors.b2_3]
    grind
  rw [eq3] at h3
  have eq4 : R4 p q r 1 1 (-1) 1 = EightMinors.ev p q r EightMinors.b2_4 := by
    simp only [R4, EightMinors.ev, EightMinors.b2_4]
    grind
  rw [eq4] at h4
  have eq7 : R7 p q r 1 1 (-1) 1 = EightMinors.ev p q r EightMinors.b2_5 := by
    simp only [R7, EightMinors.ev, EightMinors.b2_5]
    grind
  rw [eq7] at h7
  have eq8 : R8 p q r 1 1 (-1) 1 = EightMinors.ev p q r EightMinors.b2_6 := by
    simp only [R8, EightMinors.ev, EightMinors.b2_6]
    grind
  rw [eq8] at h8
  have eq9 : R9 p q r 1 1 (-1) 1 = EightMinors.ev p q r EightMinors.b2_7 := by
    simp only [R9, EightMinors.ev, EightMinors.b2_7]
    grind
  rw [eq9] at h9
  exact EightMinors.obstruction EightMinors.checked2 h0 h1 h2 h3 h4 h7 h8 h9

private theorem sign3 {n p q r : Int}
    (h0 : n ∣ R0 p q r 1 1 (-1) (-1))
    (h1 : n ∣ R1 p q r 1 1 (-1) (-1))
    (h2 : n ∣ R2 p q r 1 1 (-1) (-1))
    (h3 : n ∣ R3 p q r 1 1 (-1) (-1))
    (h4 : n ∣ R4 p q r 1 1 (-1) (-1))
    (h7 : n ∣ R7 p q r 1 1 (-1) (-1))
    (h8 : n ∣ R8 p q r 1 1 (-1) (-1))
    (h9 : n ∣ R9 p q r 1 1 (-1) (-1))
    : n ∣ 1 := by
  have eq0 : R0 p q r 1 1 (-1) (-1) = EightMinors.ev p q r EightMinors.b3_0 := by
    simp only [R0, EightMinors.ev, EightMinors.b3_0]
    grind
  rw [eq0] at h0
  have eq1 : R1 p q r 1 1 (-1) (-1) = EightMinors.ev p q r EightMinors.b3_1 := by
    simp only [R1, EightMinors.ev, EightMinors.b3_1]
    grind
  rw [eq1] at h1
  have eq2 : R2 p q r 1 1 (-1) (-1) = EightMinors.ev p q r EightMinors.b3_2 := by
    simp only [R2, EightMinors.ev, EightMinors.b3_2]
    grind
  rw [eq2] at h2
  have eq3 : R3 p q r 1 1 (-1) (-1) = EightMinors.ev p q r EightMinors.b3_3 := by
    simp only [R3, EightMinors.ev, EightMinors.b3_3]
    grind
  rw [eq3] at h3
  have eq4 : R4 p q r 1 1 (-1) (-1) = EightMinors.ev p q r EightMinors.b3_4 := by
    simp only [R4, EightMinors.ev, EightMinors.b3_4]
    grind
  rw [eq4] at h4
  have eq7 : R7 p q r 1 1 (-1) (-1) = EightMinors.ev p q r EightMinors.b3_5 := by
    simp only [R7, EightMinors.ev, EightMinors.b3_5]
    grind
  rw [eq7] at h7
  have eq8 : R8 p q r 1 1 (-1) (-1) = EightMinors.ev p q r EightMinors.b3_6 := by
    simp only [R8, EightMinors.ev, EightMinors.b3_6]
    grind
  rw [eq8] at h8
  have eq9 : R9 p q r 1 1 (-1) (-1) = EightMinors.ev p q r EightMinors.b3_7 := by
    simp only [R9, EightMinors.ev, EightMinors.b3_7]
    grind
  rw [eq9] at h9
  exact EightMinors.obstruction EightMinors.checked3 h0 h1 h2 h3 h4 h7 h8 h9

private theorem sign4 {n p q r : Int}
    (h0 : n ∣ R0 p q r 1 (-1) 1 1)
    (h1 : n ∣ R1 p q r 1 (-1) 1 1)
    (h2 : n ∣ R2 p q r 1 (-1) 1 1)
    (h3 : n ∣ R3 p q r 1 (-1) 1 1)
    (h4 : n ∣ R4 p q r 1 (-1) 1 1)
    (h7 : n ∣ R7 p q r 1 (-1) 1 1)
    (h8 : n ∣ R8 p q r 1 (-1) 1 1)
    (h9 : n ∣ R9 p q r 1 (-1) 1 1)
    : n ∣ 1 := by
  have eq0 : R0 p q r 1 (-1) 1 1 = EightMinors.ev p q r EightMinors.b4_0 := by
    simp only [R0, EightMinors.ev, EightMinors.b4_0]
    grind
  rw [eq0] at h0
  have eq1 : R1 p q r 1 (-1) 1 1 = EightMinors.ev p q r EightMinors.b4_1 := by
    simp only [R1, EightMinors.ev, EightMinors.b4_1]
    grind
  rw [eq1] at h1
  have eq2 : R2 p q r 1 (-1) 1 1 = EightMinors.ev p q r EightMinors.b4_2 := by
    simp only [R2, EightMinors.ev, EightMinors.b4_2]
    grind
  rw [eq2] at h2
  have eq3 : R3 p q r 1 (-1) 1 1 = EightMinors.ev p q r EightMinors.b4_3 := by
    simp only [R3, EightMinors.ev, EightMinors.b4_3]
    grind
  rw [eq3] at h3
  have eq4 : R4 p q r 1 (-1) 1 1 = EightMinors.ev p q r EightMinors.b4_4 := by
    simp only [R4, EightMinors.ev, EightMinors.b4_4]
    grind
  rw [eq4] at h4
  have eq7 : R7 p q r 1 (-1) 1 1 = EightMinors.ev p q r EightMinors.b4_5 := by
    simp only [R7, EightMinors.ev, EightMinors.b4_5]
    grind
  rw [eq7] at h7
  have eq8 : R8 p q r 1 (-1) 1 1 = EightMinors.ev p q r EightMinors.b4_6 := by
    simp only [R8, EightMinors.ev, EightMinors.b4_6]
    grind
  rw [eq8] at h8
  have eq9 : R9 p q r 1 (-1) 1 1 = EightMinors.ev p q r EightMinors.b4_7 := by
    simp only [R9, EightMinors.ev, EightMinors.b4_7]
    grind
  rw [eq9] at h9
  exact EightMinors.obstruction EightMinors.checked4 h0 h1 h2 h3 h4 h7 h8 h9

private theorem sign5 {n p q r : Int}
    (h0 : n ∣ R0 p q r 1 (-1) 1 (-1))
    (h1 : n ∣ R1 p q r 1 (-1) 1 (-1))
    (h2 : n ∣ R2 p q r 1 (-1) 1 (-1))
    (h3 : n ∣ R3 p q r 1 (-1) 1 (-1))
    (h4 : n ∣ R4 p q r 1 (-1) 1 (-1))
    (h7 : n ∣ R7 p q r 1 (-1) 1 (-1))
    (h8 : n ∣ R8 p q r 1 (-1) 1 (-1))
    (h9 : n ∣ R9 p q r 1 (-1) 1 (-1))
    : n ∣ 1 := by
  have eq0 : R0 p q r 1 (-1) 1 (-1) = EightMinors.ev p q r EightMinors.b5_0 := by
    simp only [R0, EightMinors.ev, EightMinors.b5_0]
    grind
  rw [eq0] at h0
  have eq1 : R1 p q r 1 (-1) 1 (-1) = EightMinors.ev p q r EightMinors.b5_1 := by
    simp only [R1, EightMinors.ev, EightMinors.b5_1]
    grind
  rw [eq1] at h1
  have eq2 : R2 p q r 1 (-1) 1 (-1) = EightMinors.ev p q r EightMinors.b5_2 := by
    simp only [R2, EightMinors.ev, EightMinors.b5_2]
    grind
  rw [eq2] at h2
  have eq3 : R3 p q r 1 (-1) 1 (-1) = EightMinors.ev p q r EightMinors.b5_3 := by
    simp only [R3, EightMinors.ev, EightMinors.b5_3]
    grind
  rw [eq3] at h3
  have eq4 : R4 p q r 1 (-1) 1 (-1) = EightMinors.ev p q r EightMinors.b5_4 := by
    simp only [R4, EightMinors.ev, EightMinors.b5_4]
    grind
  rw [eq4] at h4
  have eq7 : R7 p q r 1 (-1) 1 (-1) = EightMinors.ev p q r EightMinors.b5_5 := by
    simp only [R7, EightMinors.ev, EightMinors.b5_5]
    grind
  rw [eq7] at h7
  have eq8 : R8 p q r 1 (-1) 1 (-1) = EightMinors.ev p q r EightMinors.b5_6 := by
    simp only [R8, EightMinors.ev, EightMinors.b5_6]
    grind
  rw [eq8] at h8
  have eq9 : R9 p q r 1 (-1) 1 (-1) = EightMinors.ev p q r EightMinors.b5_7 := by
    simp only [R9, EightMinors.ev, EightMinors.b5_7]
    grind
  rw [eq9] at h9
  exact EightMinors.obstruction EightMinors.checked5 h0 h1 h2 h3 h4 h7 h8 h9

private theorem sign6 {n p q r : Int}
    (h0 : n ∣ R0 p q r 1 (-1) (-1) 1)
    (h1 : n ∣ R1 p q r 1 (-1) (-1) 1)
    (h2 : n ∣ R2 p q r 1 (-1) (-1) 1)
    (h3 : n ∣ R3 p q r 1 (-1) (-1) 1)
    (h4 : n ∣ R4 p q r 1 (-1) (-1) 1)
    (h7 : n ∣ R7 p q r 1 (-1) (-1) 1)
    (h8 : n ∣ R8 p q r 1 (-1) (-1) 1)
    (h9 : n ∣ R9 p q r 1 (-1) (-1) 1)
    : n ∣ 1 := by
  have eq0 : R0 p q r 1 (-1) (-1) 1 = EightMinors.ev p q r EightMinors.b6_0 := by
    simp only [R0, EightMinors.ev, EightMinors.b6_0]
    grind
  rw [eq0] at h0
  have eq1 : R1 p q r 1 (-1) (-1) 1 = EightMinors.ev p q r EightMinors.b6_1 := by
    simp only [R1, EightMinors.ev, EightMinors.b6_1]
    grind
  rw [eq1] at h1
  have eq2 : R2 p q r 1 (-1) (-1) 1 = EightMinors.ev p q r EightMinors.b6_2 := by
    simp only [R2, EightMinors.ev, EightMinors.b6_2]
    grind
  rw [eq2] at h2
  have eq3 : R3 p q r 1 (-1) (-1) 1 = EightMinors.ev p q r EightMinors.b6_3 := by
    simp only [R3, EightMinors.ev, EightMinors.b6_3]
    grind
  rw [eq3] at h3
  have eq4 : R4 p q r 1 (-1) (-1) 1 = EightMinors.ev p q r EightMinors.b6_4 := by
    simp only [R4, EightMinors.ev, EightMinors.b6_4]
    grind
  rw [eq4] at h4
  have eq7 : R7 p q r 1 (-1) (-1) 1 = EightMinors.ev p q r EightMinors.b6_5 := by
    simp only [R7, EightMinors.ev, EightMinors.b6_5]
    grind
  rw [eq7] at h7
  have eq8 : R8 p q r 1 (-1) (-1) 1 = EightMinors.ev p q r EightMinors.b6_6 := by
    simp only [R8, EightMinors.ev, EightMinors.b6_6]
    grind
  rw [eq8] at h8
  have eq9 : R9 p q r 1 (-1) (-1) 1 = EightMinors.ev p q r EightMinors.b6_7 := by
    simp only [R9, EightMinors.ev, EightMinors.b6_7]
    grind
  rw [eq9] at h9
  exact EightMinors.obstruction EightMinors.checked6 h0 h1 h2 h3 h4 h7 h8 h9

private theorem sign7 {n p q r : Int}
    (h0 : n ∣ R0 p q r 1 (-1) (-1) (-1))
    (h1 : n ∣ R1 p q r 1 (-1) (-1) (-1))
    (h2 : n ∣ R2 p q r 1 (-1) (-1) (-1))
    (h3 : n ∣ R3 p q r 1 (-1) (-1) (-1))
    (h4 : n ∣ R4 p q r 1 (-1) (-1) (-1))
    (h7 : n ∣ R7 p q r 1 (-1) (-1) (-1))
    (h8 : n ∣ R8 p q r 1 (-1) (-1) (-1))
    (h9 : n ∣ R9 p q r 1 (-1) (-1) (-1))
    : n ∣ 1 := by
  have eq0 : R0 p q r 1 (-1) (-1) (-1) = EightMinors.ev p q r EightMinors.b7_0 := by
    simp only [R0, EightMinors.ev, EightMinors.b7_0]
    grind
  rw [eq0] at h0
  have eq1 : R1 p q r 1 (-1) (-1) (-1) = EightMinors.ev p q r EightMinors.b7_1 := by
    simp only [R1, EightMinors.ev, EightMinors.b7_1]
    grind
  rw [eq1] at h1
  have eq2 : R2 p q r 1 (-1) (-1) (-1) = EightMinors.ev p q r EightMinors.b7_2 := by
    simp only [R2, EightMinors.ev, EightMinors.b7_2]
    grind
  rw [eq2] at h2
  have eq3 : R3 p q r 1 (-1) (-1) (-1) = EightMinors.ev p q r EightMinors.b7_3 := by
    simp only [R3, EightMinors.ev, EightMinors.b7_3]
    grind
  rw [eq3] at h3
  have eq4 : R4 p q r 1 (-1) (-1) (-1) = EightMinors.ev p q r EightMinors.b7_4 := by
    simp only [R4, EightMinors.ev, EightMinors.b7_4]
    grind
  rw [eq4] at h4
  have eq7 : R7 p q r 1 (-1) (-1) (-1) = EightMinors.ev p q r EightMinors.b7_5 := by
    simp only [R7, EightMinors.ev, EightMinors.b7_5]
    grind
  rw [eq7] at h7
  have eq8 : R8 p q r 1 (-1) (-1) (-1) = EightMinors.ev p q r EightMinors.b7_6 := by
    simp only [R8, EightMinors.ev, EightMinors.b7_6]
    grind
  rw [eq8] at h8
  have eq9 : R9 p q r 1 (-1) (-1) (-1) = EightMinors.ev p q r EightMinors.b7_7 := by
    simp only [R9, EightMinors.ev, EightMinors.b7_7]
    grind
  rw [eq9] at h9
  exact EightMinors.obstruction EightMinors.checked7 h0 h1 h2 h3 h4 h7 h8 h9

private theorem sign8 {n p q r : Int}
    (h0 : n ∣ R0 p q r (-1) 1 1 1)
    (h1 : n ∣ R1 p q r (-1) 1 1 1)
    (h2 : n ∣ R2 p q r (-1) 1 1 1)
    (h3 : n ∣ R3 p q r (-1) 1 1 1)
    (h4 : n ∣ R4 p q r (-1) 1 1 1)
    (h7 : n ∣ R7 p q r (-1) 1 1 1)
    (h8 : n ∣ R8 p q r (-1) 1 1 1)
    (h9 : n ∣ R9 p q r (-1) 1 1 1)
    : n ∣ 1 := by
  have eq0 : R0 p q r (-1) 1 1 1 = EightMinors.ev p q r EightMinors.b8_0 := by
    simp only [R0, EightMinors.ev, EightMinors.b8_0]
    grind
  rw [eq0] at h0
  have eq1 : R1 p q r (-1) 1 1 1 = EightMinors.ev p q r EightMinors.b8_1 := by
    simp only [R1, EightMinors.ev, EightMinors.b8_1]
    grind
  rw [eq1] at h1
  have eq2 : R2 p q r (-1) 1 1 1 = EightMinors.ev p q r EightMinors.b8_2 := by
    simp only [R2, EightMinors.ev, EightMinors.b8_2]
    grind
  rw [eq2] at h2
  have eq3 : R3 p q r (-1) 1 1 1 = EightMinors.ev p q r EightMinors.b8_3 := by
    simp only [R3, EightMinors.ev, EightMinors.b8_3]
    grind
  rw [eq3] at h3
  have eq4 : R4 p q r (-1) 1 1 1 = EightMinors.ev p q r EightMinors.b8_4 := by
    simp only [R4, EightMinors.ev, EightMinors.b8_4]
    grind
  rw [eq4] at h4
  have eq7 : R7 p q r (-1) 1 1 1 = EightMinors.ev p q r EightMinors.b8_5 := by
    simp only [R7, EightMinors.ev, EightMinors.b8_5]
    grind
  rw [eq7] at h7
  have eq8 : R8 p q r (-1) 1 1 1 = EightMinors.ev p q r EightMinors.b8_6 := by
    simp only [R8, EightMinors.ev, EightMinors.b8_6]
    grind
  rw [eq8] at h8
  have eq9 : R9 p q r (-1) 1 1 1 = EightMinors.ev p q r EightMinors.b8_7 := by
    simp only [R9, EightMinors.ev, EightMinors.b8_7]
    grind
  rw [eq9] at h9
  exact EightMinors.obstruction EightMinors.checked8 h0 h1 h2 h3 h4 h7 h8 h9

private theorem sign9 {n p q r : Int}
    (h0 : n ∣ R0 p q r (-1) 1 1 (-1))
    (h1 : n ∣ R1 p q r (-1) 1 1 (-1))
    (h2 : n ∣ R2 p q r (-1) 1 1 (-1))
    (h3 : n ∣ R3 p q r (-1) 1 1 (-1))
    (h4 : n ∣ R4 p q r (-1) 1 1 (-1))
    (h7 : n ∣ R7 p q r (-1) 1 1 (-1))
    (h8 : n ∣ R8 p q r (-1) 1 1 (-1))
    (h9 : n ∣ R9 p q r (-1) 1 1 (-1))
    : n ∣ 1 := by
  have eq0 : R0 p q r (-1) 1 1 (-1) = EightMinors.ev p q r EightMinors.b9_0 := by
    simp only [R0, EightMinors.ev, EightMinors.b9_0]
    grind
  rw [eq0] at h0
  have eq1 : R1 p q r (-1) 1 1 (-1) = EightMinors.ev p q r EightMinors.b9_1 := by
    simp only [R1, EightMinors.ev, EightMinors.b9_1]
    grind
  rw [eq1] at h1
  have eq2 : R2 p q r (-1) 1 1 (-1) = EightMinors.ev p q r EightMinors.b9_2 := by
    simp only [R2, EightMinors.ev, EightMinors.b9_2]
    grind
  rw [eq2] at h2
  have eq3 : R3 p q r (-1) 1 1 (-1) = EightMinors.ev p q r EightMinors.b9_3 := by
    simp only [R3, EightMinors.ev, EightMinors.b9_3]
    grind
  rw [eq3] at h3
  have eq4 : R4 p q r (-1) 1 1 (-1) = EightMinors.ev p q r EightMinors.b9_4 := by
    simp only [R4, EightMinors.ev, EightMinors.b9_4]
    grind
  rw [eq4] at h4
  have eq7 : R7 p q r (-1) 1 1 (-1) = EightMinors.ev p q r EightMinors.b9_5 := by
    simp only [R7, EightMinors.ev, EightMinors.b9_5]
    grind
  rw [eq7] at h7
  have eq8 : R8 p q r (-1) 1 1 (-1) = EightMinors.ev p q r EightMinors.b9_6 := by
    simp only [R8, EightMinors.ev, EightMinors.b9_6]
    grind
  rw [eq8] at h8
  have eq9 : R9 p q r (-1) 1 1 (-1) = EightMinors.ev p q r EightMinors.b9_7 := by
    simp only [R9, EightMinors.ev, EightMinors.b9_7]
    grind
  rw [eq9] at h9
  exact EightMinors.obstruction EightMinors.checked9 h0 h1 h2 h3 h4 h7 h8 h9

private theorem sign10 {n p q r : Int}
    (h0 : n ∣ R0 p q r (-1) 1 (-1) 1)
    (h1 : n ∣ R1 p q r (-1) 1 (-1) 1)
    (h2 : n ∣ R2 p q r (-1) 1 (-1) 1)
    (h3 : n ∣ R3 p q r (-1) 1 (-1) 1)
    (h4 : n ∣ R4 p q r (-1) 1 (-1) 1)
    (h7 : n ∣ R7 p q r (-1) 1 (-1) 1)
    (h8 : n ∣ R8 p q r (-1) 1 (-1) 1)
    (h9 : n ∣ R9 p q r (-1) 1 (-1) 1)
    : n ∣ 1 := by
  have eq0 : R0 p q r (-1) 1 (-1) 1 = EightMinors.ev p q r EightMinors.b10_0 := by
    simp only [R0, EightMinors.ev, EightMinors.b10_0]
    grind
  rw [eq0] at h0
  have eq1 : R1 p q r (-1) 1 (-1) 1 = EightMinors.ev p q r EightMinors.b10_1 := by
    simp only [R1, EightMinors.ev, EightMinors.b10_1]
    grind
  rw [eq1] at h1
  have eq2 : R2 p q r (-1) 1 (-1) 1 = EightMinors.ev p q r EightMinors.b10_2 := by
    simp only [R2, EightMinors.ev, EightMinors.b10_2]
    grind
  rw [eq2] at h2
  have eq3 : R3 p q r (-1) 1 (-1) 1 = EightMinors.ev p q r EightMinors.b10_3 := by
    simp only [R3, EightMinors.ev, EightMinors.b10_3]
    grind
  rw [eq3] at h3
  have eq4 : R4 p q r (-1) 1 (-1) 1 = EightMinors.ev p q r EightMinors.b10_4 := by
    simp only [R4, EightMinors.ev, EightMinors.b10_4]
    grind
  rw [eq4] at h4
  have eq7 : R7 p q r (-1) 1 (-1) 1 = EightMinors.ev p q r EightMinors.b10_5 := by
    simp only [R7, EightMinors.ev, EightMinors.b10_5]
    grind
  rw [eq7] at h7
  have eq8 : R8 p q r (-1) 1 (-1) 1 = EightMinors.ev p q r EightMinors.b10_6 := by
    simp only [R8, EightMinors.ev, EightMinors.b10_6]
    grind
  rw [eq8] at h8
  have eq9 : R9 p q r (-1) 1 (-1) 1 = EightMinors.ev p q r EightMinors.b10_7 := by
    simp only [R9, EightMinors.ev, EightMinors.b10_7]
    grind
  rw [eq9] at h9
  exact EightMinors.obstruction EightMinors.checked10 h0 h1 h2 h3 h4 h7 h8 h9

private theorem sign11 {n p q r : Int}
    (h0 : n ∣ R0 p q r (-1) 1 (-1) (-1))
    (h1 : n ∣ R1 p q r (-1) 1 (-1) (-1))
    (h2 : n ∣ R2 p q r (-1) 1 (-1) (-1))
    (h3 : n ∣ R3 p q r (-1) 1 (-1) (-1))
    (h4 : n ∣ R4 p q r (-1) 1 (-1) (-1))
    (h7 : n ∣ R7 p q r (-1) 1 (-1) (-1))
    (h8 : n ∣ R8 p q r (-1) 1 (-1) (-1))
    (h9 : n ∣ R9 p q r (-1) 1 (-1) (-1))
    : n ∣ 1 := by
  have eq0 : R0 p q r (-1) 1 (-1) (-1) = EightMinors.ev p q r EightMinors.b11_0 := by
    simp only [R0, EightMinors.ev, EightMinors.b11_0]
    grind
  rw [eq0] at h0
  have eq1 : R1 p q r (-1) 1 (-1) (-1) = EightMinors.ev p q r EightMinors.b11_1 := by
    simp only [R1, EightMinors.ev, EightMinors.b11_1]
    grind
  rw [eq1] at h1
  have eq2 : R2 p q r (-1) 1 (-1) (-1) = EightMinors.ev p q r EightMinors.b11_2 := by
    simp only [R2, EightMinors.ev, EightMinors.b11_2]
    grind
  rw [eq2] at h2
  have eq3 : R3 p q r (-1) 1 (-1) (-1) = EightMinors.ev p q r EightMinors.b11_3 := by
    simp only [R3, EightMinors.ev, EightMinors.b11_3]
    grind
  rw [eq3] at h3
  have eq4 : R4 p q r (-1) 1 (-1) (-1) = EightMinors.ev p q r EightMinors.b11_4 := by
    simp only [R4, EightMinors.ev, EightMinors.b11_4]
    grind
  rw [eq4] at h4
  have eq7 : R7 p q r (-1) 1 (-1) (-1) = EightMinors.ev p q r EightMinors.b11_5 := by
    simp only [R7, EightMinors.ev, EightMinors.b11_5]
    grind
  rw [eq7] at h7
  have eq8 : R8 p q r (-1) 1 (-1) (-1) = EightMinors.ev p q r EightMinors.b11_6 := by
    simp only [R8, EightMinors.ev, EightMinors.b11_6]
    grind
  rw [eq8] at h8
  have eq9 : R9 p q r (-1) 1 (-1) (-1) = EightMinors.ev p q r EightMinors.b11_7 := by
    simp only [R9, EightMinors.ev, EightMinors.b11_7]
    grind
  rw [eq9] at h9
  exact EightMinors.obstruction EightMinors.checked11 h0 h1 h2 h3 h4 h7 h8 h9

private theorem sign12 {n p q r : Int}
    (h0 : n ∣ R0 p q r (-1) (-1) 1 1)
    (h1 : n ∣ R1 p q r (-1) (-1) 1 1)
    (h2 : n ∣ R2 p q r (-1) (-1) 1 1)
    (h3 : n ∣ R3 p q r (-1) (-1) 1 1)
    (h4 : n ∣ R4 p q r (-1) (-1) 1 1)
    (h7 : n ∣ R7 p q r (-1) (-1) 1 1)
    (h8 : n ∣ R8 p q r (-1) (-1) 1 1)
    (h9 : n ∣ R9 p q r (-1) (-1) 1 1)
    : n ∣ 1 := by
  have eq0 : R0 p q r (-1) (-1) 1 1 = EightMinors.ev p q r EightMinors.b12_0 := by
    simp only [R0, EightMinors.ev, EightMinors.b12_0]
    grind
  rw [eq0] at h0
  have eq1 : R1 p q r (-1) (-1) 1 1 = EightMinors.ev p q r EightMinors.b12_1 := by
    simp only [R1, EightMinors.ev, EightMinors.b12_1]
    grind
  rw [eq1] at h1
  have eq2 : R2 p q r (-1) (-1) 1 1 = EightMinors.ev p q r EightMinors.b12_2 := by
    simp only [R2, EightMinors.ev, EightMinors.b12_2]
    grind
  rw [eq2] at h2
  have eq3 : R3 p q r (-1) (-1) 1 1 = EightMinors.ev p q r EightMinors.b12_3 := by
    simp only [R3, EightMinors.ev, EightMinors.b12_3]
    grind
  rw [eq3] at h3
  have eq4 : R4 p q r (-1) (-1) 1 1 = EightMinors.ev p q r EightMinors.b12_4 := by
    simp only [R4, EightMinors.ev, EightMinors.b12_4]
    grind
  rw [eq4] at h4
  have eq7 : R7 p q r (-1) (-1) 1 1 = EightMinors.ev p q r EightMinors.b12_5 := by
    simp only [R7, EightMinors.ev, EightMinors.b12_5]
    grind
  rw [eq7] at h7
  have eq8 : R8 p q r (-1) (-1) 1 1 = EightMinors.ev p q r EightMinors.b12_6 := by
    simp only [R8, EightMinors.ev, EightMinors.b12_6]
    grind
  rw [eq8] at h8
  have eq9 : R9 p q r (-1) (-1) 1 1 = EightMinors.ev p q r EightMinors.b12_7 := by
    simp only [R9, EightMinors.ev, EightMinors.b12_7]
    grind
  rw [eq9] at h9
  exact EightMinors.obstruction EightMinors.checked12 h0 h1 h2 h3 h4 h7 h8 h9

private theorem sign13 {n p q r : Int}
    (h0 : n ∣ R0 p q r (-1) (-1) 1 (-1))
    (h1 : n ∣ R1 p q r (-1) (-1) 1 (-1))
    (h2 : n ∣ R2 p q r (-1) (-1) 1 (-1))
    (h3 : n ∣ R3 p q r (-1) (-1) 1 (-1))
    (h4 : n ∣ R4 p q r (-1) (-1) 1 (-1))
    (h7 : n ∣ R7 p q r (-1) (-1) 1 (-1))
    (h8 : n ∣ R8 p q r (-1) (-1) 1 (-1))
    (h9 : n ∣ R9 p q r (-1) (-1) 1 (-1))
    : n ∣ 1 := by
  have eq0 : R0 p q r (-1) (-1) 1 (-1) = EightMinors.ev p q r EightMinors.b13_0 := by
    simp only [R0, EightMinors.ev, EightMinors.b13_0]
    grind
  rw [eq0] at h0
  have eq1 : R1 p q r (-1) (-1) 1 (-1) = EightMinors.ev p q r EightMinors.b13_1 := by
    simp only [R1, EightMinors.ev, EightMinors.b13_1]
    grind
  rw [eq1] at h1
  have eq2 : R2 p q r (-1) (-1) 1 (-1) = EightMinors.ev p q r EightMinors.b13_2 := by
    simp only [R2, EightMinors.ev, EightMinors.b13_2]
    grind
  rw [eq2] at h2
  have eq3 : R3 p q r (-1) (-1) 1 (-1) = EightMinors.ev p q r EightMinors.b13_3 := by
    simp only [R3, EightMinors.ev, EightMinors.b13_3]
    grind
  rw [eq3] at h3
  have eq4 : R4 p q r (-1) (-1) 1 (-1) = EightMinors.ev p q r EightMinors.b13_4 := by
    simp only [R4, EightMinors.ev, EightMinors.b13_4]
    grind
  rw [eq4] at h4
  have eq7 : R7 p q r (-1) (-1) 1 (-1) = EightMinors.ev p q r EightMinors.b13_5 := by
    simp only [R7, EightMinors.ev, EightMinors.b13_5]
    grind
  rw [eq7] at h7
  have eq8 : R8 p q r (-1) (-1) 1 (-1) = EightMinors.ev p q r EightMinors.b13_6 := by
    simp only [R8, EightMinors.ev, EightMinors.b13_6]
    grind
  rw [eq8] at h8
  have eq9 : R9 p q r (-1) (-1) 1 (-1) = EightMinors.ev p q r EightMinors.b13_7 := by
    simp only [R9, EightMinors.ev, EightMinors.b13_7]
    grind
  rw [eq9] at h9
  exact EightMinors.obstruction EightMinors.checked13 h0 h1 h2 h3 h4 h7 h8 h9

private theorem sign14 {n p q r : Int}
    (h0 : n ∣ R0 p q r (-1) (-1) (-1) 1)
    (h1 : n ∣ R1 p q r (-1) (-1) (-1) 1)
    (h2 : n ∣ R2 p q r (-1) (-1) (-1) 1)
    (h3 : n ∣ R3 p q r (-1) (-1) (-1) 1)
    (h4 : n ∣ R4 p q r (-1) (-1) (-1) 1)
    (h7 : n ∣ R7 p q r (-1) (-1) (-1) 1)
    (h8 : n ∣ R8 p q r (-1) (-1) (-1) 1)
    (h9 : n ∣ R9 p q r (-1) (-1) (-1) 1)
    : n ∣ 1 := by
  have eq0 : R0 p q r (-1) (-1) (-1) 1 = EightMinors.ev p q r EightMinors.b14_0 := by
    simp only [R0, EightMinors.ev, EightMinors.b14_0]
    grind
  rw [eq0] at h0
  have eq1 : R1 p q r (-1) (-1) (-1) 1 = EightMinors.ev p q r EightMinors.b14_1 := by
    simp only [R1, EightMinors.ev, EightMinors.b14_1]
    grind
  rw [eq1] at h1
  have eq2 : R2 p q r (-1) (-1) (-1) 1 = EightMinors.ev p q r EightMinors.b14_2 := by
    simp only [R2, EightMinors.ev, EightMinors.b14_2]
    grind
  rw [eq2] at h2
  have eq3 : R3 p q r (-1) (-1) (-1) 1 = EightMinors.ev p q r EightMinors.b14_3 := by
    simp only [R3, EightMinors.ev, EightMinors.b14_3]
    grind
  rw [eq3] at h3
  have eq4 : R4 p q r (-1) (-1) (-1) 1 = EightMinors.ev p q r EightMinors.b14_4 := by
    simp only [R4, EightMinors.ev, EightMinors.b14_4]
    grind
  rw [eq4] at h4
  have eq7 : R7 p q r (-1) (-1) (-1) 1 = EightMinors.ev p q r EightMinors.b14_5 := by
    simp only [R7, EightMinors.ev, EightMinors.b14_5]
    grind
  rw [eq7] at h7
  have eq8 : R8 p q r (-1) (-1) (-1) 1 = EightMinors.ev p q r EightMinors.b14_6 := by
    simp only [R8, EightMinors.ev, EightMinors.b14_6]
    grind
  rw [eq8] at h8
  have eq9 : R9 p q r (-1) (-1) (-1) 1 = EightMinors.ev p q r EightMinors.b14_7 := by
    simp only [R9, EightMinors.ev, EightMinors.b14_7]
    grind
  rw [eq9] at h9
  exact EightMinors.obstruction EightMinors.checked14 h0 h1 h2 h3 h4 h7 h8 h9

private theorem sign15 {n p q r : Int}
    (h0 : n ∣ R0 p q r (-1) (-1) (-1) (-1))
    (h1 : n ∣ R1 p q r (-1) (-1) (-1) (-1))
    (h2 : n ∣ R2 p q r (-1) (-1) (-1) (-1))
    (h3 : n ∣ R3 p q r (-1) (-1) (-1) (-1))
    (h4 : n ∣ R4 p q r (-1) (-1) (-1) (-1))
    (h7 : n ∣ R7 p q r (-1) (-1) (-1) (-1))
    (h8 : n ∣ R8 p q r (-1) (-1) (-1) (-1))
    (h9 : n ∣ R9 p q r (-1) (-1) (-1) (-1))
    : n ∣ 1 := by
  have eq0 : R0 p q r (-1) (-1) (-1) (-1) = EightMinors.ev p q r EightMinors.b15_0 := by
    simp only [R0, EightMinors.ev, EightMinors.b15_0]
    grind
  rw [eq0] at h0
  have eq1 : R1 p q r (-1) (-1) (-1) (-1) = EightMinors.ev p q r EightMinors.b15_1 := by
    simp only [R1, EightMinors.ev, EightMinors.b15_1]
    grind
  rw [eq1] at h1
  have eq2 : R2 p q r (-1) (-1) (-1) (-1) = EightMinors.ev p q r EightMinors.b15_2 := by
    simp only [R2, EightMinors.ev, EightMinors.b15_2]
    grind
  rw [eq2] at h2
  have eq3 : R3 p q r (-1) (-1) (-1) (-1) = EightMinors.ev p q r EightMinors.b15_3 := by
    simp only [R3, EightMinors.ev, EightMinors.b15_3]
    grind
  rw [eq3] at h3
  have eq4 : R4 p q r (-1) (-1) (-1) (-1) = EightMinors.ev p q r EightMinors.b15_4 := by
    simp only [R4, EightMinors.ev, EightMinors.b15_4]
    grind
  rw [eq4] at h4
  have eq7 : R7 p q r (-1) (-1) (-1) (-1) = EightMinors.ev p q r EightMinors.b15_5 := by
    simp only [R7, EightMinors.ev, EightMinors.b15_5]
    grind
  rw [eq7] at h7
  have eq8 : R8 p q r (-1) (-1) (-1) (-1) = EightMinors.ev p q r EightMinors.b15_6 := by
    simp only [R8, EightMinors.ev, EightMinors.b15_6]
    grind
  rw [eq8] at h8
  have eq9 : R9 p q r (-1) (-1) (-1) (-1) = EightMinors.ev p q r EightMinors.b15_7 := by
    simp only [R9, EightMinors.ev, EightMinors.b15_7]
    grind
  rw [eq9] at h9
  exact EightMinors.obstruction EightMinors.checked15 h0 h1 h2 h3 h4 h7 h8 h9

theorem reduced_obstruction {m p q r e f g h : Int}
    (hm : 1 < m)
    (he : m ∣ e^2-1) (hf : m ∣ f^2-1) (hg : m ∣ g^2-1) (hh : m ∣ h^2-1)
    (h0 : m ∣ R0 p q r e f g h)
    (h1 : m ∣ R1 p q r e f g h)
    (h2 : m ∣ R2 p q r e f g h)
    (h3 : m ∣ R3 p q r e f g h)
    (h4 : m ∣ R4 p q r e f g h)
    (h7 : m ∣ R7 p q r e f g h)
    (h8 : m ∣ R8 p q r e f g h)
    (h9 : m ∣ R9 p q r e f g h)
    : False := by
  obtain ⟨n,u,v,w,z,hn,hd,hu,hv,hw,hz,eu,fv,gw,hz'⟩ := four hm he hf hg hh
  have d0 := divide (substitute0 eu fv gw hz') (Int.dvd_trans hd h0)
  have d1 := divide (substitute1 eu fv gw hz') (Int.dvd_trans hd h1)
  have d2 := divide (substitute2 eu fv gw hz') (Int.dvd_trans hd h2)
  have d3 := divide (substitute3 eu fv gw hz') (Int.dvd_trans hd h3)
  have d4 := divide (substitute4 eu fv gw hz') (Int.dvd_trans hd h4)
  have d7 := divide (substitute7 eu fv gw hz') (Int.dvd_trans hd h7)
  have d8 := divide (substitute8 eu fv gw hz') (Int.dvd_trans hd h8)
  have d9 := divide (substitute9 eu fv gw hz') (Int.dvd_trans hd h9)
  have dvd : n ∣ 1 := by
    rcases hu with rfl | rfl <;> rcases hv with rfl | rfl <;>
      rcases hw with rfl | rfl <;> rcases hz with rfl | rfl
    · exact sign0 d0 d1 d2 d3 d4 d7 d8 d9
    · exact sign1 d0 d1 d2 d3 d4 d7 d8 d9
    · exact sign2 d0 d1 d2 d3 d4 d7 d8 d9
    · exact sign3 d0 d1 d2 d3 d4 d7 d8 d9
    · exact sign4 d0 d1 d2 d3 d4 d7 d8 d9
    · exact sign5 d0 d1 d2 d3 d4 d7 d8 d9
    · exact sign6 d0 d1 d2 d3 d4 d7 d8 d9
    · exact sign7 d0 d1 d2 d3 d4 d7 d8 d9
    · exact sign8 d0 d1 d2 d3 d4 d7 d8 d9
    · exact sign9 d0 d1 d2 d3 d4 d7 d8 d9
    · exact sign10 d0 d1 d2 d3 d4 d7 d8 d9
    · exact sign11 d0 d1 d2 d3 d4 d7 d8 d9
    · exact sign12 d0 d1 d2 d3 d4 d7 d8 d9
    · exact sign13 d0 d1 d2 d3 d4 d7 d8 d9
    · exact sign14 d0 d1 d2 d3 d4 d7 d8 d9
    · exact sign15 d0 d1 d2 d3 d4 d7 d8 d9
  have := Int.le_of_dvd (by decide : (0 : Int) < 1) dvd
  omega

#print axioms reduced_obstruction

private theorem both {m x y z : Int} (hx : eqm m x z) (hy : eqm m y z) : eqm m x y := by
  unfold eqm at *
  have := Int.dvd_sub hx hy
  rwa [show (x-z)-(y-z) = x-y by omega] at this

private theorem lplus {m b x y a c : Int}
    (hx : eqm m (b*x) a) (hy : eqm m (b*y) c) : eqm m (b*(x+y)) (a+c) := by
  rw [Int.mul_add]
  exact plus hx hy

private theorem ltimes {m b x y : Int} (a : Int)
    (hx : eqm m (b*x) y) : eqm m (b*(a*x)) (a*y) := by
  rw [show b*(a*x) = a*(b*x) by grind]
  exact times refl hx

private theorem square_mul {m x y : Int}
    (hx : m ∣ x^2-1) (hy : m ∣ y^2-1) : m ∣ (x*y)^2-1 := by
  have hh := times (show eqm m (x^2) 1 from hx) (show eqm m (y^2) 1 from hy)
  rw [show (x*y)^2 = x^2*y^2 by grind]
  rw [Int.one_mul] at hh
  exact hh

private theorem term0 (m a b c d _e f g _h : Int)
    (ha : eqm m (a*a) 1) (_hb : eqm m (b*b) 1) (_hc : eqm m (c*c) 1) (hd : eqm m (d*d) 1) :
    eqm m (b*c*(g*f)) (((a*c*d*g)*(a*b*d*f))) := by
  apply both (z := b*c*f*g)
  · have h0 : eqm m (b*c*f*g) (b*c*f*g) := by simpa only [Int.one_mul] using (refl (m := m) (x := (b*c*f*g)))
    rw [show b*c*(g*f) = (b*c*f*g) by grind]
    exact h0
  · have h0 : eqm m (d*d*(a*a*(b*c*f*g))) (b*c*f*g) := by simpa only [Int.one_mul] using (times hd (times ha (refl (m := m) (x := (b*c*f*g)))))
    rw [show ((a*c*d*g)*(a*b*d*f)) = (d*d*(a*a*(b*c*f*g))) by grind]
    exact h0
private theorem term1 (m a b c d e _f g h : Int)
    (ha : eqm m (a*a) 1) (hb : eqm m (b*b) 1) (hc : eqm m (c*c) 1) (hd : eqm m (d*d) 1) :
    eqm m (b*c*((g*b)*(e*h))) (((a*c*d*g)*((a*b*c*e)*(b*c*d*h)))) := by
  apply both (z := c*e*g*h)
  · have h0 : eqm m (b*b*(c*e*g*h)) (c*e*g*h) := by simpa only [Int.one_mul] using (times hb (refl (m := m) (x := (c*e*g*h))))
    rw [show b*c*((g*b)*(e*h)) = (b*b*(c*e*g*h)) by grind]
    exact h0
  · have h0 : eqm m (d*d*(c*c*(b*b*(a*a*(c*e*g*h))))) (c*e*g*h) := by simpa only [Int.one_mul] using (times hd (times hc (times hb (times ha (refl (m := m) (x := (c*e*g*h)))))))
    rw [show ((a*c*d*g)*((a*b*c*e)*(b*c*d*h))) = (d*d*(c*c*(b*b*(a*a*(c*e*g*h))))) by grind]
    exact h0
private theorem term2 (m a b c d e f _g h : Int)
    (ha : eqm m (a*a) 1) (hb : eqm m (b*b) 1) (hc : eqm m (c*c) 1) (hd : eqm m (d*d) 1) :
    eqm m (b*c*((c*f)*(e*h))) (((a*b*d*f)*((a*b*c*e)*(b*c*d*h)))) := by
  apply both (z := b*e*f*h)
  · have h0 : eqm m (c*c*(b*e*f*h)) (b*e*f*h) := by simpa only [Int.one_mul] using (times hc (refl (m := m) (x := (b*e*f*h))))
    rw [show b*c*((c*f)*(e*h)) = (c*c*(b*e*f*h)) by grind]
    exact h0
  · have h0 : eqm m (d*d*(c*c*(b*b*(a*a*(b*e*f*h))))) (b*e*f*h) := by simpa only [Int.one_mul] using (times hd (times hc (times hb (times ha (refl (m := m) (x := (b*e*f*h)))))))
    rw [show ((a*b*d*f)*((a*b*c*e)*(b*c*d*h))) = (d*d*(c*c*(b*b*(a*a*(b*e*f*h))))) by grind]
    exact h0
private theorem term3 (m a b c d _e _f _g _h : Int)
    (_ha : eqm m (a*a) 1) (hb : eqm m (b*b) 1) (hc : eqm m (c*c) 1) (_hd : eqm m (d*d) 1) :
    eqm m (b*c*(c*b)) (1) := by
  apply both (z := 1)
  · have h0 : eqm m (c*c*(b*b*(1))) (1) := by simpa only [Int.one_mul] using (times hc (times hb (refl (m := m) (x := (1)))))
    rw [show b*c*(c*b) = (c*c*(b*b*(1))) by grind]
    exact h0
  · have h0 : eqm m (1) (1) := by simpa only [Int.one_mul] using (refl (m := m) (x := (1)))
    exact h0
private theorem term4 (m a b c d _e _f _g h : Int)
    (_ha : eqm m (a*a) 1) (_hb : eqm m (b*b) 1) (_hc : eqm m (c*c) 1) (_hd : eqm m (d*d) 1) :
    eqm m (b*c*(d*h)) ((b*c*d*h)) := by
  apply both (z := b*c*d*h)
  · have h0 : eqm m (b*c*d*h) (b*c*d*h) := by simpa only [Int.one_mul] using (refl (m := m) (x := (b*c*d*h)))
    rw [show b*c*(d*h) = (b*c*d*h) by grind]
    exact h0
  · have h0 : eqm m (b*c*d*h) (b*c*d*h) := by simpa only [Int.one_mul] using (refl (m := m) (x := (b*c*d*h)))
    rw [show (b*c*d*h) = (b*c*d*h) by grind]
    exact h0
private theorem term5 (m a b c d e f _g _h : Int)
    (ha : eqm m (a*a) 1) (hb : eqm m (b*b) 1) (_hc : eqm m (c*c) 1) (_hd : eqm m (d*d) 1) :
    eqm m (b*c*((d*b)*(f*e))) (((a*b*d*f)*(a*b*c*e))) := by
  apply both (z := c*d*e*f)
  · have h0 : eqm m (b*b*(c*d*e*f)) (c*d*e*f) := by simpa only [Int.one_mul] using (times hb (refl (m := m) (x := (c*d*e*f))))
    rw [show b*c*((d*b)*(f*e)) = (b*b*(c*d*e*f)) by grind]
    exact h0
  · have h0 : eqm m (b*b*(a*a*(c*d*e*f))) (c*d*e*f) := by simpa only [Int.one_mul] using (times hb (times ha (refl (m := m) (x := (c*d*e*f)))))
    rw [show ((a*b*d*f)*(a*b*c*e)) = (b*b*(a*a*(c*d*e*f))) by grind]
    exact h0
private theorem term6 (m a b c d e _f g _h : Int)
    (ha : eqm m (a*a) 1) (_hb : eqm m (b*b) 1) (hc : eqm m (c*c) 1) (_hd : eqm m (d*d) 1) :
    eqm m (b*c*((d*c)*(g*e))) (((a*c*d*g)*(a*b*c*e))) := by
  apply both (z := b*d*e*g)
  · have h0 : eqm m (c*c*(b*d*e*g)) (b*d*e*g) := by simpa only [Int.one_mul] using (times hc (refl (m := m) (x := (b*d*e*g))))
    rw [show b*c*((d*c)*(g*e)) = (c*c*(b*d*e*g)) by grind]
    exact h0
  · have h0 : eqm m (c*c*(a*a*(b*d*e*g))) (b*d*e*g) := by simpa only [Int.one_mul] using (times hc (times ha (refl (m := m) (x := (b*d*e*g)))))
    rw [show ((a*c*d*g)*(a*b*c*e)) = (c*c*(a*a*(b*d*e*g))) by grind]
    exact h0
private theorem term7 (m a b c d _e f g h : Int)
    (ha : eqm m (a*a) 1) (hb : eqm m (b*b) 1) (hc : eqm m (c*c) 1) (hd : eqm m (d*d) 1) :
    eqm m (b*c*((d*(c*g))*(b*(f*h)))) (((a*c*d*g)*((a*b*d*f)*(b*c*d*h)))) := by
  apply both (z := d*f*g*h)
  · have h0 : eqm m (c*c*(b*b*(d*f*g*h))) (d*f*g*h) := by simpa only [Int.one_mul] using (times hc (times hb (refl (m := m) (x := (d*f*g*h)))))
    rw [show b*c*((d*(c*g))*(b*(f*h))) = (c*c*(b*b*(d*f*g*h))) by grind]
    exact h0
  · have h0 : eqm m (d*d*(c*c*(b*b*(a*a*(d*f*g*h))))) (d*f*g*h) := by simpa only [Int.one_mul] using (times hd (times hc (times hb (times ha (refl (m := m) (x := (d*f*g*h)))))))
    rw [show ((a*c*d*g)*((a*b*d*f)*(b*c*d*h))) = (d*d*(c*c*(b*b*(a*a*(d*f*g*h))))) by grind]
    exact h0
private theorem term8 (m a b c d e _f _g _h : Int)
    (_ha : eqm m (a*a) 1) (_hb : eqm m (b*b) 1) (_hc : eqm m (c*c) 1) (_hd : eqm m (d*d) 1) :
    eqm m (b*c*(a*e)) ((a*b*c*e)) := by
  apply both (z := a*b*c*e)
  · have h0 : eqm m (a*b*c*e) (a*b*c*e) := by simpa only [Int.one_mul] using (refl (m := m) (x := (a*b*c*e)))
    rw [show b*c*(a*e) = (a*b*c*e) by grind]
    exact h0
  · have h0 : eqm m (a*b*c*e) (a*b*c*e) := by simpa only [Int.one_mul] using (refl (m := m) (x := (a*b*c*e)))
    rw [show (a*b*c*e) = (a*b*c*e) by grind]
    exact h0
private theorem term9 (m a b c d _e f _g h : Int)
    (_ha : eqm m (a*a) 1) (hb : eqm m (b*b) 1) (_hc : eqm m (c*c) 1) (hd : eqm m (d*d) 1) :
    eqm m (b*c*((a*b)*(f*h))) (((a*b*d*f)*(b*c*d*h))) := by
  apply both (z := a*c*f*h)
  · have h0 : eqm m (b*b*(a*c*f*h)) (a*c*f*h) := by simpa only [Int.one_mul] using (times hb (refl (m := m) (x := (a*c*f*h))))
    rw [show b*c*((a*b)*(f*h)) = (b*b*(a*c*f*h)) by grind]
    exact h0
  · have h0 : eqm m (d*d*(b*b*(a*c*f*h))) (a*c*f*h) := by simpa only [Int.one_mul] using (times hd (times hb (refl (m := m) (x := (a*c*f*h)))))
    rw [show ((a*b*d*f)*(b*c*d*h)) = (d*d*(b*b*(a*c*f*h))) by grind]
    exact h0
private theorem term10 (m a b c d _e _f g h : Int)
    (_ha : eqm m (a*a) 1) (_hb : eqm m (b*b) 1) (hc : eqm m (c*c) 1) (hd : eqm m (d*d) 1) :
    eqm m (b*c*((a*c)*(g*h))) (((a*c*d*g)*(b*c*d*h))) := by
  apply both (z := a*b*g*h)
  · have h0 : eqm m (c*c*(a*b*g*h)) (a*b*g*h) := by simpa only [Int.one_mul] using (times hc (refl (m := m) (x := (a*b*g*h))))
    rw [show b*c*((a*c)*(g*h)) = (c*c*(a*b*g*h)) by grind]
    exact h0
  · have h0 : eqm m (d*d*(c*c*(a*b*g*h))) (a*b*g*h) := by simpa only [Int.one_mul] using (times hd (times hc (refl (m := m) (x := (a*b*g*h)))))
    rw [show ((a*c*d*g)*(b*c*d*h)) = (d*d*(c*c*(a*b*g*h))) by grind]
    exact h0
private theorem term11 (m a b c d e f g _h : Int)
    (ha : eqm m (a*a) 1) (hb : eqm m (b*b) 1) (hc : eqm m (c*c) 1) (hd : eqm m (d*d) 1) :
    eqm m (b*c*((a*(c*g))*(b*(f*e)))) (((a*c*d*g)*((a*b*d*f)*(a*b*c*e)))) := by
  apply both (z := a*e*f*g)
  · have h0 : eqm m (c*c*(b*b*(a*e*f*g))) (a*e*f*g) := by simpa only [Int.one_mul] using (times hc (times hb (refl (m := m) (x := (a*e*f*g)))))
    rw [show b*c*((a*(c*g))*(b*(f*e))) = (c*c*(b*b*(a*e*f*g))) by grind]
    exact h0
  · have h0 : eqm m (d*d*(c*c*(b*b*(a*a*(a*e*f*g))))) (a*e*f*g) := by simpa only [Int.one_mul] using (times hd (times hc (times hb (times ha (refl (m := m) (x := (a*e*f*g)))))))
    rw [show ((a*c*d*g)*((a*b*d*f)*(a*b*c*e))) = (d*d*(c*c*(b*b*(a*a*(a*e*f*g))))) by grind]
    exact h0
private theorem term12 (m a b c d e f g h : Int)
    (ha : eqm m (a*a) 1) (hb : eqm m (b*b) 1) (hc : eqm m (c*c) 1) (hd : eqm m (d*d) 1) :
    eqm m (b*c*((a*(d*g))*(f*(e*h)))) ((((a*c*d*g)*(a*b*d*f))*((a*b*c*e)*(b*c*d*h)))) := by
  apply both (z := a*b*c*d*e*f*g*h)
  · have h0 : eqm m (a*b*c*d*e*f*g*h) (a*b*c*d*e*f*g*h) := by simpa only [Int.one_mul] using (refl (m := m) (x := (a*b*c*d*e*f*g*h)))
    rw [show b*c*((a*(d*g))*(f*(e*h))) = (a*b*c*d*e*f*g*h) by grind]
    exact h0
  · have h0 : eqm m (d*d*(c*c*(b*b*(a*a*(a*b*c*d*e*f*g*h))))) (a*b*c*d*e*f*g*h) := by simpa only [Int.one_mul] using (times hd (times hc (times hb (times ha (refl (m := m) (x := (a*b*c*d*e*f*g*h)))))))
    rw [show (((a*c*d*g)*(a*b*d*f))*((a*b*c*e)*(b*c*d*h))) = (d*d*(c*c*(b*b*(a*a*(a*b*c*d*e*f*g*h))))) by grind]
    exact h0
private theorem term13 (m a b c d _e _f g _h : Int)
    (_ha : eqm m (a*a) 1) (hb : eqm m (b*b) 1) (_hc : eqm m (c*c) 1) (_hd : eqm m (d*d) 1) :
    eqm m (b*c*((a*d)*(g*b))) ((a*c*d*g)) := by
  apply both (z := a*c*d*g)
  · have h0 : eqm m (b*b*(a*c*d*g)) (a*c*d*g) := by simpa only [Int.one_mul] using (times hb (refl (m := m) (x := (a*c*d*g))))
    rw [show b*c*((a*d)*(g*b)) = (b*b*(a*c*d*g)) by grind]
    exact h0
  · have h0 : eqm m (a*c*d*g) (a*c*d*g) := by simpa only [Int.one_mul] using (refl (m := m) (x := (a*c*d*g)))
    rw [show (a*c*d*g) = (a*c*d*g) by grind]
    exact h0
private theorem term14 (m a b c d _e f _g _h : Int)
    (_ha : eqm m (a*a) 1) (_hb : eqm m (b*b) 1) (hc : eqm m (c*c) 1) (_hd : eqm m (d*d) 1) :
    eqm m (b*c*((a*d)*(c*f))) ((a*b*d*f)) := by
  apply both (z := a*b*d*f)
  · have h0 : eqm m (c*c*(a*b*d*f)) (a*b*d*f) := by simpa only [Int.one_mul] using (times hc (refl (m := m) (x := (a*b*d*f))))
    rw [show b*c*((a*d)*(c*f)) = (c*c*(a*b*d*f)) by grind]
    exact h0
  · have h0 : eqm m (a*b*d*f) (a*b*d*f) := by simpa only [Int.one_mul] using (refl (m := m) (x := (a*b*d*f)))
    rw [show (a*b*d*f) = (a*b*d*f) by grind]
    exact h0
private theorem term15 (m a b c d e _f _g h : Int)
    (_ha : eqm m (a*a) 1) (hb : eqm m (b*b) 1) (hc : eqm m (c*c) 1) (_hd : eqm m (d*d) 1) :
    eqm m (b*c*((a*(d*c))*(b*(e*h)))) (((a*b*c*e)*(b*c*d*h))) := by
  apply both (z := a*d*e*h)
  · have h0 : eqm m (c*c*(b*b*(a*d*e*h))) (a*d*e*h) := by simpa only [Int.one_mul] using (times hc (times hb (refl (m := m) (x := (a*d*e*h)))))
    rw [show b*c*((a*(d*c))*(b*(e*h))) = (c*c*(b*b*(a*d*e*h))) by grind]
    exact h0
  · have h0 : eqm m (c*c*(b*b*(a*d*e*h))) (a*d*e*h) := by simpa only [Int.one_mul] using (times hc (times hb (refl (m := m) (x := (a*d*e*h)))))
    rw [show ((a*b*c*e)*(b*c*d*h)) = (c*c*(b*b*(a*d*e*h))) by grind]
    exact h0
def P0 (p q r a b c d e f g h : Int) : Int :=
  ((((((((57)*(p*q))*(g*f)) +
    ((((1746)*p)*(g*f)) +
    (((-281)*q)*(g*f)))) +
    (((((74)*r)*(g*f)) +
    ((-19192)*(g*f))) +
    ((((201)*p)*((g*b)*(e*h))) +
    ((1920)*((g*b)*(e*h)))))) +
    ((((((-315)*q)*((c*f)*(e*h))) +
    ((-5733)*((c*f)*(e*h)))) +
    ((((-682)*(p*q))*(c*b)) +
    (((-6413)*p)*(c*b)))) +
    (((((3219)*q)*(c*b)) +
    (((67)*r)*(c*b))) +
    (((35818)*(c*b)) +
    (((-19)*(p*q))*(d*h)))))) +
    (((((((-1170)*p)*(d*h)) +
    (((583)*q)*(d*h))) +
    ((((-74)*r)*(d*h)) +
    ((19719)*(d*h)))) +
    (((((-67)*(p*q))*((d*b)*(f*e))) +
    (((-430)*p)*((d*b)*(f*e)))) +
    ((((-3092)*q)*((d*b)*(f*e))) +
    ((-6860)*((d*b)*(f*e)))))) +
    ((((((105)*(p*q))*((d*c)*(g*e))) +
    (((2185)*p)*((d*c)*(g*e)))) +
    ((((-86)*q)*((d*c)*(g*e))) +
    ((-1227)*((d*c)*(g*e))))) +
    ((((-8798)*((d*(c*g))*(b*(f*h)))) +
    (((-123)*(p*q))*(a*e))) +
    ((((48)*(p*r))*(a*e)) +
    (((-1952)*p)*(a*e))))))) +
    (((((((-12)*(q*r))*(a*e)) +
    ((((5961)*q)*(a*e)) +
    (((-21)*r)*(a*e)))) +
    ((((-24741)*(a*e)) +
    (((-64)*p)*((a*b)*(f*h)))) +
    ((((-2032)*q)*((a*b)*(f*h))) +
    (((32)*r)*((a*b)*(f*h)))))) +
    (((((-2326)*((a*b)*(f*h))) +
    (((-510)*p)*((a*c)*(g*h)))) +
    ((((16)*q)*((a*c)*(g*h))) +
    (((-8)*r)*((a*c)*(g*h))))) +
    ((((4678)*((a*c)*(g*h))) +
    (((253)*p)*((a*(c*g))*(b*(f*e))))) +
    ((((1783)*q)*((a*(c*g))*(b*(f*e)))) +
    (((-96)*r)*((a*(c*g))*(b*(f*e)))))))) +
    ((((((33493)*((a*(c*g))*(b*(f*e)))) +
    ((3708)*((a*(d*g))*(f*(e*h))))) +
    ((((1268)*(p*q))*((a*d)*(g*b))) +
    (((-32)*(p*r))*((a*d)*(g*b))))) +
    (((((5257)*p)*((a*d)*(g*b))) +
    (((747)*q)*((a*d)*(g*b)))) +
    (((-8286)*((a*d)*(g*b))) +
    (((-208)*(p*q))*((a*d)*(c*f)))))) +
    ((((((69)*p)*((a*d)*(c*f))) +
    (((8)*(q*r))*((a*d)*(c*f)))) +
    ((((-5194)*q)*((a*d)*(c*f))) +
    ((2884)*((a*d)*(c*f))))) +
    (((((629)*p)*((a*(d*c))*(b*(e*h)))) +
    (((-1765)*q)*((a*(d*c))*(b*(e*h))))) +
    ((((96)*r)*((a*(d*c))*(b*(e*h)))) +
    ((-24790)*((a*(d*c))*(b*(e*h))))))))))
def P1 (p q r a b c d e f g h : Int) : Int :=
  ((((((((837)*(p*q))*(g*f)) +
    ((((2107)*p)*(g*f)) +
    (((290)*q)*(g*f)))) +
    (((((91)*r)*(g*f)) +
    ((-9899)*(g*f))) +
    ((((81)*p)*((g*b)*(e*h))) +
    ((-1851)*((g*b)*(e*h)))))) +
    ((((((-1755)*q)*((c*f)*(e*h))) +
    ((-10047)*((c*f)*(e*h)))) +
    ((((-1146)*(p*q))*(c*b)) +
    (((-5790)*p)*(c*b)))) +
    (((((766)*q)*(c*b)) +
    (((-256)*r)*(c*b))) +
    (((51098)*(c*b)) +
    (((-279)*(p*q))*(d*h)))))) +
    (((((((-2332)*p)*(d*h)) +
    (((-491)*q)*(d*h))) +
    ((((-91)*r)*(d*h)) +
    ((18438)*(d*h)))) +
    (((((-27)*(p*q))*((d*b)*(f*e))) +
    (((-418)*p)*((d*b)*(f*e)))) +
    ((((636)*q)*((d*b)*(f*e))) +
    ((-10448)*((d*b)*(f*e)))))) +
    ((((((585)*(p*q))*((d*c)*(g*e))) +
    (((5428)*p)*((d*c)*(g*e)))) +
    ((((806)*q)*((d*c)*(g*e))) +
    ((-5036)*((d*c)*(g*e))))) +
    ((((-5770)*((d*(c*g))*(b*(f*h)))) +
    (((-209)*(p*q))*(a*e))) +
    ((((36)*(p*r))*(a*e)) +
    (((-1665)*p)*(a*e))))))) +
    (((((((3)*(q*r))*(a*e)) +
    ((((4104)*q)*(a*e)) +
    (((223)*r)*(a*e)))) +
    ((((-26496)*(a*e)) +
    (((-48)*p)*((a*b)*(f*h)))) +
    ((((-2026)*q)*((a*b)*(f*h))) +
    (((24)*r)*((a*b)*(f*h)))))) +
    (((((-238)*((a*b)*(f*h))) +
    (((-1041)*p)*((a*c)*(g*h)))) +
    ((((-4)*q)*((a*c)*(g*h))) +
    (((2)*r)*((a*c)*(g*h))))) +
    ((((640)*((a*c)*(g*h))) +
    (((-192)*p)*((a*(c*g))*(b*(f*e))))) +
    ((((1206)*q)*((a*(c*g))*(b*(f*e)))) +
    (((-104)*r)*((a*(c*g))*(b*(f*e)))))))) +
    ((((((24813)*((a*(c*g))*(b*(f*e)))) +
    ((-4504)*((a*(d*g))*(f*(e*h))))) +
    ((((1018)*(p*q))*((a*d)*(g*b))) +
    (((-24)*(p*r))*((a*d)*(g*b))))) +
    (((((2031)*p)*((a*d)*(g*b))) +
    (((888)*q)*((a*d)*(g*b)))) +
    (((-3852)*((a*d)*(g*b))) +
    (((-205)*(p*q))*((a*d)*(c*f)))))) +
    ((((((602)*p)*((a*d)*(c*f))) +
    (((-2)*(q*r))*((a*d)*(c*f)))) +
    ((((-2674)*q)*((a*d)*(c*f))) +
    ((4448)*((a*d)*(c*f))))) +
    (((((1136)*p)*((a*(d*c))*(b*(e*h)))) +
    (((-1090)*q)*((a*(d*c))*(b*(e*h))))) +
    ((((104)*r)*((a*(d*c))*(b*(e*h)))) +
    ((-22277)*((a*(d*c))*(b*(e*h))))))))))
def P2 (p q r a b c d e f g h : Int) : Int :=
  ((((((((192)*(p*q))*(g*f)) +
    ((((-202)*p)*(g*f)) +
    (((152)*q)*(g*f)))) +
    (((((-6)*r)*(g*f)) +
    ((-25766)*(g*f))) +
    ((((453)*p)*((g*b)*(e*h))) +
    ((-2306)*((g*b)*(e*h)))))) +
    ((((((-837)*q)*((c*f)*(e*h))) +
    ((-3198)*((c*f)*(e*h)))) +
    ((((-908)*(p*q))*(c*b)) +
    (((-6842)*p)*(c*b)))) +
    (((((-7385)*q)*(c*b)) +
    (((-118)*r)*(c*b))) +
    (((43700)*(c*b)) +
    (((-64)*(p*q))*(d*h)))))) +
    ((((((-437)*p)*(d*h)) +
    ((((-344)*q)*(d*h)) +
    (((6)*r)*(d*h)))) +
    ((((28521)*(d*h)) +
    (((-151)*(p*q))*((d*b)*(f*e)))) +
    ((((-278)*p)*((d*b)*(f*e))) +
    (((2596)*q)*((d*b)*(f*e)))))) +
    (((((1462)*((d*b)*(f*e))) +
    (((279)*(p*q))*((d*c)*(g*e)))) +
    ((((2793)*p)*((d*c)*(g*e))) +
    (((582)*q)*((d*c)*(g*e))))) +
    ((((379)*((d*c)*(g*e))) +
    ((-4160)*((d*(c*g))*(b*(f*h))))) +
    ((((-15)*(p*r))*(a*e)) +
    (((780)*p)*(a*e))))))) +
    (((((((12)*(q*r))*(a*e)) +
    ((((-75)*q)*(a*e)) +
    (((148)*r)*(a*e)))) +
    ((((-25864)*(a*e)) +
    (((20)*p)*((a*b)*(f*h)))) +
    ((((-267)*q)*((a*b)*(f*h))) +
    (((-10)*r)*((a*b)*(f*h)))))) +
    (((((-5028)*((a*b)*(f*h))) +
    (((-210)*p)*((a*c)*(g*h)))) +
    ((((-16)*q)*((a*c)*(g*h))) +
    (((8)*r)*((a*c)*(g*h))))) +
    ((((-7134)*((a*c)*(g*h))) +
    (((442)*p)*((a*(c*g))*(b*(f*e))))) +
    ((((520)*q)*((a*(c*g))*(b*(f*e)))) +
    (((8)*r)*((a*(c*g))*(b*(f*e)))))))) +
    ((((((31071)*((a*(c*g))*(b*(f*e)))) +
    ((4842)*((a*(d*g))*(f*(e*h))))) +
    ((((223)*(p*q))*((a*d)*(g*b))) +
    (((10)*(p*r))*((a*d)*(g*b))))) +
    (((((4060)*p)*((a*d)*(g*b))) +
    (((-26)*q)*((a*d)*(g*b)))) +
    (((-535)*((a*d)*(g*b))) +
    (((209)*(p*q))*((a*d)*(c*f)))))) +
    ((((((40)*p)*((a*d)*(c*f))) +
    (((-8)*(q*r))*((a*d)*(c*f)))) +
    ((((6679)*q)*((a*d)*(c*f))) +
    ((-7364)*((a*d)*(c*f))))) +
    (((((-412)*p)*((a*(d*c))*(b*(e*h)))) +
    (((-452)*q)*((a*(d*c))*(b*(e*h))))) +
    ((((-8)*r)*((a*(d*c))*(b*(e*h)))) +
    ((-32114)*((a*(d*c))*(b*(e*h))))))))))
def P3 (p q r a b c d e f g h : Int) : Int :=
  ((((((((465)*(p*q))*(g*f)) +
    ((((811)*p)*(g*f)) +
    (((1171)*q)*(g*f)))) +
    (((((28)*r)*(g*f)) +
    ((-12060)*(g*f))) +
    ((((-846)*p)*((g*b)*(e*h))) +
    ((-3655)*((g*b)*(e*h)))))) +
    ((((((-84)*q)*((c*f)*(e*h))) +
    ((-2537)*((c*f)*(e*h)))) +
    ((((-643)*(p*q))*(c*b)) +
    (((-1953)*p)*(c*b)))) +
    (((((-5409)*q)*(c*b)) +
    (((235)*r)*(c*b))) +
    (((34249)*(c*b)) +
    (((-155)*(p*q))*(d*h)))))) +
    (((((((-832)*p)*(d*h)) +
    (((-1296)*q)*(d*h))) +
    ((((-28)*r)*(d*h)) +
    ((12755)*(d*h)))) +
    (((((282)*(p*q))*((d*b)*(f*e))) +
    (((452)*p)*((d*b)*(f*e)))) +
    ((((2810)*q)*((d*b)*(f*e))) +
    ((29)*((d*b)*(f*e)))))) +
    ((((((28)*(p*q))*((d*c)*(g*e))) +
    (((1875)*p)*((d*c)*(g*e)))) +
    ((((-56)*q)*((d*c)*(g*e))) +
    ((-1185)*((d*c)*(g*e))))) +
    ((((-2622)*((d*(c*g))*(b*(f*h)))) +
    (((-184)*(p*q))*(a*e))) +
    ((((24)*(p*r))*(a*e)) +
    (((2439)*p)*(a*e))))))) +
    (((((((-21)*(q*r))*(a*e)) +
    ((((-139)*q)*(a*e)) +
    (((-135)*r)*(a*e)))) +
    ((((-27154)*(a*e)) +
    (((-32)*p)*((a*b)*(f*h)))) +
    ((((-624)*q)*((a*b)*(f*h))) +
    (((16)*r)*((a*b)*(f*h)))))) +
    (((((104)*((a*b)*(f*h))) +
    (((-1135)*p)*((a*c)*(g*h)))) +
    ((((28)*q)*((a*c)*(g*h))) +
    (((-14)*r)*((a*c)*(g*h))))) +
    ((((-3601)*((a*c)*(g*h))) +
    (((-89)*p)*((a*(c*g))*(b*(f*e))))) +
    ((((-817)*q)*((a*(c*g))*(b*(f*e)))) +
    (((-8)*r)*((a*(c*g))*(b*(f*e)))))))) +
    ((((((17249)*((a*(c*g))*(b*(f*e)))) +
    ((-4250)*((a*(d*g))*(f*(e*h))))) +
    ((((7)*(p*q))*((a*d)*(g*b))) +
    (((-16)*(p*r))*((a*d)*(g*b))))) +
    (((((-999)*p)*((a*d)*(g*b))) +
    (((745)*q)*((a*d)*(g*b)))) +
    (((2431)*((a*d)*(g*b))) +
    (((421)*(p*q))*((a*d)*(c*f)))))) +
    ((((((713)*p)*((a*d)*(c*f))) +
    (((14)*(q*r))*((a*d)*(c*f)))) +
    ((((3308)*q)*((a*d)*(c*f))) +
    ((3016)*((a*d)*(c*f))))) +
    (((((-77)*p)*((a*(d*c))*(b*(e*h)))) +
    (((693)*q)*((a*(d*c))*(b*(e*h))))) +
    ((((8)*r)*((a*(d*c))*(b*(e*h)))) +
    ((-16449)*((a*(d*c))*(b*(e*h))))))))))
def P4 (p q r a b c d e f g h : Int) : Int :=
  ((((((((-219)*(p*q))*(g*f)) +
    ((((642)*p)*(g*f)) +
    (((132)*q)*(g*f)))) +
    (((((-8)*r)*(g*f)) +
    ((-11960)*(g*f))) +
    ((((585)*p)*((g*b)*(e*h))) +
    ((-176)*((g*b)*(e*h)))))) +
    ((((((-147)*q)*((c*f)*(e*h))) +
    ((6)*((c*f)*(e*h)))) +
    ((((420)*(p*q))*(c*b)) +
    (((-4682)*p)*(c*b)))) +
    (((((-4910)*q)*(c*b)) +
    (((169)*r)*(c*b))) +
    (((22717)*(c*b)) +
    (((73)*(p*q))*(d*h)))))) +
    (((((((-396)*p)*(d*h)) +
    (((22)*q)*(d*h))) +
    ((((8)*r)*(d*h)) +
    ((10000)*(d*h)))) +
    (((((-195)*(p*q))*((d*b)*(f*e))) +
    (((-358)*p)*((d*b)*(f*e)))) +
    ((((783)*q)*((d*b)*(f*e))) +
    ((1596)*((d*b)*(f*e)))))) +
    ((((((49)*(p*q))*((d*c)*(g*e))) +
    (((736)*p)*((d*c)*(g*e)))) +
    ((((130)*q)*((d*c)*(g*e))) +
    ((997)*((d*c)*(g*e))))) +
    ((((1334)*((d*(c*g))*(b*(f*h)))) +
    (((144)*(p*q))*(a*e))) +
    ((((6)*(p*r))*(a*e)) +
    (((-754)*p)*(a*e))))))) +
    (((((((-12)*(q*r))*(a*e)) +
    ((((-677)*q)*(a*e)) +
    (((-142)*r)*(a*e)))) +
    ((((-19339)*(a*e)) +
    (((-8)*p)*((a*b)*(f*h)))) +
    ((((784)*q)*((a*b)*(f*h))) +
    (((4)*r)*((a*b)*(f*h)))))) +
    (((((-4061)*((a*b)*(f*h))) +
    (((1001)*p)*((a*c)*(g*h)))) +
    ((((16)*q)*((a*c)*(g*h))) +
    (((-8)*r)*((a*c)*(g*h))))) +
    ((((-3428)*((a*c)*(g*h))) +
    (((-308)*p)*((a*(c*g))*(b*(f*e))))) +
    ((((210)*q)*((a*(c*g))*(b*(f*e)))) +
    (((16)*r)*((a*(c*g))*(b*(f*e)))))))) +
    ((((((14878)*((a*(c*g))*(b*(f*e)))) +
    ((3492)*((a*(d*g))*(f*(e*h))))) +
    ((((-144)*(p*q))*((a*d)*(g*b))) +
    (((-4)*(p*r))*((a*d)*(g*b))))) +
    (((((3889)*p)*((a*d)*(g*b))) +
    (((-550)*q)*((a*d)*(g*b)))) +
    (((1049)*((a*d)*(g*b))) +
    (((-313)*(p*q))*((a*d)*(c*f)))))) +
    ((((((-574)*p)*((a*d)*(c*f))) +
    (((8)*(q*r))*((a*d)*(c*f)))) +
    ((((4581)*q)*((a*d)*(c*f))) +
    ((-997)*((a*d)*(c*f))))) +
    (((((56)*p)*((a*(d*c))*(b*(e*h)))) +
    (((-294)*q)*((a*(d*c))*(b*(e*h))))) +
    ((((-16)*r)*((a*(d*c))*(b*(e*h)))) +
    ((-14777)*((a*(d*c))*(b*(e*h))))))))))
def P7 (p q r a b c d e f g h : Int) : Int :=
  ((((((((-216)*(p*q))*(g*f)) +
    ((((-404)*p)*(g*f)) +
    (((-329)*q)*(g*f)))) +
    (((((100)*r)*(g*f)) +
    ((14731)*(g*f))) +
    ((((429)*p)*((g*b)*(e*h))) +
    ((767)*((g*b)*(e*h)))))) +
    (((((3)*q)*((c*f)*(e*h))) +
    (((-5342)*((c*f)*(e*h))) +
    (((-271)*(p*q))*(c*b)))) +
    (((((-1720)*p)*(c*b)) +
    (((5177)*q)*(c*b))) +
    ((((-240)*r)*(c*b)) +
    ((-22594)*(c*b)))))) +
    ((((((72)*(p*q))*(d*h)) +
    ((((338)*p)*(d*h)) +
    (((873)*q)*(d*h)))) +
    (((((-100)*r)*(d*h)) +
    ((-3244)*(d*h))) +
    ((((-143)*(p*q))*((d*b)*(f*e))) +
    (((-686)*p)*((d*b)*(f*e)))))) +
    ((((((-1647)*q)*((d*b)*(f*e))) +
    ((-6632)*((d*b)*(f*e)))) +
    ((((-1)*(p*q))*((d*c)*(g*e))) +
    (((2815)*p)*((d*c)*(g*e))))) +
    (((((-402)*q)*((d*c)*(g*e))) +
    ((-7838)*((d*c)*(g*e)))) +
    (((954)*((d*(c*g))*(b*(f*h)))) +
    (((87)*(p*q))*(a*e))))))) +
    (((((((45)*(p*r))*(a*e)) +
    ((((-854)*p)*(a*e)) +
    (((2624)*q)*(a*e)))) +
    (((((137)*r)*(a*e)) +
    ((34905)*(a*e))) +
    ((((-60)*p)*((a*b)*(f*h))) +
    (((-671)*q)*((a*b)*(f*h)))))) +
    (((((30)*r)*((a*b)*(f*h))) +
    (((-308)*((a*b)*(f*h))) +
    (((1117)*p)*((a*c)*(g*h))))) +
    ((((4638)*((a*c)*(g*h))) +
    (((202)*p)*((a*(c*g))*(b*(f*e))))) +
    ((((874)*q)*((a*(c*g))*(b*(f*e)))) +
    (((-120)*r)*((a*(c*g))*(b*(f*e)))))))) +
    (((((-10286)*((a*(c*g))*(b*(f*e)))) +
    (((2112)*((a*(d*g))*(f*(e*h)))) +
    (((460)*(p*q))*((a*d)*(g*b))))) +
    (((((-30)*(p*r))*((a*d)*(g*b))) +
    (((-639)*p)*((a*d)*(g*b)))) +
    ((((96)*q)*((a*d)*(g*b))) +
    ((-4224)*((a*d)*(g*b)))))) +
    ((((((-590)*(p*q))*((a*d)*(c*f))) +
    (((-1002)*p)*((a*d)*(c*f)))) +
    ((((-4998)*q)*((a*d)*(c*f))) +
    ((-12222)*((a*d)*(c*f))))) +
    (((((328)*p)*((a*(d*c))*(b*(e*h)))) +
    (((-764)*q)*((a*(d*c))*(b*(e*h))))) +
    ((((120)*r)*((a*(d*c))*(b*(e*h)))) +
    ((13616)*((a*(d*c))*(b*(e*h))))))))))
def P8 (p q r a b c d e f g h : Int) : Int :=
  ((((((((-21)*(p*q))*(g*f)) +
    ((((2548)*p)*(g*f)) +
    (((-863)*q)*(g*f)))) +
    (((((52)*r)*(g*f)) +
    ((-4769)*(g*f))) +
    ((((978)*p)*((g*b)*(e*h))) +
    ((4220)*((g*b)*(e*h)))))) +
    ((((((-936)*q)*((c*f)*(e*h))) +
    ((-5395)*((c*f)*(e*h)))) +
    ((((356)*(p*q))*(c*b)) +
    (((-4628)*p)*(c*b)))) +
    (((((6548)*q)*(c*b)) +
    (((-40)*r)*(c*b))) +
    (((19155)*(c*b)) +
    (((7)*(p*q))*(d*h)))))) +
    (((((((-1767)*p)*(d*h)) +
    (((1107)*q)*(d*h))) +
    ((((-52)*r)*(d*h)) +
    ((3628)*(d*h)))) +
    (((((-326)*(p*q))*((d*b)*(f*e))) +
    (((-860)*p)*((d*b)*(f*e)))) +
    ((((-4452)*q)*((d*b)*(f*e))) +
    ((-8143)*((d*b)*(f*e)))))) +
    ((((((312)*(p*q))*((d*c)*(g*e))) +
    (((1773)*p)*((d*c)*(g*e)))) +
    ((((416)*q)*((d*c)*(g*e))) +
    ((708)*((d*c)*(g*e))))) +
    ((((-3778)*((d*(c*g))*(b*(f*h)))) +
    (((47)*(p*q))*(a*e))) +
    ((((42)*(p*r))*(a*e)) +
    (((-4984)*p)*(a*e))))))) +
    (((((((-6)*(q*r))*(a*e)) +
    ((((5188)*q)*(a*e)) +
    (((-56)*r)*(a*e)))) +
    ((((-15573)*(a*e)) +
    (((-56)*p)*((a*b)*(f*h)))) +
    ((((-1001)*q)*((a*b)*(f*h))) +
    (((28)*r)*((a*b)*(f*h)))))) +
    (((((-47)*((a*b)*(f*h))) +
    (((652)*p)*((a*c)*(g*h)))) +
    ((((8)*q)*((a*c)*(g*h))) +
    (((-4)*r)*((a*c)*(g*h))))) +
    ((((7001)*((a*c)*(g*h))) +
    (((-417)*p)*((a*(c*g))*(b*(f*e))))) +
    ((((2147)*q)*((a*(c*g))*(b*(f*e)))) +
    (((-96)*r)*((a*(c*g))*(b*(f*e)))))))) +
    ((((((14426)*((a*(c*g))*(b*(f*e)))) +
    ((1594)*((a*(d*g))*(f*(e*h))))) +
    ((((1021)*(p*q))*((a*d)*(g*b))) +
    (((-28)*(p*r))*((a*d)*(g*b))))) +
    (((((4871)*p)*((a*d)*(g*b))) +
    (((-79)*q)*((a*d)*(g*b)))) +
    (((-7329)*((a*d)*(g*b))) +
    (((-885)*(p*q))*((a*d)*(c*f)))))) +
    ((((((-465)*p)*((a*d)*(c*f))) +
    (((4)*(q*r))*((a*d)*(c*f)))) +
    ((((-7030)*q)*((a*d)*(c*f))) +
    ((9740)*((a*d)*(c*f))))) +
    (((((1437)*p)*((a*(d*c))*(b*(e*h)))) +
    (((-2085)*q)*((a*(d*c))*(b*(e*h))))) +
    ((((96)*r)*((a*(d*c))*(b*(e*h)))) +
    ((-8823)*((a*(d*c))*(b*(e*h))))))))))
def P9 (p q r a b c d e f g h : Int) : Int :=
  ((((((((-63)*(p*q))*(g*f)) +
    ((((-277)*p)*(g*f)) +
    (((131)*q)*(g*f)))) +
    (((((-1)*r)*(g*f)) +
    ((-508)*(g*f))) +
    ((((42)*p)*((g*b)*(e*h))) +
    ((-786)*((g*b)*(e*h)))))) +
    ((((((84)*q)*((c*f)*(e*h))) +
    ((279)*((c*f)*(e*h)))) +
    ((((-139)*(p*q))*(c*b)) +
    (((1477)*p)*(c*b)))) +
    (((((-1892)*q)*(c*b)) +
    (((-137)*r)*(c*b))) +
    (((-2627)*(c*b)) +
    (((21)*(p*q))*(d*h)))))) +
    (((((((258)*p)*(d*h)) +
    (((-122)*q)*(d*h))) +
    ((((1)*r)*(d*h)) +
    ((2198)*(d*h)))) +
    (((((-14)*(p*q))*((d*b)*(f*e))) +
    (((-24)*p)*((d*b)*(f*e)))) +
    ((((826)*q)*((d*b)*(f*e))) +
    ((-749)*((d*b)*(f*e)))))) +
    ((((((-28)*(p*q))*((d*c)*(g*e))) +
    (((-458)*p)*((d*c)*(g*e)))) +
    ((((-52)*q)*((d*c)*(g*e))) +
    ((-419)*((d*c)*(g*e))))) +
    ((((-1116)*((d*(c*g))*(b*(f*h)))) +
    (((8)*(p*q))*(a*e))) +
    ((((-3)*(p*r))*(a*e)) +
    (((1526)*p)*(a*e))))))) +
    (((((((9)*(q*r))*(a*e)) +
    ((((-667)*q)*(a*e)) +
    (((60)*r)*(a*e)))) +
    ((((2460)*(a*e)) +
    (((4)*p)*((a*b)*(f*h)))) +
    ((((321)*q)*((a*b)*(f*h))) +
    (((-2)*r)*((a*b)*(f*h)))))) +
    (((((2238)*((a*b)*(f*h))) +
    (((-428)*p)*((a*c)*(g*h)))) +
    ((((-12)*q)*((a*c)*(g*h))) +
    (((6)*r)*((a*c)*(g*h))))) +
    ((((-2181)*((a*c)*(g*h))) +
    (((606)*p)*((a*(c*g))*(b*(f*e))))) +
    ((((-216)*q)*((a*(c*g))*(b*(f*e)))) +
    (((-16)*r)*((a*(c*g))*(b*(f*e)))))))) +
    ((((((2139)*((a*(c*g))*(b*(f*e)))) +
    ((1150)*((a*(d*g))*(f*(e*h))))) +
    ((((-217)*(p*q))*((a*d)*(g*b))) +
    (((2)*(p*r))*((a*d)*(g*b))))) +
    (((((-1922)*p)*((a*d)*(g*b))) +
    (((-176)*q)*((a*d)*(g*b)))) +
    (((-39)*((a*d)*(g*b))) +
    (((305)*(p*q))*((a*d)*(c*f)))))) +
    ((((((84)*p)*((a*d)*(c*f))) +
    (((-6)*(q*r))*((a*d)*(c*f)))) +
    ((((1779)*q)*((a*d)*(c*f))) +
    ((1596)*((a*d)*(c*f))))) +
    (((((-524)*p)*((a*(d*c))*(b*(e*h)))) +
    (((284)*q)*((a*(d*c))*(b*(e*h))))) +
    ((((16)*r)*((a*(d*c))*(b*(e*h)))) +
    ((-3719)*((a*(d*c))*(b*(e*h))))))))))
/-- The eight polynomials remaining after setting m to zero in the coefficient
    factors cannot all be divisible by m. -/
theorem modular_obstruction {m p q r a b c d e f g h : Int}
    (hm : 1 < m)
    (ha : m ∣ a^2-1)
    (hb : m ∣ b^2-1)
    (hc : m ∣ c^2-1)
    (hd : m ∣ d^2-1)
    (he : m ∣ e^2-1)
    (hf : m ∣ f^2-1)
    (hg : m ∣ g^2-1)
    (hh : m ∣ h^2-1)
    (h0 : m ∣ P0 p q r a b c d e f g h)
    (h1 : m ∣ P1 p q r a b c d e f g h)
    (h2 : m ∣ P2 p q r a b c d e f g h)
    (h3 : m ∣ P3 p q r a b c d e f g h)
    (h4 : m ∣ P4 p q r a b c d e f g h)
    (h7 : m ∣ P7 p q r a b c d e f g h)
    (h8 : m ∣ P8 p q r a b c d e f g h)
    (h9 : m ∣ P9 p q r a b c d e f g h)
    : False := by
  have xa : eqm m (a*a) 1 := by rw [show a*a = a^2 by grind]; exact ha
  have xb : eqm m (b*b) 1 := by rw [show b*b = b^2 by grind]; exact hb
  have xc : eqm m (c*c) 1 := by rw [show c*c = c^2 by grind]; exact hc
  have xd : eqm m (d*d) 1 := by rw [show d*d = d^2 by grind]; exact hd
  have v0 := term0 m a b c d e f g h xa xb xc xd
  have v1 := term1 m a b c d e f g h xa xb xc xd
  have v2 := term2 m a b c d e f g h xa xb xc xd
  have v3 := term3 m a b c d e f g h xa xb xc xd
  have v4 := term4 m a b c d e f g h xa xb xc xd
  have v5 := term5 m a b c d e f g h xa xb xc xd
  have v6 := term6 m a b c d e f g h xa xb xc xd
  have v7 := term7 m a b c d e f g h xa xb xc xd
  have v8 := term8 m a b c d e f g h xa xb xc xd
  have v9 := term9 m a b c d e f g h xa xb xc xd
  have v10 := term10 m a b c d e f g h xa xb xc xd
  have v11 := term11 m a b c d e f g h xa xb xc xd
  have v12 := term12 m a b c d e f g h xa xb xc xd
  have v13 := term13 m a b c d e f g h xa xb xc xd
  have v14 := term14 m a b c d e f g h xa xb xc xd
  have v15 := term15 m a b c d e f g h xa xb xc xd
  apply reduced_obstruction (p := p) (q := q) (r := r) hm
    (square_mul (square_mul (square_mul ha hb) hc) he)
    (square_mul (square_mul (square_mul ha hb) hd) hf)
    (square_mul (square_mul (square_mul ha hc) hd) hg)
    (square_mul (square_mul (square_mul hb hc) hd) hh)
  · refine divide ?_ (Int.dvd_mul_of_dvd_right (b := b*c) h0)
    unfold P0 R0
    exact (lplus (lplus (lplus (lplus (lplus (ltimes ((57)*(p*q)) v0) (lplus (ltimes ((1746)*p) v0) (ltimes ((-281)*q) v0))) (lplus (lplus (ltimes ((74)*r) v0) (ltimes (-19192) v0)) (lplus (ltimes ((201)*p) v1) (ltimes (1920) v1)))) (lplus (lplus (lplus (ltimes ((-315)*q) v2) (ltimes (-5733) v2)) (lplus (ltimes ((-682)*(p*q)) v3) (ltimes ((-6413)*p) v3))) (lplus (lplus (ltimes ((3219)*q) v3) (ltimes ((67)*r) v3)) (lplus (ltimes (35818) v3) (ltimes ((-19)*(p*q)) v4))))) (lplus (lplus (lplus (lplus (ltimes ((-1170)*p) v4) (ltimes ((583)*q) v4)) (lplus (ltimes ((-74)*r) v4) (ltimes (19719) v4))) (lplus (lplus (ltimes ((-67)*(p*q)) v5) (ltimes ((-430)*p) v5)) (lplus (ltimes ((-3092)*q) v5) (ltimes (-6860) v5)))) (lplus (lplus (lplus (ltimes ((105)*(p*q)) v6) (ltimes ((2185)*p) v6)) (lplus (ltimes ((-86)*q) v6) (ltimes (-1227) v6))) (lplus (lplus (ltimes (-8798) v7) (ltimes ((-123)*(p*q)) v8)) (lplus (ltimes ((48)*(p*r)) v8) (ltimes ((-1952)*p) v8)))))) (lplus (lplus (lplus (lplus (ltimes ((-12)*(q*r)) v8) (lplus (ltimes ((5961)*q) v8) (ltimes ((-21)*r) v8))) (lplus (lplus (ltimes (-24741) v8) (ltimes ((-64)*p) v9)) (lplus (ltimes ((-2032)*q) v9) (ltimes ((32)*r) v9)))) (lplus (lplus (lplus (ltimes (-2326) v9) (ltimes ((-510)*p) v10)) (lplus (ltimes ((16)*q) v10) (ltimes ((-8)*r) v10))) (lplus (lplus (ltimes (4678) v10) (ltimes ((253)*p) v11)) (lplus (ltimes ((1783)*q) v11) (ltimes ((-96)*r) v11))))) (lplus (lplus (lplus (lplus (ltimes (33493) v11) (ltimes (3708) v12)) (lplus (ltimes ((1268)*(p*q)) v13) (ltimes ((-32)*(p*r)) v13))) (lplus (lplus (ltimes ((5257)*p) v13) (ltimes ((747)*q) v13)) (lplus (ltimes (-8286) v13) (ltimes ((-208)*(p*q)) v14)))) (lplus (lplus (lplus (ltimes ((69)*p) v14) (ltimes ((8)*(q*r)) v14)) (lplus (ltimes ((-5194)*q) v14) (ltimes (2884) v14))) (lplus (lplus (ltimes ((629)*p) v15) (ltimes ((-1765)*q) v15)) (lplus (ltimes ((96)*r) v15) (ltimes (-24790) v15)))))))
  · refine divide ?_ (Int.dvd_mul_of_dvd_right (b := b*c) h1)
    unfold P1 R1
    exact (lplus (lplus (lplus (lplus (lplus (ltimes ((837)*(p*q)) v0) (lplus (ltimes ((2107)*p) v0) (ltimes ((290)*q) v0))) (lplus (lplus (ltimes ((91)*r) v0) (ltimes (-9899) v0)) (lplus (ltimes ((81)*p) v1) (ltimes (-1851) v1)))) (lplus (lplus (lplus (ltimes ((-1755)*q) v2) (ltimes (-10047) v2)) (lplus (ltimes ((-1146)*(p*q)) v3) (ltimes ((-5790)*p) v3))) (lplus (lplus (ltimes ((766)*q) v3) (ltimes ((-256)*r) v3)) (lplus (ltimes (51098) v3) (ltimes ((-279)*(p*q)) v4))))) (lplus (lplus (lplus (lplus (ltimes ((-2332)*p) v4) (ltimes ((-491)*q) v4)) (lplus (ltimes ((-91)*r) v4) (ltimes (18438) v4))) (lplus (lplus (ltimes ((-27)*(p*q)) v5) (ltimes ((-418)*p) v5)) (lplus (ltimes ((636)*q) v5) (ltimes (-10448) v5)))) (lplus (lplus (lplus (ltimes ((585)*(p*q)) v6) (ltimes ((5428)*p) v6)) (lplus (ltimes ((806)*q) v6) (ltimes (-5036) v6))) (lplus (lplus (ltimes (-5770) v7) (ltimes ((-209)*(p*q)) v8)) (lplus (ltimes ((36)*(p*r)) v8) (ltimes ((-1665)*p) v8)))))) (lplus (lplus (lplus (lplus (ltimes ((3)*(q*r)) v8) (lplus (ltimes ((4104)*q) v8) (ltimes ((223)*r) v8))) (lplus (lplus (ltimes (-26496) v8) (ltimes ((-48)*p) v9)) (lplus (ltimes ((-2026)*q) v9) (ltimes ((24)*r) v9)))) (lplus (lplus (lplus (ltimes (-238) v9) (ltimes ((-1041)*p) v10)) (lplus (ltimes ((-4)*q) v10) (ltimes ((2)*r) v10))) (lplus (lplus (ltimes (640) v10) (ltimes ((-192)*p) v11)) (lplus (ltimes ((1206)*q) v11) (ltimes ((-104)*r) v11))))) (lplus (lplus (lplus (lplus (ltimes (24813) v11) (ltimes (-4504) v12)) (lplus (ltimes ((1018)*(p*q)) v13) (ltimes ((-24)*(p*r)) v13))) (lplus (lplus (ltimes ((2031)*p) v13) (ltimes ((888)*q) v13)) (lplus (ltimes (-3852) v13) (ltimes ((-205)*(p*q)) v14)))) (lplus (lplus (lplus (ltimes ((602)*p) v14) (ltimes ((-2)*(q*r)) v14)) (lplus (ltimes ((-2674)*q) v14) (ltimes (4448) v14))) (lplus (lplus (ltimes ((1136)*p) v15) (ltimes ((-1090)*q) v15)) (lplus (ltimes ((104)*r) v15) (ltimes (-22277) v15)))))))
  · refine divide ?_ (Int.dvd_mul_of_dvd_right (b := b*c) h2)
    unfold P2 R2
    exact (lplus (lplus (lplus (lplus (lplus (ltimes ((192)*(p*q)) v0) (lplus (ltimes ((-202)*p) v0) (ltimes ((152)*q) v0))) (lplus (lplus (ltimes ((-6)*r) v0) (ltimes (-25766) v0)) (lplus (ltimes ((453)*p) v1) (ltimes (-2306) v1)))) (lplus (lplus (lplus (ltimes ((-837)*q) v2) (ltimes (-3198) v2)) (lplus (ltimes ((-908)*(p*q)) v3) (ltimes ((-6842)*p) v3))) (lplus (lplus (ltimes ((-7385)*q) v3) (ltimes ((-118)*r) v3)) (lplus (ltimes (43700) v3) (ltimes ((-64)*(p*q)) v4))))) (lplus (lplus (lplus (ltimes ((-437)*p) v4) (lplus (ltimes ((-344)*q) v4) (ltimes ((6)*r) v4))) (lplus (lplus (ltimes (28521) v4) (ltimes ((-151)*(p*q)) v5)) (lplus (ltimes ((-278)*p) v5) (ltimes ((2596)*q) v5)))) (lplus (lplus (lplus (ltimes (1462) v5) (ltimes ((279)*(p*q)) v6)) (lplus (ltimes ((2793)*p) v6) (ltimes ((582)*q) v6))) (lplus (lplus (ltimes (379) v6) (ltimes (-4160) v7)) (lplus (ltimes ((-15)*(p*r)) v8) (ltimes ((780)*p) v8)))))) (lplus (lplus (lplus (lplus (ltimes ((12)*(q*r)) v8) (lplus (ltimes ((-75)*q) v8) (ltimes ((148)*r) v8))) (lplus (lplus (ltimes (-25864) v8) (ltimes ((20)*p) v9)) (lplus (ltimes ((-267)*q) v9) (ltimes ((-10)*r) v9)))) (lplus (lplus (lplus (ltimes (-5028) v9) (ltimes ((-210)*p) v10)) (lplus (ltimes ((-16)*q) v10) (ltimes ((8)*r) v10))) (lplus (lplus (ltimes (-7134) v10) (ltimes ((442)*p) v11)) (lplus (ltimes ((520)*q) v11) (ltimes ((8)*r) v11))))) (lplus (lplus (lplus (lplus (ltimes (31071) v11) (ltimes (4842) v12)) (lplus (ltimes ((223)*(p*q)) v13) (ltimes ((10)*(p*r)) v13))) (lplus (lplus (ltimes ((4060)*p) v13) (ltimes ((-26)*q) v13)) (lplus (ltimes (-535) v13) (ltimes ((209)*(p*q)) v14)))) (lplus (lplus (lplus (ltimes ((40)*p) v14) (ltimes ((-8)*(q*r)) v14)) (lplus (ltimes ((6679)*q) v14) (ltimes (-7364) v14))) (lplus (lplus (ltimes ((-412)*p) v15) (ltimes ((-452)*q) v15)) (lplus (ltimes ((-8)*r) v15) (ltimes (-32114) v15)))))))
  · refine divide ?_ (Int.dvd_mul_of_dvd_right (b := b*c) h3)
    unfold P3 R3
    exact (lplus (lplus (lplus (lplus (lplus (ltimes ((465)*(p*q)) v0) (lplus (ltimes ((811)*p) v0) (ltimes ((1171)*q) v0))) (lplus (lplus (ltimes ((28)*r) v0) (ltimes (-12060) v0)) (lplus (ltimes ((-846)*p) v1) (ltimes (-3655) v1)))) (lplus (lplus (lplus (ltimes ((-84)*q) v2) (ltimes (-2537) v2)) (lplus (ltimes ((-643)*(p*q)) v3) (ltimes ((-1953)*p) v3))) (lplus (lplus (ltimes ((-5409)*q) v3) (ltimes ((235)*r) v3)) (lplus (ltimes (34249) v3) (ltimes ((-155)*(p*q)) v4))))) (lplus (lplus (lplus (lplus (ltimes ((-832)*p) v4) (ltimes ((-1296)*q) v4)) (lplus (ltimes ((-28)*r) v4) (ltimes (12755) v4))) (lplus (lplus (ltimes ((282)*(p*q)) v5) (ltimes ((452)*p) v5)) (lplus (ltimes ((2810)*q) v5) (ltimes (29) v5)))) (lplus (lplus (lplus (ltimes ((28)*(p*q)) v6) (ltimes ((1875)*p) v6)) (lplus (ltimes ((-56)*q) v6) (ltimes (-1185) v6))) (lplus (lplus (ltimes (-2622) v7) (ltimes ((-184)*(p*q)) v8)) (lplus (ltimes ((24)*(p*r)) v8) (ltimes ((2439)*p) v8)))))) (lplus (lplus (lplus (lplus (ltimes ((-21)*(q*r)) v8) (lplus (ltimes ((-139)*q) v8) (ltimes ((-135)*r) v8))) (lplus (lplus (ltimes (-27154) v8) (ltimes ((-32)*p) v9)) (lplus (ltimes ((-624)*q) v9) (ltimes ((16)*r) v9)))) (lplus (lplus (lplus (ltimes (104) v9) (ltimes ((-1135)*p) v10)) (lplus (ltimes ((28)*q) v10) (ltimes ((-14)*r) v10))) (lplus (lplus (ltimes (-3601) v10) (ltimes ((-89)*p) v11)) (lplus (ltimes ((-817)*q) v11) (ltimes ((-8)*r) v11))))) (lplus (lplus (lplus (lplus (ltimes (17249) v11) (ltimes (-4250) v12)) (lplus (ltimes ((7)*(p*q)) v13) (ltimes ((-16)*(p*r)) v13))) (lplus (lplus (ltimes ((-999)*p) v13) (ltimes ((745)*q) v13)) (lplus (ltimes (2431) v13) (ltimes ((421)*(p*q)) v14)))) (lplus (lplus (lplus (ltimes ((713)*p) v14) (ltimes ((14)*(q*r)) v14)) (lplus (ltimes ((3308)*q) v14) (ltimes (3016) v14))) (lplus (lplus (ltimes ((-77)*p) v15) (ltimes ((693)*q) v15)) (lplus (ltimes ((8)*r) v15) (ltimes (-16449) v15)))))))
  · refine divide ?_ (Int.dvd_mul_of_dvd_right (b := b*c) h4)
    unfold P4 R4
    exact (lplus (lplus (lplus (lplus (lplus (ltimes ((-219)*(p*q)) v0) (lplus (ltimes ((642)*p) v0) (ltimes ((132)*q) v0))) (lplus (lplus (ltimes ((-8)*r) v0) (ltimes (-11960) v0)) (lplus (ltimes ((585)*p) v1) (ltimes (-176) v1)))) (lplus (lplus (lplus (ltimes ((-147)*q) v2) (ltimes (6) v2)) (lplus (ltimes ((420)*(p*q)) v3) (ltimes ((-4682)*p) v3))) (lplus (lplus (ltimes ((-4910)*q) v3) (ltimes ((169)*r) v3)) (lplus (ltimes (22717) v3) (ltimes ((73)*(p*q)) v4))))) (lplus (lplus (lplus (lplus (ltimes ((-396)*p) v4) (ltimes ((22)*q) v4)) (lplus (ltimes ((8)*r) v4) (ltimes (10000) v4))) (lplus (lplus (ltimes ((-195)*(p*q)) v5) (ltimes ((-358)*p) v5)) (lplus (ltimes ((783)*q) v5) (ltimes (1596) v5)))) (lplus (lplus (lplus (ltimes ((49)*(p*q)) v6) (ltimes ((736)*p) v6)) (lplus (ltimes ((130)*q) v6) (ltimes (997) v6))) (lplus (lplus (ltimes (1334) v7) (ltimes ((144)*(p*q)) v8)) (lplus (ltimes ((6)*(p*r)) v8) (ltimes ((-754)*p) v8)))))) (lplus (lplus (lplus (lplus (ltimes ((-12)*(q*r)) v8) (lplus (ltimes ((-677)*q) v8) (ltimes ((-142)*r) v8))) (lplus (lplus (ltimes (-19339) v8) (ltimes ((-8)*p) v9)) (lplus (ltimes ((784)*q) v9) (ltimes ((4)*r) v9)))) (lplus (lplus (lplus (ltimes (-4061) v9) (ltimes ((1001)*p) v10)) (lplus (ltimes ((16)*q) v10) (ltimes ((-8)*r) v10))) (lplus (lplus (ltimes (-3428) v10) (ltimes ((-308)*p) v11)) (lplus (ltimes ((210)*q) v11) (ltimes ((16)*r) v11))))) (lplus (lplus (lplus (lplus (ltimes (14878) v11) (ltimes (3492) v12)) (lplus (ltimes ((-144)*(p*q)) v13) (ltimes ((-4)*(p*r)) v13))) (lplus (lplus (ltimes ((3889)*p) v13) (ltimes ((-550)*q) v13)) (lplus (ltimes (1049) v13) (ltimes ((-313)*(p*q)) v14)))) (lplus (lplus (lplus (ltimes ((-574)*p) v14) (ltimes ((8)*(q*r)) v14)) (lplus (ltimes ((4581)*q) v14) (ltimes (-997) v14))) (lplus (lplus (ltimes ((56)*p) v15) (ltimes ((-294)*q) v15)) (lplus (ltimes ((-16)*r) v15) (ltimes (-14777) v15)))))))
  · refine divide ?_ (Int.dvd_mul_of_dvd_right (b := b*c) h7)
    unfold P7 R7
    exact (lplus (lplus (lplus (lplus (lplus (ltimes ((-216)*(p*q)) v0) (lplus (ltimes ((-404)*p) v0) (ltimes ((-329)*q) v0))) (lplus (lplus (ltimes ((100)*r) v0) (ltimes (14731) v0)) (lplus (ltimes ((429)*p) v1) (ltimes (767) v1)))) (lplus (lplus (ltimes ((3)*q) v2) (lplus (ltimes (-5342) v2) (ltimes ((-271)*(p*q)) v3))) (lplus (lplus (ltimes ((-1720)*p) v3) (ltimes ((5177)*q) v3)) (lplus (ltimes ((-240)*r) v3) (ltimes (-22594) v3))))) (lplus (lplus (lplus (ltimes ((72)*(p*q)) v4) (lplus (ltimes ((338)*p) v4) (ltimes ((873)*q) v4))) (lplus (lplus (ltimes ((-100)*r) v4) (ltimes (-3244) v4)) (lplus (ltimes ((-143)*(p*q)) v5) (ltimes ((-686)*p) v5)))) (lplus (lplus (lplus (ltimes ((-1647)*q) v5) (ltimes (-6632) v5)) (lplus (ltimes ((-1)*(p*q)) v6) (ltimes ((2815)*p) v6))) (lplus (lplus (ltimes ((-402)*q) v6) (ltimes (-7838) v6)) (lplus (ltimes (954) v7) (ltimes ((87)*(p*q)) v8)))))) (lplus (lplus (lplus (lplus (ltimes ((45)*(p*r)) v8) (lplus (ltimes ((-854)*p) v8) (ltimes ((2624)*q) v8))) (lplus (lplus (ltimes ((137)*r) v8) (ltimes (34905) v8)) (lplus (ltimes ((-60)*p) v9) (ltimes ((-671)*q) v9)))) (lplus (lplus (ltimes ((30)*r) v9) (lplus (ltimes (-308) v9) (ltimes ((1117)*p) v10))) (lplus (lplus (ltimes (4638) v10) (ltimes ((202)*p) v11)) (lplus (ltimes ((874)*q) v11) (ltimes ((-120)*r) v11))))) (lplus (lplus (lplus (ltimes (-10286) v11) (lplus (ltimes (2112) v12) (ltimes ((460)*(p*q)) v13))) (lplus (lplus (ltimes ((-30)*(p*r)) v13) (ltimes ((-639)*p) v13)) (lplus (ltimes ((96)*q) v13) (ltimes (-4224) v13)))) (lplus (lplus (lplus (ltimes ((-590)*(p*q)) v14) (ltimes ((-1002)*p) v14)) (lplus (ltimes ((-4998)*q) v14) (ltimes (-12222) v14))) (lplus (lplus (ltimes ((328)*p) v15) (ltimes ((-764)*q) v15)) (lplus (ltimes ((120)*r) v15) (ltimes (13616) v15)))))))
  · refine divide ?_ (Int.dvd_mul_of_dvd_right (b := b*c) h8)
    unfold P8 R8
    exact (lplus (lplus (lplus (lplus (lplus (ltimes ((-21)*(p*q)) v0) (lplus (ltimes ((2548)*p) v0) (ltimes ((-863)*q) v0))) (lplus (lplus (ltimes ((52)*r) v0) (ltimes (-4769) v0)) (lplus (ltimes ((978)*p) v1) (ltimes (4220) v1)))) (lplus (lplus (lplus (ltimes ((-936)*q) v2) (ltimes (-5395) v2)) (lplus (ltimes ((356)*(p*q)) v3) (ltimes ((-4628)*p) v3))) (lplus (lplus (ltimes ((6548)*q) v3) (ltimes ((-40)*r) v3)) (lplus (ltimes (19155) v3) (ltimes ((7)*(p*q)) v4))))) (lplus (lplus (lplus (lplus (ltimes ((-1767)*p) v4) (ltimes ((1107)*q) v4)) (lplus (ltimes ((-52)*r) v4) (ltimes (3628) v4))) (lplus (lplus (ltimes ((-326)*(p*q)) v5) (ltimes ((-860)*p) v5)) (lplus (ltimes ((-4452)*q) v5) (ltimes (-8143) v5)))) (lplus (lplus (lplus (ltimes ((312)*(p*q)) v6) (ltimes ((1773)*p) v6)) (lplus (ltimes ((416)*q) v6) (ltimes (708) v6))) (lplus (lplus (ltimes (-3778) v7) (ltimes ((47)*(p*q)) v8)) (lplus (ltimes ((42)*(p*r)) v8) (ltimes ((-4984)*p) v8)))))) (lplus (lplus (lplus (lplus (ltimes ((-6)*(q*r)) v8) (lplus (ltimes ((5188)*q) v8) (ltimes ((-56)*r) v8))) (lplus (lplus (ltimes (-15573) v8) (ltimes ((-56)*p) v9)) (lplus (ltimes ((-1001)*q) v9) (ltimes ((28)*r) v9)))) (lplus (lplus (lplus (ltimes (-47) v9) (ltimes ((652)*p) v10)) (lplus (ltimes ((8)*q) v10) (ltimes ((-4)*r) v10))) (lplus (lplus (ltimes (7001) v10) (ltimes ((-417)*p) v11)) (lplus (ltimes ((2147)*q) v11) (ltimes ((-96)*r) v11))))) (lplus (lplus (lplus (lplus (ltimes (14426) v11) (ltimes (1594) v12)) (lplus (ltimes ((1021)*(p*q)) v13) (ltimes ((-28)*(p*r)) v13))) (lplus (lplus (ltimes ((4871)*p) v13) (ltimes ((-79)*q) v13)) (lplus (ltimes (-7329) v13) (ltimes ((-885)*(p*q)) v14)))) (lplus (lplus (lplus (ltimes ((-465)*p) v14) (ltimes ((4)*(q*r)) v14)) (lplus (ltimes ((-7030)*q) v14) (ltimes (9740) v14))) (lplus (lplus (ltimes ((1437)*p) v15) (ltimes ((-2085)*q) v15)) (lplus (ltimes ((96)*r) v15) (ltimes (-8823) v15)))))))
  · refine divide ?_ (Int.dvd_mul_of_dvd_right (b := b*c) h9)
    unfold P9 R9
    exact (lplus (lplus (lplus (lplus (lplus (ltimes ((-63)*(p*q)) v0) (lplus (ltimes ((-277)*p) v0) (ltimes ((131)*q) v0))) (lplus (lplus (ltimes ((-1)*r) v0) (ltimes (-508) v0)) (lplus (ltimes ((42)*p) v1) (ltimes (-786) v1)))) (lplus (lplus (lplus (ltimes ((84)*q) v2) (ltimes (279) v2)) (lplus (ltimes ((-139)*(p*q)) v3) (ltimes ((1477)*p) v3))) (lplus (lplus (ltimes ((-1892)*q) v3) (ltimes ((-137)*r) v3)) (lplus (ltimes (-2627) v3) (ltimes ((21)*(p*q)) v4))))) (lplus (lplus (lplus (lplus (ltimes ((258)*p) v4) (ltimes ((-122)*q) v4)) (lplus (ltimes ((1)*r) v4) (ltimes (2198) v4))) (lplus (lplus (ltimes ((-14)*(p*q)) v5) (ltimes ((-24)*p) v5)) (lplus (ltimes ((826)*q) v5) (ltimes (-749) v5)))) (lplus (lplus (lplus (ltimes ((-28)*(p*q)) v6) (ltimes ((-458)*p) v6)) (lplus (ltimes ((-52)*q) v6) (ltimes (-419) v6))) (lplus (lplus (ltimes (-1116) v7) (ltimes ((8)*(p*q)) v8)) (lplus (ltimes ((-3)*(p*r)) v8) (ltimes ((1526)*p) v8)))))) (lplus (lplus (lplus (lplus (ltimes ((9)*(q*r)) v8) (lplus (ltimes ((-667)*q) v8) (ltimes ((60)*r) v8))) (lplus (lplus (ltimes (2460) v8) (ltimes ((4)*p) v9)) (lplus (ltimes ((321)*q) v9) (ltimes ((-2)*r) v9)))) (lplus (lplus (lplus (ltimes (2238) v9) (ltimes ((-428)*p) v10)) (lplus (ltimes ((-12)*q) v10) (ltimes ((6)*r) v10))) (lplus (lplus (ltimes (-2181) v10) (ltimes ((606)*p) v11)) (lplus (ltimes ((-216)*q) v11) (ltimes ((-16)*r) v11))))) (lplus (lplus (lplus (lplus (ltimes (2139) v11) (ltimes (1150) v12)) (lplus (ltimes ((-217)*(p*q)) v13) (ltimes ((2)*(p*r)) v13))) (lplus (lplus (ltimes ((-1922)*p) v13) (ltimes ((-176)*q) v13)) (lplus (ltimes (-39) v13) (ltimes ((305)*(p*q)) v14)))) (lplus (lplus (lplus (ltimes ((84)*p) v14) (ltimes ((-6)*(q*r)) v14)) (lplus (ltimes ((1779)*q) v14) (ltimes (1596) v14))) (lplus (lplus (ltimes ((-524)*p) v15) (ltimes ((284)*q) v15)) (lplus (ltimes ((16)*r) v15) (ltimes (-3719) v15)))))))
#print axioms modular_obstruction
end CubeObstruction

namespace CubeObstruction

private theorem small {m z t : Int} (h : -1 < z + m*t ∧ z + m*t < 1) : m ∣ z :=
  ⟨-t,by rw [Int.mul_neg]; omega⟩

/-- The simultaneous eight strict bounds are impossible on a cube.
    The eight free t parameters represent arbitrary contributions from powers
    of m of degree at least one. CubeAnalytic proves the size bounds. -/
theorem cube_obstruction {m p q r a b c d e f g h : Int}
    {t0 t1 t2 t3 t4 t7 t8 t9 : Int}
    (hm : 1 < m)
    (ha : a^2=m+1) (hb : b^2=m*p+1) (hc : c^2=m*q+1) (hd : d^2=m*r+1)
    (he : e^2=m*p*q+1) (hf : f^2=m*p*r+1) (hg : g^2=m*q*r+1) (hh : h^2=m*p*q*r+1)
    (h0 : -1 < P0 p q r a b c d e f g h + m*t0 ∧ P0 p q r a b c d e f g h + m*t0 < 1)
    (h1 : -1 < P1 p q r a b c d e f g h + m*t1 ∧ P1 p q r a b c d e f g h + m*t1 < 1)
    (h2 : -1 < P2 p q r a b c d e f g h + m*t2 ∧ P2 p q r a b c d e f g h + m*t2 < 1)
    (h3 : -1 < P3 p q r a b c d e f g h + m*t3 ∧ P3 p q r a b c d e f g h + m*t3 < 1)
    (h4 : -1 < P4 p q r a b c d e f g h + m*t4 ∧ P4 p q r a b c d e f g h + m*t4 < 1)
    (h7 : -1 < P7 p q r a b c d e f g h + m*t7 ∧ P7 p q r a b c d e f g h + m*t7 < 1)
    (h8 : -1 < P8 p q r a b c d e f g h + m*t8 ∧ P8 p q r a b c d e f g h + m*t8 < 1)
    (h9 : -1 < P9 p q r a b c d e f g h + m*t9 ∧ P9 p q r a b c d e f g h + m*t9 < 1)
    : False := by
  apply modular_obstruction (p := p) (q := q) (r := r)
    (a := a) (b := b) (c := c) (d := d) (e := e) (f := f) (g := g) (h := h) hm
  · exact ⟨1,by rw [ha]; grind⟩
  · exact ⟨p,by rw [hb]; grind⟩
  · exact ⟨q,by rw [hc]; grind⟩
  · exact ⟨r,by rw [hd]; grind⟩
  · exact ⟨p*q,by rw [he]; grind⟩
  · exact ⟨p*r,by rw [hf]; grind⟩
  · exact ⟨q*r,by rw [hg]; grind⟩
  · exact ⟨p*q*r,by rw [hh]; grind⟩
  · exact small h0
  · exact small h1
  · exact small h2
  · exact small h3
  · exact small h4
  · exact small h7
  · exact small h8
  · exact small h9

#print axioms cube_obstruction
end CubeObstruction
