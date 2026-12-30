import Std

namespace SMag
def M (x : Int) : Int := x.natAbs
variable {x y s t : Int}
theorem M0 (x : Int) : 0 ≤ M x := by unfold M; omega
theorem Mpos (hx : 0 < x) : M x = x := Int.natAbs_of_nonneg (Int.le_of_lt hx)
theorem Mnonneg (hx : 0 ≤ x) : M x = x := Int.natAbs_of_nonneg hx
theorem Mmul (x y : Int) : M (x*y) = M x*M y := by
  unfold M
  rw [Int.natAbs_mul, Int.natCast_mul]
theorem mul (h : M x ≤ s) (g : M y ≤ t) : M (x*y) ≤ s*t := by
  rw [Mmul]
  exact Int.mul_le_mul h g (M0 y) (Int.le_trans (M0 x) h)
theorem const {x s : Int} (h : 0 ≤ x) (g : x ≤ s) : M x ≤ s := by
  rw [Mnonneg h]; exact g
theorem both (h : -s ≤ x) (g : x ≤ s) : M x ≤ s := by
  unfold M
  rcases Int.natAbs_eq x with u|u <;> omega
theorem allM (x : Int) : -M x ≤ x ∧ x ≤ M x := by
  unfold M
  rcases Int.natAbs_eq x with u|u <;> omega
theorem add (h : M x ≤ s) (g : M y ≤ t) : M (x+y) ≤ s+t := by
  unfold M at *
  have := Int.natAbs_add_le x y
  omega
theorem sub (h : M x ≤ s) (g : M y ≤ t) : M (x-y) ≤ s+t := by
  unfold M at *
  have := Int.natAbs_sub_le x y
  omega
theorem meq (h : 0 < x) : M x ≤ x := Int.le_of_eq (Mpos h)
theorem nn (x : Int) : 0 ≤ x^2 := by
  by_cases t : 0 < x
  · exact Int.le_of_lt (Int.pow_pos t)
  by_cases q : x=0
  · simp [q]
  rw [show x^2 = (-x)^2 by grind]
  exact Int.le_of_lt (Int.pow_pos (by omega))
theorem m2 (x : Int) : M x * M x = x^2 := by
  rw [← Mmul,show x*x=x^2 by grind,Mnonneg (nn _)]
theorem mle (h : 0 ≤ x) : M x ≤ x := Int.le_of_eq (Mnonneg h)
theorem sq {x y : Int} (h : 0 ≤ x) (g : x ≤ y) : x^2 ≤ y^2 := by
  simpa only [Int.pow_succ,Int.pow_zero,Int.one_mul] using Int.mul_self_le_mul_self h g
end SMag
