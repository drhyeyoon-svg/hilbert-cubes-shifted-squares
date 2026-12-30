import CubeEnvelope
/-!
# Certified upper bounds for the monomials in the square-root expansion

For each nonnegative index tuple (a,b,c,d), `check` verifies a proposed
upper bound H/2^95 for the positive square root of
(m^20 p^5 q^5 r^4)/(m^a p^b q^c r^d)^2. We work entirely in Nat by cross
multiplication, using the endpoint estimates in CubeEnvelope.
-/
namespace CubeMono
open CubeNatural
set_option maxHeartbeats 1600000

/-- Check one bound after isolating the powers of the base m. -/
def test (a H n k e A t B f : Nat) : Bool :=
  let lo := 20+2*k+f*e
  let hi := 2*a+t*n
  Nat.ble lo hi &&
    Nat.ble ((2^95)^2 * 17^k * B^e) (H^2 * A^n * 100^(hi-lo))

/-- n is the magnitude of the nonpositive s exponent, k the positive
part of the w exponent. The last coordinate selects z or its inverse. -/
def check (a b c d H : Nat) : Bool :=
  let j := 2*b+2*c+4*d
  let n := j-18
  let k := 9-(2*c+2*d)
  Nat.ble 18 j &&
    (if Nat.ble (2*d) 4 then test a H n k (4-2*d) 56 4 100 1
     else test a H n k (2*d-4) 56 4 1024 0 &&
       test a H n k (2*d-4) 400 6 17 4)

variable {m p q r a b c d H n k l u v A B t f : Nat}

private theorem lift_bound (hm : 100 ≤ m)
    (hc : test a H n k (u+v) A t B f = true) :
    m^20 * (2^95)^2 * ((17^k * B^(u+v)) * m^(2*k+f*(u+v))) ≤
    H^2 * m^(2*a) * (A^n * m^(t*n)) := by
  unfold test at hc
  simp only [Bool.and_eq_true, Nat.ble_eq] at hc
  obtain ⟨h1,h2⟩ := hc
  let lo := 20+2*k+f*(u+v)
  let hi := 2*a+t*n
  have h3 := Nat.pow_le_pow_left hm (hi-lo)
  have h4 := Nat.mul_le_mul_right (m^lo)
    (Nat.le_trans h2 (Nat.mul_le_mul_left _ h3))
  change ((2^95)^2 * 17^k * B^(u+v)) * m^lo ≤
    H^2 * A^n * m^(hi-lo) * m^lo at h4
  rw [Nat.mul_assoc (H^2 * A^n), ← Nat.pow_add, Nat.sub_add_cancel h1] at h4
  change ((2^95)^2 * 17^k * B^(u+v)) * m^(20+2*k+f*(u+v)) ≤
    H^2 * A^n * m^(2*a+t*n) at h4
  rw [Nat.pow_add m (20+2*k), Nat.pow_add m 20, Nat.pow_add m (2*a)] at h4
  rw [Nat.pow_add m (2*k)]
  calc
    _ = ((2^95)^2 * 17^k * B^(u+v)) *
    (m^20 * m^(2*k) * m^(f*(u+v))) := by ac_rfl
    _ ≤ _ := h4
    _ = _ := by ac_rfl

private theorem align (hn : 18+n=2*b+2*c+4*d)
    (hk : k+(2*c+2*d)=9+l)
    (he : 4+v=2*d+u) :
    (p^5*q^5*r^4) * (p^n*(p*q)^u*r^v * (p^k*q^l)) =
    (p^(2*b)*q^(2*c)*r^(2*d)) * ((p*q)^v*r^u * (q^k*p^l)) := by
  calc
    _ = p^(5+n+u+k) * q^(5+u+l) * r^(4+v) := by
      simp only [Nat.pow_add, Nat.mul_pow]
      ac_rfl
    _ = p^(2*b+v+l) * q^(2*c+v+k) * r^(2*d+u) := by
      rw [show 5+n+u+k=2*b+v+l by omega, show 5+u+l=2*c+v+k by omega, he]
    _ = _ := by
      simp only [Nat.pow_add, Nat.mul_pow]
      ac_rfl

private theorem ratio (hp : p < q) (hq : q < 17*m^2*p)
    (k l : Nat) :
    q^k*p^l ≤ (17^k*m^(2*k))*(p^k*q^l) := by
  have z := Nat.mul_le_mul (Nat.pow_le_pow_left (Nat.le_of_lt hq) k)
    (Nat.pow_le_pow_left (Nat.le_of_lt hp) l)
  rw [Nat.mul_pow, Nat.mul_pow, ← Nat.pow_mul, Nat.mul_assoc] at z
  exact z

private theorem combine {M T X Y F G W S : Nat}
    (ht : T*Y=S*X) (hX : 0 < X) (hF : 0 < F)
    (hg : F*X ≤ G*Y) (hw : M*G ≤ W*F) : M*T ≤ W*S := by
  apply Nat.le_of_mul_le_mul_right _ (Nat.mul_pos hF hX)
  calc
    _ = M*T*(F*X) := rfl
    _ ≤ M*T*(G*Y) := Nat.mul_le_mul_left _ hg
    _ = M*G*(T*Y) := by ac_rfl
    _ = M*G*(S*X) := by rw [ht]
    _ ≤ W*F*(S*X) := Nat.mul_le_mul_right _ hw
    _ = _ := by ac_rfl

private theorem by_test (region : Region m p q r)
    (hn : 18+n=2*b+2*c+4*d)
    (hk : k+(2*c+2*d)=9+l)
    (he : 4+v=2*d+u)
    (hA : 0 < A)
    (hc : test a H n k (u+v) A t B f = true)
    (hz : (A*m^t)^n * ((p*q)^v*r^u) ≤
          (B*m^f)^(u+v) * (p^n*(p*q)^u*r^v)) :
    (m^20*p^5*q^5*r^4) * (2^95)^2 ≤ H^2*(m^a*p^b*q^c*r^d)^2 := by
  obtain ⟨hm,hp,hpq,hqr,hq,_⟩ := region
  have pm : 0 < m := by omega
  have pp : 0 < p := by omega
  have pq : 0 < q := by omega
  have pr : 0 < r := by omega
  have rel := ratio hpq hq k l
  have hz' := Nat.mul_le_mul hz rel
  rw [Nat.mul_pow A, Nat.mul_pow B, ← Nat.pow_mul m t, ← Nat.pow_mul m f] at hz'
  have hg :
      (A^n*m^(t*n)) * ((p*q)^v*r^u * (q^k*p^l)) ≤
      (17^k * B^(u+v) * m^(2*k+f*(u+v))) * (p^n*(p*q)^u*r^v * (p^k*q^l)) := by
    rw [Nat.pow_add m (2*k)]
    rw [← Nat.mul_assoc (A^n*m^(t*n))]
    exact Nat.le_trans hz' (Nat.le_of_eq (by ac_rfl))
  have hX : 0 < (p*q)^v*r^u * (q^k*p^l) := by
    repeat' first | assumption | apply Nat.mul_pos | apply Nat.pow_pos
  have hF : 0 < A^n*m^(t*n) := Nat.mul_pos (Nat.pow_pos hA) (Nat.pow_pos pm)
  have h := combine (align hn hk he) hX hF hg (lift_bound hm hc)
  calc
    _ = m^20*(2^95)^2*(p^5*q^5*r^4) := by ac_rfl
    _ ≤ _ := h
    _ = _ := by
      rw [Nat.mul_pow, Nat.mul_pow, Nat.mul_pow]
      rw [Nat.mul_comm 2 a,Nat.mul_comm 2 b,Nat.mul_comm 2 c,Nat.mul_comm 2 d]
      rw [Nat.pow_mul m a, Nat.pow_mul p b, Nat.pow_mul q c, Nat.pow_mul r d]
      ac_rfl

theorem sound (region : Region m p q r) (hc : check a b c d H = true) :
    (m^20*p^5*q^5*r^4) * (2^95)^2 ≤ H^2*(m^a*p^b*q^c*r^d)^2 := by
  let n := 2*b+2*c+4*d-18
  let k := 9-(2*c+2*d)
  let l := (2*c+2*d)-9
  have hk : k+(2*c+2*d)=9+l := by omega
  unfold check at hc
  simp only [Bool.and_eq_true, Nat.ble_eq] at hc
  obtain ⟨hj,hc⟩ := hc
  have hn : 18+n=2*b+2*c+4*d := by omega
  by_cases hd : 2*d ≤ 4
  · rw [if_pos hd] at hc
    let u := 4-2*d
    apply by_test (u:=u) (v:=0) (A:=56) (B:=100) (t:=4) (f:=1)
      region hn hk (by omega) (by decide) hc
    have h := CubeEnvelope.inverse_z region n u
    simp only [Nat.pow_zero,Nat.pow_one,Nat.mul_one,Nat.one_mul,Nat.add_zero]
    rw [Nat.mul_pow (100*m)] at h
    exact Nat.le_trans h (Nat.le_of_eq (by ac_rfl))
  rw [if_neg hd,Bool.and_eq_true] at hc
  let v := 2*d-4
  have he : 4+v=2*d+0 := by omega
  rcases CubeEnvelope.endpoints region n v with h|h
  · apply by_test (u:=0) (v:=v) (A:=56) (B:=1024) (t:=4) (f:=0)
      region hn hk he (by decide) (by simpa only [Nat.zero_add] using hc.1)
    simp only [Nat.pow_zero,Nat.mul_one,Nat.zero_add]
    rw [Nat.mul_pow 1024] at h
    exact Nat.le_trans h (Nat.le_of_eq (by ac_rfl))
  · apply by_test (u:=0) (v:=v) (A:=400) (B:=17) (t:=6) (f:=4)
      region hn hk he (by decide) (by simpa only [Nat.zero_add] using hc.2)
    simp only [Nat.pow_zero,Nat.mul_one,Nat.zero_add]
    rw [Nat.mul_pow (17*m^4),show 400*m^2*m^4=400*m^6 by grind] at h
    exact Nat.le_trans h (Nat.le_of_eq (by ac_rfl))

#print axioms sound
end CubeMono
