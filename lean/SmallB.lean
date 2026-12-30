import Cube3Range
import SmallRes
namespace SmallB
open SMag CubeNorm
set_option maxHeartbeats 1200000
local macro "bp" : tactic => `(tactic| (repeat' first | assumption | apply Int.mul_pos | apply Int.pow_pos | omega))
variable {m p i j r b c d e f g h u v x y z l : Int}

private theorem b_bounds (hm : 3 ≤ m) (hi : 1 < i) (hj : 1 < j) (hr : j < r)
    (pc : 0 < c) (pd : 0 < d) (pe : 0 < e) (pf : 0 < f) (_pg : 0 < g)
    (hc : c^2=m*j+1) (hd : d^2=m*r+1) (he : e^2=m*i*j+1) (hf : f^2=m*i*r+1)
    (hg : g^2=m*j*r+1) (hu : u=e*d+c*f) (hl : l=c*f-e*d) :
    m*i*g^2 ≤ u^2 ∧ j*l^2 ≤ m*i*r ∧
    u^2=4*m*i*g^2+2*m*(i+1)*(j+r)+4-4*m*i-l^2 := by
  have h1 : 0 < m*i*(j-1) := by bp
  have h2 : 0 < m*r := by bp
  have ee : (e*d)^2=m*i*g^2+m*i*(j-1)+m*r+1 := by
    rw [show (e*d)^2=e^2*d^2 by grind,he,hd,hg]
    grind
  have uu : m*i*g^2 ≤ u^2 := by
    have h3 : 0 < c*f := by bp
    have t := sq (Int.le_of_lt (show 0 < e*d by bp)) (show e*d ≤ u by omega)
    omega
  have ll : l*u=m*(i-1)*(r-j) := by
    rw [hu,hl,show (c*f-e*d)*(e*d+c*f)=c^2*f^2-e^2*d^2 by grind,hc,hf,he,hd]
    grind
  have h3 : m*i*j*r ≤ u^2 := by
    have t := Int.mul_le_mul_of_nonneg_right (show j*r ≤ g^2 by
      have h4 := Int.mul_le_mul_of_nonneg_right hm (Int.le_of_lt (show 0 < j*r by bp))
      rw [show m*(j*r)=m*j*r by grind] at h4
      have h5 : 0 < j*r := by bp
      omega) (Int.le_of_lt (show 0 < m*i by bp))
    rw [show j*r*(m*i)=m*i*j*r by grind,Int.mul_comm (g^2)] at t
    omega
  have h4 : l*u ≤ m*i*r := by
    rw [ll,Int.mul_assoc,Int.mul_assoc m i]
    exact Int.mul_le_mul_of_nonneg_left (Int.mul_le_mul (by omega) (by omega) (by omega) (by omega)) (by omega)
  have h5 := sq (show 0 ≤ l*u by rw [ll]; exact Int.le_of_lt (by bp)) h4
  rw [show (l*u)^2=u^2*l^2 by grind] at h5
  refine ⟨uu,?_,?_⟩
  · apply Int.le_of_mul_le_mul_left _ (show 0 < m*i*r by bp)
    calc
      _ = m*i*j*r*l^2 := by grind
      _ ≤ u^2*l^2 := Int.mul_le_mul_of_nonneg_right h3 (nn l)
      _ ≤ (m*i*r)^2 := h5
      _ = _ := by grind
  · rw [hu,hl]
    have h6 : (e*d+c*f)^2=2*(e^2*d^2+c^2*f^2)-(c*f-e*d)^2 := by grind
    rw [h6,he,hd,hc,hf,hg]
    grind

theorem err (hm : 3 ≤ m) (hp : 10^120 ≤ p)
    (hi : p ≤ i) (hj : p ≤ j) (hi' : i ≤ 10^6*p) (hj' : j ≤ 10^6*p) (hr : i < r) (hr' : j < r)
    (rh : p^2 ≤ 10^20*r)
    (hg : g^2=m*j*r+1) (hl : j*l^2 ≤ m*i*r)
    (hu : u^2=4*m*i*g^2+2*m*(i+1)*(j+r)+4-4*m*i-l^2) :
    M (j*u^2-(4*m*i*j+2*i)*g^2) ≤ 10^36*g^2 := by
  have h1 : 0 < m*j := by bp
  have h2 : 0 < j*r := by bp
  have h3 : 0 < m*j*r := by bp
  have h4 := Int.mul_le_mul_of_nonneg_right hm (Int.le_of_lt h2)
  rw [show m*(j*r)=m*j*r by grind] at h4
  have h5 := Int.mul_le_mul_of_nonneg_right (show 1 ≤ j by omega) (show 0 ≤ r by omega)
  have h6 := Int.mul_le_mul_of_nonneg_left (show i ≤ r by omega) (Int.le_of_lt h1)
  have h7 := Int.mul_le_mul_of_nonneg_left (show j ≤ r by omega) (Int.le_of_lt h1)
  have h8 := Int.mul_le_mul hi' hj' (by omega) (by omega)
  rw [show 10^6*p*(10^6*p)=10^12*p^2 by grind] at h8
  have h9 := Int.mul_le_mul_of_nonneg_left (show i*j ≤ 10^32*r by omega) (Int.le_of_lt h1)
  rw [show m*j*(10^32*r)=10^32*(m*j*r) by grind] at h9
  have h10 := Int.mul_le_mul_of_nonneg_right (show i ≤ 10^6*j by omega)
    (Int.le_of_lt (show 0 < m*r by bp))
  rw [show i*(m*r)=m*i*r by grind,show 10^6*j*(m*r)=10^6*(m*j*r) by grind] at h10
  have h11 : 0 < m*j*i := by bp
  have h12 : 0 < m*j*j := by bp
  have h13 : 0 < m*j*(i*j) := by bp
  have h14 := Int.mul_nonneg (show 0 ≤ j by omega) (nn l)
  have h15 : j*u^2-(4*m*i*j+2*i)*g^2 =
    2*(m*j*(i*j))+2*(m*j*j)+2*(m*j*r)+4*j-4*(m*j*i)-j*l^2-2*i := by
    rw [hu,hg]
    grind
  apply both <;> omega

private theorem extra (hm : 3 ≤ m) (hm' : m ≤ 100) (hp : 10^120 ≤ p)
    (hi : p ≤ i) (hj : p ≤ j) (hi' : i ≤ 10^6*p)
    (hb : b^2=m*i+1) (pg : 0 < g) (pb : 0 < b) (pu : 0 < u)
    (lb : m*i*g^2 ≤ u^2)
    (hu : M (j*u^2-(4*m*i*j+2*i)*g^2) ≤ 10^36*g^2) :
    p*(u-2*b*g)^2 ≤ 10^16*g^2 ∧ u^2 ≤ 1000*i*g^2 := by
  have gg : 0 < g^2 := by bp
  have h1 : 0 < j*g^2 := by bp
  have h2 := Int.mul_le_mul_of_nonneg_right (show 10^36 ≤ j by omega) (Int.le_of_lt gg)
  have h3 := Int.mul_le_mul_of_nonneg_right (show i ≤ 10^6*j by omega) (Int.le_of_lt gg)
  rw [show 10^6*j*g^2=10^6*(j*g^2) by grind] at h3
  have h4 : 0 < i*g^2 := by bp
  have h5 : M (u^2-4*b^2*g^2) ≤ 10^7*g^2 := by
    apply Int.le_of_mul_le_mul_left _ (show 0 < j by omega)
    rw [← Mpos (show 0 < j by omega),← Mmul,Mpos (show 0 < j by omega),
      show j*(u^2-4*b^2*g^2)=(j*u^2-(4*m*i*j+2*i)*g^2)+2*(i*g^2)-4*(j*g^2) by rw [hb];grind,
      show j*(10^7*g^2)=10^7*(j*g^2) by grind]
    have h6 := allM (j*u^2-(4*m*i*j+2*i)*g^2)
    apply both <;> omega
  have h6 := Int.mul_le_mul_of_nonneg_right hm (show 0 ≤ i by omega)
  have h7 := Int.mul_le_mul_of_nonneg_right hm' (show 0 ≤ i by omega)
  constructor
  · have h8 := Int.mul_le_mul_of_nonneg_right (show p ≤ m*i by omega) (Int.le_of_lt gg)
    have h9 := sq (Int.le_of_lt pu) (show u ≤ u+2*b*g by
      have : 0 < 2*b*g := by bp
      omega)
    have h10 := Int.mul_le_mul_of_nonneg_right (show p*g^2 ≤ (u+2*b*g)^2 by omega) (nn (u-2*b*g))
    have h11 := Int.mul_self_le_mul_self (M0 _) h5
    rw [m2] at h11
    apply Int.le_of_mul_le_mul_right _ gg
    calc
      _ = p*g^2*(u-2*b*g)^2 := by grind
      _ ≤ (u+2*b*g)^2*(u-2*b*g)^2 := h10
      _ = (u^2-4*b^2*g^2)^2 := by grind
      _ ≤ (10^7*g^2)*(10^7*g^2) := h11
      _ ≤ 10^16*g^2*g^2 := by
        rw [show 10^7*g^2*(10^7*g^2)=10^14*(g^2*g^2) by grind,Int.mul_assoc]
        exact Int.mul_le_mul_of_nonneg_right (by decide) (Int.le_of_lt (by bp))
  · have h8 := Int.mul_le_mul_of_nonneg_right (show 4*b^2+10^7 ≤ 1000*i by omega) (Int.le_of_lt gg)
    rw [Int.add_mul] at h8
    have := allM (u^2-4*b^2*g^2)
    omega

private theorem boundF (hm : 3 ≤ m) (hi : 1 < i)
    (pg : 0 < g) (ph : 0 < h) (pu : 0 < u) (pv : 0 < v)
    (hn : v^2-i*u^2=(i-1)^2) (hk : i*g^2-h^2=i-1)
    (hy : y=g*v-h*u)
    (lb : m*i*g^2 ≤ u^2) (ub : u^2 ≤ 1000*i*g^2) :
    y^2 ≤ 4000*i^2 := by
  have pi : 0 < i := by omega
  have h0 : 0 < i*g^2*u^2 := by bp
  have h1 := Int.mul_le_mul_of_nonneg_right hm (Int.le_of_lt (show 0 < i*g^2 by bp))
  rw [show m*(i*g^2)=m*i*g^2 by grind] at h1
  have h2 : 0 < i*g^2 := by bp
  have h3 : 0 < g^2 := by bp
  have h4 := sq (Int.le_of_lt (show 0 < g*v by bp))
    (show g*v ≤ g*v+h*u by have : 0 < h*u := Int.mul_pos ph pu; omega)
  have h5 := Int.mul_le_mul_of_nonneg_left (show i*u^2 ≤ v^2 by have := nn (i-1);omega)
    (Int.le_of_lt h3)
  rw [show g^2*(i*u^2)=i*g^2*u^2 by grind,show g^2*v^2=(g*v)^2 by grind] at h5
  have h6 : y*(g*v+h*u)=(i-1)*(u^2+(i-1)*g^2) := by
    rw [hy,show (g*v-h*u)*(g*v+h*u)=g^2*v^2-h^2*u^2 by grind,show v^2=i*u^2+(i-1)^2 by omega,
      show h^2=i*g^2-(i-1) by omega]
    grind
  have h7 := Int.mul_le_mul (show i-1 ≤ i by omega)
    (show u^2+(i-1)*g^2 ≤ 2*u^2 by rw [Int.sub_mul,Int.one_mul];omega)
    (Int.le_of_lt (Int.add_pos (show 0 < u^2 by bp) (by bp))) (by omega)
  have h8 := sq (Int.le_of_lt (show 0 < (i-1)*(u^2+(i-1)*g^2) from
      Int.mul_pos (by omega) (Int.add_pos (by bp) (by bp)))) h7
  apply Int.le_of_mul_le_mul_right _ h0
  calc
    _ ≤ y^2*(g*v+h*u)^2 := Int.mul_le_mul_of_nonneg_left (by omega) (nn y)
    _ = (y*(g*v+h*u))^2 := by grind
    _ = ((i-1)*(u^2+(i-1)*g^2))^2 := by rw [h6]
    _ ≤ (i*(2*u^2))^2 := h8
    _ = (4*i^2*u^2)*u^2 := by grind
    _ ≤ (4*i^2*u^2)*(1000*i*g^2) := Int.mul_le_mul_of_nonneg_left ub (Int.le_of_lt (by bp))
    _ = _ := by grind

theorem envelopes (hm : 3 ≤ m) (hm' : m ≤ 100)
    (hp : 10^120 ≤ p) (hi : p ≤ i) (hj : p ≤ j) (hi' : i ≤ 10^6*p) (hj' : j ≤ 10^6*p)
    (hr : i < r) (hr' : j < r) (rh : p^2 ≤ 10^20*r)
    (pb : 0 < b) (pc : 0 < c) (pd : 0 < d) (pe : 0 < e) (pf : 0 < f) (pg : 0 < g) (ph : 0 < h)
    (hb : b^2=m*i+1) (hc : c^2=m*j+1) (hd : d^2=m*r+1) (he : e^2=m*i*j+1) (hf : f^2=m*i*r+1)
    (hg : g^2=m*j*r+1) (hh : h^2=m*i*j*r+1) :
    let u := e*d+c*f
    let x := E i c d e f g h
    let y := F i c d e f g h
    0 < u ∧ p*g ≤ u*b ∧
    M (j*u^2-(4*m*i*j+2*i)*g^2) ≤ 10^36*g^2 ∧
    p*(u-2*b*g)^2 ≤ 10^16*g^2 ∧ y^2 ≤ 10^16*g^2 ∧
    2*u*g*x=(i-1)*(u^2-(i-1)*g^2)+y^2 := by
  intro u x y
  let v := e*f+i*c*d
  have pu : 0 < u := Int.add_pos (by bp) (by bp)
  have pv : 0 < v := Int.add_pos (by bp) (by bp)
  have hn : v^2-i*u^2=(i-1)^2 := by
    rw [show v^2-i*u^2=(e^2-i*c^2)*(f^2-i*d^2) by unfold v u;grind,he,hf,hc,hd]
    grind
  have hk : i*g^2-h^2=i-1 := by rw [hh,hg];grind
  obtain ⟨_,hx,_⟩ := CubeInterval.relations (by omega) pg ph pv pu hn hk
  obtain ⟨lb,hl,hu⟩ := b_bounds hm (by omega) (by omega) hr' pc pd pe pf pg hc hd he hf hg rfl rfl
  have hw := err hm hp hi hj hi' hj' hr hr' rh hg hl hu
  obtain ⟨hD,ub⟩ := extra hm hm' hp hi hj hi' hb pg pb pu lb hw
  have hy := boundF (y:=y) hm (by omega) pg ph pu pv hn hk rfl lb ub
  refine ⟨pu,?_,hw,hD,?_,hx⟩
  · have hmip := Int.mul_le_mul_of_nonneg_right hm (show 0 ≤ i by omega)
    have h1 := Int.mul_le_mul_of_nonneg_right (show p ≤ m*i by omega) (nn g)
    have h2 := Int.mul_le_mul (Int.le_trans h1 lb) (show p ≤ b^2 by omega) (show 0 ≤ p by omega) (nn _)
    change p*g^2*p ≤ u^2*b^2 at h2
    rw [show p*g^2*p=(p*g)*(p*g) by grind,show u^2*b^2=u*b*(u*b) by grind] at h2
    by_cases h : p*g ≤ u*b
    · exact h
    have h3 := Int.mul_lt_mul_of_pos_left (show u*b < p*g by omega) (show 0 < u*b by bp)
    have h4 := Int.mul_lt_mul_of_pos_right (show u*b < p*g by omega) (show 0 < p*g by bp)
    omega
  · have h1 := sq (show 0 ≤ i by omega) hi'
    rw [show (10^6*p)^2=10^12*p^2 by grind] at h1
    have h2 := Int.mul_le_mul hj (show p ≤ r by omega) (by omega) (by omega)
    rw [show p*p=p^2 by grind] at h2
    have h3 := Int.mul_le_mul_of_nonneg_right hm (Int.le_of_lt (show 0 < j*r by bp))
    rw [show m*(j*r)=m*j*r by grind] at h3
    have h4 : 0 < j*r := by bp
    omega

#print axioms envelopes
end SmallB
