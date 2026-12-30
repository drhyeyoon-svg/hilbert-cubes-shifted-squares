import CertBox

namespace Cert.Box

set_option maxHeartbeats 1500000
set_option maxRecDepth 6000

variable (B : Box)

private def digit (s k : Nat) := s/16^k%16

private theorem digit_add {s n : Nat} (hs : s < 16^n) (k : Nat) :
    digit (s+16^n) k = digit s k + digit (16^n) k := by
  unfold digit
  have hpos : 0 < 16^k := Nat.pow_pos (by decide)
  by_cases h : k < n
  · have hpow : 16^n = 16^k * (16 * 16^(n-k-1)) := by
      calc
        _ = 16^(k+(1+(n-k-1))) := by congr 1; omega
        _ = _ := by rw [Nat.pow_add, Nat.pow_add, Nat.pow_one]
    have hdiv : 16^n / 16^k = 16 * 16^(n-k-1) := by
      rw [hpow, Nat.mul_div_cancel_left _ hpos]
    rw [hdiv, hpow, Nat.add_mul_div_left _ _ hpos, Nat.add_mul_mod_self_left,
      Nat.mul_mod_right, Nat.add_zero]
  · by_cases he : n = k
    · subst k
      rw [Nat.add_div_right _ hpos, Nat.div_eq_of_lt hs, Nat.div_self hpos]
    · have hpow := Nat.pow_le_pow_right (show 0 < 16 by decide) (show n+1 ≤ k by omega)
      rw [Nat.pow_succ] at hpow
      have h1 : s+16^n < 16^k := by omega
      rw [Nat.div_eq_of_lt h1, Nat.div_eq_of_lt (show s < 16^k by omega),
        Nat.div_eq_of_lt (show 16^n < 16^k by omega)]

private theorem rt_digits (s : Nat) :
    B.rt s =
    B.a^digit s 0 * B.d^digit s 1 * B.c^digit s 2 * B.g^digit s 3 *
    B.b^digit s 4 * B.f^digit s 5 * B.e^digit s 6 * B.h^digit s 7 := by
  unfold rt roots digit
  simp only [Nat.reducePow,Nat.div_one]

private theorem rt_add {s n : Nat} (hs : s < 16^n) :
    B.rt (s+16^n) = B.rt s * B.rt (16^n) := by
  simp only [rt_digits,digit_add hs,Int.pow_add]
  ac_rfl

private theorem rt_one {n : Nat} (hn : n ≤ 7) :
    (B.rt (16^n)).natAbs^2 = B.X n + 1 := by
  have sq : B.rt (16^n)^2 = (↑(B.X n):Int)+1 := by
    have ix : n=0 ∨ n=1 ∨ n=2 ∨ n=3 ∨ n=4 ∨ n=5 ∨ n=6 ∨ n=7 := by omega
    rcases ix with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;>
      simp [rt,roots,X,I,J,K,Int.pow_one,B.ha,B.hb,B.hc,B.hd,B.he,B.hf,B.hg,B.hh]
  have h : B.rt (16^n)^2 = (↑(B.X n + 1):Int) := by simpa using sq
  rw [← Int.natAbs_pow,h, Int.natAbs_natCast]

private theorem rad_ratio {s : Frame} {n : Nat}
    (ha : 1 ≤ s.a) (hb : I n ≤ s.b) (hc : J n ≤ s.c) (hd : K n ≤ s.d)
    (hn : n ≤ 7) (hm : s.mask < 16^n) :
    B.X n * B.F (down s n) = (B.X n+1)*B.F s := by
  have hp : B.X n * prod4 B.m B.p B.q B.r (s.a-1) (s.b-I n) (s.c-J n) (s.d-K n) =
      prod4 B.m B.p B.q B.r s.a s.b s.c s.d := by
    have hX : B.X n = prod4 B.m B.p B.q B.r 1 (I n) (J n) (K n) := by
      unfold X prod4
      rw [Nat.pow_one]
    rw [hX,prod4_add,Nat.add_sub_of_le ha,Nat.add_sub_of_le hb,
      Nat.add_sub_of_le hc,Nat.add_sub_of_le hd]
  simp only [F,down]
  rw [← Nat.mul_assoc,hp,B.rt_add hm,Int.natAbs_mul,Nat.mul_pow,B.rt_one hn]
  ac_rfl

private theorem fit_step {s : Frame} {n : Nat} (hs : B.fits s)
    (h : B.X n * B.F (down s n) = (B.X n+1)*B.F s) : B.fits (down s n) := by
  have pos := B.posX n
  have h1 : B.F (down s n) ≤ 2 * B.F s := by
    apply Nat.le_of_mul_le_mul_left _ pos
    rw [h,← Nat.mul_assoc]
    exact Nat.mul_le_mul_right _ (by omega)
  unfold fits at *
  simp only [down,Nat.pow_succ 2 s.l,Nat.mul_pow,Nat.reducePow]
  calc
    _ ≤ 2 * B.F s := h1
    _ ≤ 4 * (B.base * (2^s.l)^2) := Nat.mul_le_mul (by decide) hs
    _ = _ := by ac_rfl

private theorem fits_le {s : Frame} (hs : B.fits s) (hl : s.l ≤ 8) :
    B.F s ≤ B.base * 2^16 := by
  unfold fits at hs
  apply Nat.le_trans hs
  apply Nat.mul_le_mul_left
  rw [← Nat.pow_mul]
  exact Nat.pow_le_pow_right (by decide) (by omega)

theorem descend {s : Frame} {n : Nat} (hs : B.fits s) (h : splitOK s n = true) :
    B.fits (down s n) ∧ B.X n * B.F (down s n) = (B.X n+1)*B.F s ∧
      (4*B.X n)^100*(B.F (down s n)+B.F s+2)^4 < B.M := by
  simp only [splitOK,Bool.and_eq_true,Nat.ble_eq] at h
  rcases h with ⟨⟨⟨⟨⟨⟨ha,hb⟩,hc⟩,hd⟩,hn⟩,hm⟩,hl⟩
  have hp : 0 < 16^n := Nat.pow_pos (by decide)
  have rel := B.rad_ratio ha hb hc hd hn (by omega)
  have ht := B.fit_step hs rel
  refine ⟨ht,rel,Nat.lt_succ_of_le ?_⟩
  apply Nat.mul_le_mul
  · exact Nat.pow_le_pow_left (Nat.mul_le_mul_left _ (B.leX n)) _
  · have h0 := B.fits_le hs (by omega)
    have h1 := B.fits_le ht (by unfold down; simp only; omega)
    exact Nat.pow_le_pow_left (Nat.add_le_add_right (Nat.add_le_add h1 h0) _) _

#print axioms descend

end Cert.Box
