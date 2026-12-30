import CubeTaylor
/-!
# Fixed-point comparison of a square-root ratio with Taylor brackets

If X*F = (X+1)*G, the ratio of the roots is sqrt(1+1/X).
The Taylor square comparison has an integral gap. A sufficiently large
common scale M keeps the gap positive after both square roots are floored.
-/
namespace CubeRatio
open CubeTaylor
set_option maxHeartbeats 1200000

def T (M N : Nat) : Nat := Nat.sqrt (N*M^2)

variable {F G X M k N : Nat}

theorem lower (M N : Nat) : (T M N)^2 ≤ N*M^2 := by
  have h := Nat.sqrt_le (N*M^2)
  simpa only [T, Nat.pow_two] using h

theorem upper (M N : Nat) : N*M^2 < (T M N+1)^2 := by
  have h := Nat.lt_succ_sqrt (N*M^2)
  simpa only [T, Nat.pow_two, Nat.succ_eq_add_one] using h

private theorem lt_of_sq {a b : Nat} (h : a^2 < b^2) : a < b := by
  by_cases h' : b ≤ a
  · have := Nat.pow_le_pow_left h' 2
    omega
  omega

theorem exact_square (M n : Nat) : T M (n^2) = n*M := by
  have l := lower M (n^2)
  have u := upper M (n^2)
  rw [← Nat.mul_pow] at l u
  have t := lt_of_sq u
  by_cases w : T M (n^2) ≤ n*M
  · omega
  have h := Nat.pow_le_pow_left (show n*M+1 ≤ T M (n^2) by omega) 2
  have z : (n*M)^2 < (n*M+1)^2 := by
    rw [show (n*M+1)^2=(n*M)^2+2*(n*M)+1 by grind]
    omega
  omega

theorem exact_of_sq {n : Nat} (M : Nat) (h : N=n^2) : T M N=n*M := by
  rw [h,exact_square]

theorem root_le {F : Nat} (M : Nat) (hF : 0 < F) : T M F ≤ F*M := by
  by_cases w : T M F ≤ F*M
  · exact w
  have h := lower M F
  have hl : F ≤ F^2 := by simpa only [Nat.pow_two] using Nat.le_mul_of_pos_right F hF
  have h' := Nat.le_trans h (Nat.mul_le_mul_right (M^2) hl)
  rw [← Nat.mul_pow] at h'
  have hs := Nat.pow_le_pow_left (show F*M+1 ≤ T M F by omega) 2
  rw [show (F*M+1)^2=(F*M)^2+2*(F*M)+1 by grind] at hs
  omega

private theorem coeff_le (k : Nat) (hk : k ≤ 24) : (coeff k).natAbs ≤ 4^k :=
  (by decide +kernel : ∀ i : Fin 25, (coeff i).natAbs ≤ 4^i.val) ⟨k,by omega⟩

private theorem p_le (hx : 0 < X) (hk : k ≤ 24) :
    (P (X:Int) k).natAbs ≤ (k+1)*(4*X)^k := by
  induction k with
  | zero => simp [P]
  | succ i hi =>
    rw [P]
    have h1 := Int.natAbs_add_le (4*(X:Int)*P (X:Int) i) (coeff (i+1))
    rw [Int.natAbs_mul,Int.natAbs_mul,Int.natAbs_natCast] at h1
    have h2 := Nat.mul_le_mul_left (4*X) (hi (by omega))
    have h3 := Nat.le_trans (coeff_le (i+1) hk)
      (Nat.pow_le_pow_left (show 4 ≤ 4*X by omega) (i+1))
    refine Nat.le_trans h1 ?_
    change 4*X*(P (X:Int) i).natAbs + _ ≤ _
    apply Nat.le_trans (Nat.add_le_add h2 h3)
    rw [Nat.pow_succ]
    exact Nat.le_of_eq (by grind)

private theorem p_size (hx : 0 < X) (hk : k ≤ 24) :
    (P (X:Int) k).natAbs^2 ≤ (4*X)^100 := by
  have h := Nat.pow_le_pow_left (p_le hx hk) 2
  rw [Nat.mul_pow, ← Nat.pow_mul] at h
  have hl : (k+1)^2 ≤ (4*X)^5 := by
    have lo := Nat.pow_le_pow_left (show 4 ≤ 4*X by omega) 5
    have hi := Nat.pow_le_pow_left (show k+1 ≤ 25 by omega) 2
    omega
  refine Nat.le_trans h (Nat.le_trans (Nat.mul_le_mul_right _ hl) ?_)
  rw [← Nat.pow_add]
  exact Nat.pow_le_pow_right (by omega) (by omega)

private theorem comparison {A B C : Nat}
    (hF : 0 < F) (ha : A^2 ≤ C)
    (big : C*(F+G+2)^4 < M)
    (h : B^2*G < A^2*F) : B*T M G < A*T M F := by
  have pm : 0 < M := by omega
  have pa : 0 < A^2 := by
    by_cases w : A^2=0
    · rw [w,Nat.zero_mul] at h
      omega
    omega
  have h1 := Nat.pow_le_pow_left (show F+2 ≤ F+G+2 by omega) 2
  have h2 := Nat.pow_le_pow_right (show 0 < F+G+2 by omega) (show 2 ≤ 4 by omega)
  rw [show (F+2)^2=F^2+4*F+4 by grind] at h1
  have h3 := Nat.mul_le_mul_right M (show 2*F+1 ≤ (F+G+2)^4 by omega)
  have h4 := root_le M hF
  rw [show (2*F+1)*M=2*(F*M)+M by grind] at h3
  have h5 := Nat.mul_le_mul ha (show 2*T M F+1 ≤ (F+G+2)^4*M by omega)
  have h6 := Nat.mul_lt_mul_of_pos_right big pm
  rw [Nat.mul_assoc C, show M*M=M^2 by grind] at h6
  have hi := Nat.mul_lt_mul_of_pos_left (upper M F) pa
  rw [show A^2*(T M F+1)^2=(A*T M F)^2+A^2*(2*T M F+1) by grind,
      ← Nat.mul_assoc] at hi
  have hl := Nat.mul_le_mul_left (B^2) (lower M G)
  rw [← Nat.mul_pow, ← Nat.mul_assoc] at hl
  have gap := Nat.mul_le_mul_right (M^2) (show B^2*G+1 ≤ A^2*F by omega)
  rw [Nat.add_mul,Nat.one_mul] at gap
  apply lt_of_sq
  omega

private theorem parity (k : Nat) : (-1:Int)^k = 1 ∨ (-1:Int)^k = -1 := by
  induction k with
  | zero => simp
  | succ k ih =>
    rw [Int.pow_succ]
    rcases ih with g|g <;> rw [g] <;> decide

private theorem transport {A B : Nat} (hx : 0 < X) (hG : 0 < G)
    (hr : X*F=(X+1)*G)
    (g : 0 < (-1:Int)^k * (((X:Int)+1)*(A:Int)^2 - X*(B:Int)^2)) :
    0 < (-1:Int)^k * ((A:Int)^2*F - (B:Int)^2*G) := by
  have ex : (X:Int)*F=((X:Int)+1)*G := by
    have h := congrArg (fun n : Nat => (n : Int)) hr
    simpa only [Int.natCast_mul,Int.natCast_add,Int.natCast_one] using h
  have h1 := Int.mul_lt_mul_of_pos_right g (show 0 < (G:Int) by omega)
  rw [Int.zero_mul] at h1
  apply Int.lt_of_mul_lt_mul_left _ (show 0 ≤ (X:Int) by omega)
  rw [Int.mul_zero]
  have eq :
      (X:Int)*((-1:Int)^k * ((A:Int)^2*F - (B:Int)^2*G)) =
        (-1:Int)^k * (((X:Int)+1)*(A:Int)^2 - X*(B:Int)^2)*G := by
    rw [show (X:Int)*((-1:Int)^k * ((A:Int)^2*F - (B:Int)^2*G)) =
      (-1:Int)^k * ((A:Int)^2*((X:Int)*F) - (X:Int)*(B:Int)^2*G) by grind,
      ex]
    grind
  rwa [eq]

theorem strict (hX : 0 < X) (hF : 0 < F) (hG : 0 < G)
    (hr : X*F=(X+1)*G) (big : (4*X)^100*(F+G+2)^4 < M) (hk : k ≤ 24) :
    0 < (-1:Int)^k * ((4*(X:Int))^k * ↑(T M F) - P (X:Int) k * ↑(T M G)) := by
  let A := (4*X)^k
  let B := (P (X:Int) k).natAbs
  have hc : A^2 ≤ (4*X)^100 := by
    unfold A
    rw [←Nat.pow_mul]
    exact Nat.pow_le_pow_right (by omega) (by omega)
  have he : B^2 ≤ (4*X)^100 := p_size hX hk
  obtain ⟨pp,hh⟩ := brackets (X:Int) (by omega) k hk
  have eA : (A:Int) = (4*(X:Int))^k := by unfold A; rw [Int.natCast_pow,Int.natCast_mul];rfl
  have eB : (B:Int) = P (X:Int) k := Int.natAbs_of_nonneg (Int.le_of_lt pp)
  rw [←eA,←eB] at hh ⊢
  have gt := transport hX hG hr hh
  rw [←Int.natCast_pow,←Int.natCast_pow,←Int.natCast_mul,←Int.natCast_mul] at gt
  rw [←Int.natCast_mul,←Int.natCast_mul]
  rcases parity k with ep|ep
  · rw [ep,Int.one_mul] at gt ⊢
    have hb : B^2*G < A^2*F := by omega
    have := comparison hF hc big hb
    omega
  rw [ep,Int.neg_one_mul] at gt ⊢
  have hb : A^2*F < B^2*G := by omega
  rw [Nat.add_comm F G] at big
  have := comparison hG he big hb
  omega

theorem bracket (hX : 0 < X) (hF : 0 < F) (hG : 0 < G)
    (hr : X*F=(X+1)*G) (big : (4*X)^100*(F+G+2)^4 < M) (hk : k ≤ 24) :
    0 ≤ (-1:Int)^k * ((4*(X:Int))^k * ↑(T M F) - P (X:Int) k * ↑(T M G)) :=
  Int.le_of_lt (strict hX hF hG hr big hk)

#print axioms exact_square
#print axioms strict
#print axioms bracket
end CubeRatio
