import CertBox

/-!
# Recovering the exact polynomial at the leaves

The initialization test pairs each encoded monomial with a weight whose
radicand is a perfect square. Complementing the exponents gives a common
integer factor independent of both the leaf and its term.
-/

namespace Cert.Box
set_option maxHeartbeats 1800000
set_option maxRecDepth 6000

private theorem weight_origin (m p q r M t u v w z a b c d A B C D : Nat)
    (ha : 2*(u+a) = A) (hb : 2*(v+b) = B) (hc : 2*(w+c) = C) (hd : 2*(z+d) = D)
    (h1 : a ≤ 64) (h2 : b ≤ 64) (h3 : c ≤ 64) (h4 : d ≤ 64) :
    4^a * weight m p q r M (prod4 m p q r A B C D * t^2) a b c d =
    scale m p q r M * 4^64 * (prod4 m p q r u v w z * t) := by
  have sq : prod4 m p q r A B C D * t^2 =
      (prod4 m p q r (u+a) (v+b) (w+c) (z+d) * t)^2 := by
    rw [Nat.mul_pow,Nat.pow_two (prod4 _ _ _ _ _ _ _ _),prod4_add,
      ← Nat.two_mul, ← Nat.two_mul, ← Nat.two_mul, ← Nat.two_mul,
      ha,hb,hc,hd]
  have comp : prod4 m p q r a b c d * prod4 m p q r (64-a) (64-b) (64-c) (64-d) =
      prod4 m p q r 64 64 64 64 := by
    rw [prod4_add,Nat.add_sub_of_le h1,Nat.add_sub_of_le h2,Nat.add_sub_of_le h3,Nat.add_sub_of_le h4]
  have pow : 4^a * 4^(64-a) = 4^64 := by rw [← Nat.pow_add, Nat.add_sub_of_le h1]
  unfold weight scale
  rw [CubeRatio.exact_of_sq M sq, ← prod4_add, ← comp, ← pow]
  ac_rfl

private theorem atom_origin (B : Box) (s : Frame) (j z : Nat)
    (ha : 2*(z%16+digits j) = s.a) (hb : 2*(z/16%16+b1 j) = s.b)
    (hc : 2*(z/256%16+b2 j) = s.c) (hd : 2*(z/4096%16+b3 j) = s.d)
    (hz : z/65536 = s.mask) :
    (4:Int)^digits j * B.atF s j = (B.S:Int)*4^64 * B.atR z := by
  have e := weight_origin B.m B.p B.q B.r B.M (B.rt s.mask).natAbs
    _ _ _ _ _ _ _ _ _ _ _ _ ha hb hc hd
    (by unfold digits; omega) (by unfold b1; omega) (by unfold b2; omega) (by unfold b3; omega)
  have h := congrArg (fun x : Nat => (x:Int)) e
  have t := Int.natAbs_of_nonneg (Int.le_of_lt (B.posRt s.mask))
  simp only [Int.natCast_mul,Int.natCast_pow,t] at h
  unfold atR raw
  rw [hz]
  simp only [prod4,Int.natCast_mul,Int.natCast_pow] at h
  exact h

theorem origin (B : Box) (s : Frame) (t : Tree) (h : initOK s t = true) :
    eval (B.atF s) (terms t []) = (B.S : Int)*4^64 * eval B.atR (original s t) := by
  induction t with
  | empty => simp [terms,original,eval]
  | pair l r il ir =>
    simp only [initOK,Bool.and_eq_true] at h
    rw [terms,terms_eq _ l (terms r []),original,merge_eq,il h.1,ir h.2,Int.mul_add]
  | unit j v k H =>
    simp only [initOK,Bool.and_eq_true,beq_iff_eq] at h
    obtain ⟨⟨⟨⟨⟨ha,hb⟩,hc⟩,hd⟩,hz⟩,hv⟩ := h
    have e := B.atom_origin s j (code s j) ha hb hc hd hz
    simp only [terms,original,eval,Int.add_zero]
    calc
      _ = val j v * ((4:Int)^digits j * B.atF s j) := by rw [← Int.mul_assoc, ← hv]
      _ = _ := by rw [e]; ac_rfl

#print axioms origin
end Cert.Box
