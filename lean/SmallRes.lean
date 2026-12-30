import SmallMag
namespace SmallRes
open SMag
set_option maxHeartbeats 1200000
local macro "rp" : tactic => `(tactic| (repeat' first | assumption | apply Int.mul_pos | apply Int.pow_pos | omega))
variable {m p q a b c d F G X Y : Int}

private theorem nz (ha : ∃ k : Int, a=2*k+1) (hb : ∃ k : Int, b=2*k)
    (hc : ∃ k : Int, c=2*k) :
    1 ≤ M ((a^2-b*d)^2 - (c*(a-d))*(c*(a-b))) := by
  obtain ⟨u,hu⟩ := ha
  obtain ⟨v,hv⟩ := hb
  obtain ⟨w,hw⟩ := hc
  let k := 2*u^2+2*u-v*d
  have e : a^2-b*d = 2*k+1 := by unfold k;rw [hu,hv];grind
  have e2 : (a^2-b*d)^2 - (c*(a-d))*(c*(a-b)) =
      4*(k^2+k-w^2*(a-d)*(a-b))+1 := by rw [e,hw];grind
  rw [e2]
  unfold M
  omega

private theorem constant_bound
    (hp : 10^120 ≤ p) (hq : p ≤ q) (hq' : q ≤ 10^6*p)
    (ha : M a ≤ 10^6) (hc : M c ≤ 10^9)
    (hf : M F ≤ 10^64*q) (hg : M G ≤ 10^64*p)
    (ef : F=a*p^2+c*p*q+b*q^2) (eg : G=d*p^2+c*p*q+a*q^2) :
    M b ≤ 10^10 ∧ M d ≤ 10^19 := by
  have pp : 0 < p := by omega
  have pq : 0 < q := by omega
  have pp2 : 0 < p^2 := by rp
  have pq2 : 0 < q^2 := by rp
  have pq3 := sq (Int.le_of_lt pp) hq
  have ha1 := mul ha (meq pp2)
  have ha2 := mul ha (meq pq2)
  have hc1 := mul (mul hc (meq pp)) (meq pq)
  rw [show 10^9*p*q=10^9*(p*q) by grind] at hc1
  have hq2 := Int.mul_le_mul_of_nonneg_right hq (Int.le_of_lt pq)
  rw [show q*q=q^2 by grind] at hq2
  have hp1 := Int.mul_le_mul_of_nonneg_left hq' (Int.le_of_lt pp)
  rw [show p*(10^6*p)=10^6*p^2 by grind] at hp1
  have hp2 := sq (Int.le_of_lt pq) hq'
  rw [show (10^6*p)^2=10^12*p^2 by grind] at hp2
  have hp3 := Int.mul_le_mul_of_nonneg_right hp (Int.le_of_lt pp)
  rw [show p*p=p^2 by grind] at hp3
  have hq3 := Int.mul_le_mul_of_nonneg_right (show 10^120 ≤ q by omega) (Int.le_of_lt pq)
  rw [show q*q=q^2 by grind] at hq3
  constructor
  · have h := sub (sub hf ha1) hc1
    rw [show F-a*p^2-c*p*q=b*q^2 by omega,Mmul,Mpos pq2] at h
    exact Int.le_of_mul_le_mul_right (show M b*q^2 ≤ 10^10*q^2 by omega) pq2
  · have h := sub (sub hg ha2) hc1
    rw [show G-a*q^2-c*p*q=d*p^2 by omega,Mmul,Mpos pp2] at h
    exact Int.le_of_mul_le_mul_right (show M d*p^2 ≤ 10^19*p^2 by omega) pp2

private theorem ell (hp : 10^120 ≤ p) (hq : p ≤ q) (hq' : q ≤ 10^6*p)
    (ha : M a ≤ 10^6) (hc : M c ≤ 10^9)
    (hf : M F ≤ 10^64*q) (hg : M G ≤ 10^64*p)
    (ef : F=a*p^2+c*p*q+b*q^2) (eg : G=d*p^2+c*p*q+a*q^2)
    (oa : ∃ k : Int, a=2*k+1) (ob : ∃ k : Int, b=2*k) (oc : ∃ k : Int, c=2*k) :
    False := by
  have pp : 0 < p := by omega
  have pq : 0 < q := by omega
  have ppq : 0 < p*q := by rp
  obtain ⟨hb,hd⟩ := constant_bound hp hq hq' ha hc hf hg ef eg
  let U := a^2-b*d
  let V := c*(a-b)
  let W := c*(a-d)
  let R := U^2 - W*V
  have hR : 1 ≤ M R := nz oa ob oc
  have hU : M U ≤ 10^30 := by
    have h := sub (mul ha ha) (mul hb hd)
    rw [show a*a=a^2 by grind] at h
    exact Int.le_trans h (by decide)
  have hW : M W ≤ 10^29 := Int.le_trans (mul hc (sub ha hd)) (by decide)
  have h1 : M (a*G-d*F) ≤ 10^84*q := by
    have h := sub (mul ha hg) (mul hd hf)
    omega
  have h2 : M (b*G-a*F) ≤ 10^75*q := by
    have h := sub (mul hb hg) (mul ha hf)
    omega
  have hJ := add (mul (mul hU (meq pp)) h1) (mul (mul hW (meq pq)) h2)
  have e : U*p*(a*G-d*F)+W*q*(b*G-a*F) = p*q*q*R := by
    rw [ef,eg]
    unfold R U W V
    grind
  rw [e,Mmul,Mpos (show 0 < p*q*q by rp),show 10^30*p*(10^84*q)=10^114*(p*q) by grind,
    show 10^29*q*(10^75*q)=10^104*(q*q) by grind] at hJ
  have h0 := Int.mul_le_mul_of_nonneg_left hR (Int.le_of_lt (show 0 < p*q*q by rp))
  rw [Int.mul_one] at h0
  have h3 := Int.mul_le_mul_of_nonneg_right hq' (Int.le_of_lt pq)
  rw [show 10^6*p*q=10^6*(p*q) by grind] at h3
  have h4 := Int.mul_le_mul_of_nonneg_left (show 10^120 ≤ q by omega) (Int.le_of_lt ppq)
  rw [Int.mul_comm (p*q) (10^120)] at h4
  omega

def A (m : Int) := 16*m^2-2
def B (m : Int) := 4*m+1
def residue (m i j x : Int) := (A m*j-B m*i)^2-16*m*x*j^2

theorem AB (hm : 3 ≤ m) (hm' : m ≤ 100) : 1 ≤ A m ∧ A m ≤ 160000 ∧ 1 ≤ B m ∧ B m ≤ 401 := by
  have t := sq (show (0:Int) ≤ 3 by decide) hm
  have w := sq (show 0 ≤ m by omega) hm'
  unfold A B
  omega

theorem resultant (hm : 3 ≤ m) (hm' : m ≤ 100) (hp : 10^120 ≤ p) (hq : p ≤ q) (hq' : q ≤ 10^6*p)
    (hf : M (residue m p q X) ≤ 10^64*q) (hg : M (residue m q p Y) ≤ 10^64*p) :
    False := by
  obtain ⟨a1,a2,b1,b2⟩ := AB hm hm'
  have hA : M (A m) ≤ 160000 := by rw [Mpos (by omega)];omega
  have hB : M (B m) ≤ 401 := by rw [Mpos (by omega)];omega
  let a := B m*B m
  let b := A m^2-16*m*X
  let c := -(2*A m*B m)
  let d := A m^2-16*m*Y
  have ha : M a ≤ 10^6 := Int.le_trans (mul hB hB) (by decide)
  have hc : M c ≤ 10^9 := by
    have t := mul (mul (show M (-2) ≤ 2 by decide) hA) hB
    rw [show (-2)*A m*B m=c by unfold c;grind] at t
    exact Int.le_trans t (by decide)
  apply ell (b:=b) (d:=d) hp hq hq' ha hc hf hg
  · unfold residue a b c
    grind
  · unfold residue a c d
    grind
  · refine ⟨8*m^2+4*m,?_⟩;unfold a B;grind
  · refine ⟨2*(8*m^2-1)^2-8*m*X,?_⟩;unfold b A;grind
  · refine ⟨-(A m*B m),?_⟩;unfold c;grind

#print axioms resultant
end SmallRes
