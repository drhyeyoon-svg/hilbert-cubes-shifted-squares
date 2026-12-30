import Std

/-!
Standalone problem statement. This module imports only Lean's standard library.
The generators are ordered to express that they are distinct and larger than one.
-/

namespace CubeTarget

def square (n : Nat) : Prop := ∃ a : Nat, n = a * a

def statement : Prop :=
  ∀ m p q r : Nat, 0 < m → 1 < p → p < q → q < r →
    ¬ (square (m + 1) ∧
       square (m*p + 1) ∧
       square (m*q + 1) ∧
       square (m*r + 1) ∧
       square (m*p*q + 1) ∧
       square (m*p*r + 1) ∧
       square (m*q*r + 1) ∧
       square (m*p*q*r + 1))

end CubeTarget
