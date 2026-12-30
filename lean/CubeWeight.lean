import CubeMono
import CubeRatio

/-!
# Scaled monomial weights

All exponents stay under 64 in a legal entry. The upper bound is
a comparison after clearing denominators. Increasing the multi-index by
a vertex vector divides the weight exactly by four times that vertex.
-/
namespace Cert
set_option maxHeartbeats 1800000

def prod4 (m p q r a b c d : Nat) := m^a*p^b*q^c*r^d

def scale (m p q r M : Nat) := M*prod4 m p q r 64 64 64 64

def weight (m p q r M F a b c d : Nat) :=
  CubeRatio.T M F * 4^(64-a) * prod4 m p q r (64-a) (64-b) (64-c) (64-d)

variable {m p q r M F a b c d i j k l H : Nat}

theorem prod4_add (m p q r a b c d e f g h : Nat) :
    prod4 m p q r a b c d * prod4 m p q r e f g h =
      prod4 m p q r (a+e) (b+f) (c+g) (d+h) := by
  unfold prod4
  simp only [Nat.pow_add]
  ac_rfl

private theorem unsquare {x y : Nat} (hs : x^2 ≤ y^2) : x ≤ y := by
  by_cases h : x ≤ y
  · exact h
  have h' := Nat.pow_le_pow_left (show y+1 ≤ x by omega) 2
  rw [show (y+1)^2=y^2+2*y+1 by grind] at h'
  omega

private theorem plain_bound (region : CubeNatural.Region m p q r)
    (hF : F ≤ m^20*p^5*q^5*r^4*(2^l)^2)
    (ok : CubeMono.check a b c d H = true) :
    2^95 * CubeRatio.T M F ≤ M * (H*prod4 m p q r a b c d * 2^l) := by
  have hm := CubeMono.sound region ok
  have ht := CubeRatio.lower M F
  apply unsquare
  calc
    _ = ((CubeRatio.T M F)^2) * (2^95)^2 := by
      rw [Nat.mul_pow,Nat.mul_comm]
    _ ≤ (m^20*p^5*q^5*r^4*(2^l)^2*M^2) * (2^95)^2 :=
      Nat.mul_le_mul_right _ (Nat.le_trans ht (Nat.mul_le_mul_right _ hF))
    _ = (m^20*p^5*q^5*r^4*(2^95)^2) * ((2^l)^2*M^2) := by ac_rfl
    _ ≤ (H^2*(m^a*p^b*q^c*r^d)^2)*((2^l)^2*M^2) :=
      Nat.mul_le_mul_right _ hm
    _ = _ := by
      rw [Nat.mul_pow M, Nat.mul_pow (H * _), Nat.mul_pow H]
      unfold prod4
      ac_rfl

theorem weight_le (region : CubeNatural.Region m p q r)
    (hF : F ≤ m^20*p^5*q^5*r^4*(2^l)^2)
    (ha : a ≤ 64) (hb : b ≤ 64) (hc : c ≤ 64) (hd : d ≤ 64)
    (ok : CubeMono.check a b c d H = true) :
    2^95 * weight m p q r M F a b c d ≤ scale m p q r M * (H*4^(64-a)*2^l) := by
  let P := prod4 m p q r (64-a) (64-b) (64-c) (64-d)
  have h := plain_bound (M:=M) region hF ok
  have hp : prod4 m p q r a b c d * P = prod4 m p q r 64 64 64 64 := by
    unfold P
    rw [prod4_add, Nat.add_sub_of_le ha, Nat.add_sub_of_le hb,
      Nat.add_sub_of_le hc, Nat.add_sub_of_le hd]
  unfold weight scale
  calc
    _ = (2^95 * CubeRatio.T M F) * (4^(64-a)*P) := by unfold P; ac_rfl
    _ ≤ _ := Nat.mul_le_mul_right (4^(64-a)*P) h
    _ = _ := by rw [← hp]; ac_rfl

theorem weight_step
    (ha : a+1 ≤ 64) (hb : b+i ≤ 64) (hc : c+j ≤ 64) (hd : d+k ≤ 64) :
    weight m p q r M F a b c d =
      (4*(m*p^i*q^j*r^k)) * weight m p q r M F (a+1) (b+i) (c+j) (d+k) := by
  have h1 : 4^(64-a) = 4 * 4^(64-(a+1)) := by
    rw [show 64-a=1+(64-(a+1)) by omega, Nat.pow_add,Nat.pow_one]
  have h2 :
      prod4 m p q r (64-a) (64-b) (64-c) (64-d) =
      (m*p^i*q^j*r^k) * prod4 m p q r (64-(a+1)) (64-(b+i)) (64-(c+j)) (64-(d+k)) := by
    rw [show m*p^i*q^j*r^k = prod4 m p q r 1 i j k by simp [prod4],prod4_add,
      show 1+(64-(a+1))=64-a by omega, show i+(64-(b+i))=64-b by omega,
      show j+(64-(c+j))=64-c by omega, show k+(64-(d+k))=64-d by omega]
  unfold weight
  rw [h1,h2]
  ac_rfl

#print axioms weight_le
#print axioms weight_step

end Cert
