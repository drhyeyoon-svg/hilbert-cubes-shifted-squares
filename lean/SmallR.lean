import SmallB

namespace SmallR
open CubeNorm CubeCongruence SmallRes SMag
set_option maxHeartbeats 1500000
local macro "rpos" : tactic => `(tactic| (repeat' first | assumption | apply Int.mul_pos | apply Int.pow_pos | omega))
variable {m p i j r b c d e f g h x y u v l n : Int}

def T (m i j : Int) := A m*j-B m*i
def S (m i j : Int) := (16*m^2-4*m)*i*j - T m i j
def R (m i j : Int) := (8*m+2)*i^2 + (32*m^2+16*m+8)*(i*j) + (8-32*m^2)*j^2

private theorem identity
    (hb : b^2=m*i+1) (hx : 2*u*g*x=(i-1)*(u^2-(i-1)*g^2)+y^2) :
    4*j*u*g*(4*m*j*L m i b x - b*T m i j) =
    (j*u^2-(4*m*i*j+2*i)*g^2)*(S m i j - 32*m^2*j*(i-1)) -
      (u-2*b*g)^2*j*S m i j - 32*m^2*j^2*y^2 + R m i j*g^2 := by
  have he : 4*j*u*g*(4*m*j*L m i b x-b*T m i j) =
      (u^2+4*b^2*g^2-(u-2*b*g)^2)*j*S m i j-32*m^2*j^2*(2*u*g*x) := by
    unfold L S
    grind
  rw [he,hx,hb]
  unfold S T R A B
  grind

private theorem estimates (hm : 3 ≤ m) (hm' : m ≤ 100) (hp : 10^120 ≤ p)
    (hi : p ≤ i) (hj : p ≤ j) (hi' : i ≤ 10^6*p) (hj' : j ≤ 10^6*p) :
    M (T m i j) ≤ 10^9*j ∧ M (S m i j) ≤ 10^12*(p*j) ∧
    M (S m i j - 32*m^2*j*(i-1)) ≤ 10^13*(p*j) ∧
    M (R m i j) ≤ 10^16*(p*j) := by
  have h1 := sq (show 0 ≤ m by omega) hm'
  have h2 := nn m
  have pi : 0 < i := by omega
  have pj : 0 < j := by omega
  have pp : 0 < p := by omega
  have ppj : 0 < p*j := by rpos
  have hi2 := sq (Int.le_of_lt pi) hi'
  rw [show (10^6*p)^2=10^12*p^2 by grind] at hi2
  have hj2 := Int.mul_le_mul_of_nonneg_right hj' (Int.le_of_lt pj)
  rw [show j*j=j^2 by grind,show 10^6*p*j=10^6*(p*j) by grind] at hj2
  have hij := Int.mul_le_mul_of_nonneg_right hi' (Int.le_of_lt pj)
  rw [show 10^6*p*j=10^6*(p*j) by grind] at hij
  have hpp := Int.mul_le_mul_of_nonneg_left hj (Int.le_of_lt pp)
  rw [show p*p=p^2 by grind] at hpp
  have hpj := Int.mul_le_mul_of_nonneg_right hp (Int.le_of_lt pj)
  obtain ⟨ha,ha',hb,hb'⟩ := AB hm hm'
  have ht : M (T m i j) ≤ 10^9*j := by
    have t := sub (mul (const (show 0 ≤ A m by omega) ha') (meq pj))
      (mul (const (show 0 ≤ B m by omega) hb') (meq pi))
    exact Int.le_trans t (by omega)
  have hs : M (S m i j) ≤ 10^12*(p*j) := by
    have h3 : M (16*m^2-4*m) ≤ 2*10^5 := by apply both <;> omega
    have t := sub (mul (mul h3 (meq pi)) (meq pj)) ht
    rw [show 2*10^5*i*j=(2*10^5)*(i*j) by grind] at t
    exact Int.le_trans t (by omega)
  refine ⟨ht,hs,?_,?_⟩
  · have h3 : M (32*m^2) ≤ 4*10^5 := by apply both <;> omega
    have h4 : M (i-1) ≤ i := by apply both <;> omega
    have t := sub hs (mul (mul h3 (meq pj)) h4)
    rw [show 4*10^5*j*i=(4*10^5)*(i*j) by grind] at t
    exact Int.le_trans t (by omega)
  · have h3 : M (8*m+2) ≤ 10^3 := by apply both <;> omega
    have h4 : M (32*m^2+16*m+8) ≤ 10^6 := by apply both <;> omega
    have h5 : M (8-32*m^2) ≤ 10^6 := by apply both <;> omega
    have t := add (add (mul h3 (mle (nn i))) (mul h4 (meq (Int.mul_pos pi pj)))) (mul h5 (mle (nn j)))
    exact Int.le_trans t (by omega)

private theorem near (hm : 3 ≤ m) (hm' : m ≤ 100) (hp : 10^120 ≤ p)
    (hi : p ≤ i) (hj : p ≤ j) (hi' : i ≤ 10^6*p) (hj' : j ≤ 10^6*p)
    (pg : 0 < g) (pu : 0 < u) (hb : b^2=m*i+1) (hl : p*g ≤ u*b)
    (he : M (j*u^2-(4*m*i*j+2*i)*g^2) ≤ 10^36*g^2)
    (hv : p*(u-2*b*g)^2 ≤ 10^16*g^2) (hy : y^2 ≤ 10^16*g^2)
    (hx : 2*u*g*x=(i-1)*(u^2-(i-1)*g^2)+y^2) :
    M (4*m*j*L m i b x-b*T m i j) ≤ 10^51*b := by
  obtain ⟨_,hS,hS',hR⟩ := estimates hm hm' hp hi hj hi' hj'
  have pp : 0 < p := by omega
  have pj : 0 < j := by omega
  have hu : 0 < 4*j*u*g := by rpos
  have h0 := sq (show 0 ≤ m by omega) hm'
  have h32 : M (32*m^2) ≤ 4*10^5 := const (by have := nn m;omega) (by omega)
  have h1 := add (sub (sub (mul he hS') (mul (mul (mle (nn (u-2*b*g))) (meq pj)) hS))
       (mul (mul h32 (mle (nn j))) (Int.le_trans (mle (nn y)) hy))) (mul hR (mle (nn g)))
  rw [← identity hb hx,Mmul,Mpos hu] at h1
  have p2 : 0 < j^2 := by rpos
  have p3 : 0 < p*j*g^2 := by rpos
  have h2 := Int.mul_le_mul_of_nonneg_right hv (Int.le_of_lt p2)
  have h3 := Int.mul_le_mul_of_nonneg_right hj' (Int.le_of_lt (show 0 < j*g^2 by rpos))
  rw [show j*(j*g^2)=j^2*g^2 by grind,show 10^6*p*(j*g^2)=10^6*(p*j*g^2) by grind] at h3
  rw [show 10^16*g^2*j^2=10^16*(j^2*g^2) by grind] at h2
  rw [show 10^36*g^2*(10^13*(p*j))=10^49*(p*j*g^2) by grind,
      show (u-2*b*g)^2*j*(10^12*(p*j))=10^12*(p*(u-2*b*g)^2*j^2) by grind,
      show 4*10^5*j^2*(10^16*g^2)=(4*10^21)*(j^2*g^2) by grind,
      show 10^16*(p*j)*g^2=10^16*(p*j*g^2) by grind] at h1
  have h4 := Int.mul_le_mul_of_nonneg_right hl (Int.le_of_lt (show 0 < j*g by rpos))
  rw [show p*g*(j*g)=p*j*g^2 by grind] at h4
  apply Int.le_of_mul_le_mul_left _ hu
  rw [show 4*j*u*g*(10^51*b)=4*10^51*(u*b*(j*g)) by grind]
  omega

private theorem conclude (hm : 3 ≤ m) (hm' : m ≤ 100) (hp : 10^120 ≤ p)
    (hi : p ≤ i) (hj : p ≤ j) (hi' : i ≤ 10^6*p) (hj' : j ≤ 10^6*p)
    (pb : 0 < b) (hb : b^2=m*i+1) (hl : l^2-16*m^2=i*n)
    (hv : M (4*m*j*l-b*T m i j) ≤ 10^51*b) :
    M (residue m i j n) ≤ 10^64*j := by
  let V := 4*m*j*l-b*T m i j
  obtain ⟨ht,_,_,_⟩ := estimates hm hm' hp hi hj hi' hj'
  have e : m*i*residue m i j n =
      (256*m^4*j^2-(T m i j)*(T m i j))-V*(V+2*b*T m i j) := by
    have h0 : V*(V+2*b*T m i j)=16*m^2*j^2*l^2-b^2*(T m i j)^2 := by
      unfold V
      grind
    rw [h0,hb,show l^2=i*n+16*m^2 by omega]
    unfold residue T
    grind
  have pi : 0 < i := by omega
  have pj : 0 < j := by omega
  have pmi : 0 < m*i := by rpos
  have pmij : 0 < m*i*j := by rpos
  have h1 := Int.mul_le_mul_of_nonneg_left hj (Int.le_of_lt pb)
  have h2 := Int.mul_le_mul_of_nonneg_left hp (Int.le_of_lt pb)
  rw [Int.mul_comm b (10^120)] at h2
  have h3 : M (V+2*b*T m i j) ≤ 10^10*(b*j) := by
    have t := add hv (mul (meq (show 0 < 2*b by omega)) ht)
    rw [show 2*b*(10^9*j)=(2*10^9)*(b*j) by grind] at t
    exact Int.le_trans t (by omega)
  have h4 := sq (show 0 ≤ m by omega) hm'
  have h5 := sq (nn m) h4
  rw [show (m^2)^2=m^4 by grind] at h5
  have h6 : M (256*m^4) ≤ 10^11 := const (Int.le_of_lt (by rpos)) (by omega)
  have h7 := sub (sub (mul h6 (mle (nn j))) (mul ht ht)) (mul hv h3)
  rw [←e, Mmul, Mpos pmi, show 10^9*j*(10^9*j)=10^18*j^2 by grind,
      show 10^51*b*(10^10*(b*j))=10^61*(b^2*j) by grind] at h7
  have h8 := Int.mul_le_mul_of_nonneg_right hm (Int.le_of_lt pi)
  have h9 := Int.mul_le_mul_of_nonneg_right (show b^2 ≤ 2*(m*i) by omega) (Int.le_of_lt pj)
  rw [show 2*(m*i)*j = 2*(m*i*j) by grind] at h9
  have h10 := Int.mul_le_mul_of_nonneg_right (show j ≤ 10^6*(m*i) by omega) (Int.le_of_lt pj)
  rw [show j*j=j^2 by grind,show 10^6*(m*i)*j=10^6*(m*i*j) by grind] at h10
  apply Int.le_of_mul_le_mul_left _ pmi
  rw [show m*i*(10^64*j)=10^64*(m*i*j) by grind]
  omega

theorem bound (hm : 3 ≤ m) (hm' : m ≤ 100)
    (hp : 10^120 ≤ p) (hi : p ≤ i) (hj : p ≤ j) (hi' : i ≤ 10^6*p) (hj' : j ≤ 10^6*p)
    (hr : i < r) (hr' : j < r) (rh : p^2 ≤ 10^20*r)
    (pb : 0 < b) (pc : 0 < c) (pd : 0 < d) (pe : 0 < e) (pf : 0 < f) (pg : 0 < g) (ph : 0 < h)
    (hb : b^2=m*i+1) (hc : c^2=m*j+1) (hd : d^2=m*r+1) (he : e^2=m*i*j+1) (hf : f^2=m*i*r+1)
    (hg : g^2=m*j*r+1) (hh : h^2=m*i*j*r+1) :
    M (residue m i j (N m i b (E i c d e f g h))) ≤ 10^64*j := by
  obtain ⟨pu,hl,hδ,hv,hy,hx⟩ := SmallB.envelopes hm hm' hp hi hj hi' hj' hr hr' rh
    pb pc pd pe pf pg ph hb hc hd he hf hg hh
  have hn := norm hc hd he hf hg hh
  have hnorm := expand hb hn
  rw [←exact_N (by omega) hb hn] at hnorm
  exact conclude hm hm' hp hi hj hi' hj' pb hb hnorm (near hm hm' hp hi hj hi' hj' pg pu hb hl hδ hv hy hx)

#print axioms bound
end SmallR
