import CFConnect
import SCInput
import CFM3
import CFM8
import CFM15
import CFM24
import CFM35
import CFM48
import CFM63
import CFM80
import CFM99

namespace SmallCF
open CubeNatural
set_option maxHeartbeats 1600000

theorem no_input {m : Nat} (hs : SmallBase m) : ¬ Input m := by
  have hm : 0 < m := by unfold SmallBase at hs; omega
  apply no_input_of_cert hm
  unfold SmallBase at hs
  rcases hs with h|h|h|h|h|h|h|h|h <;> subst m
  · exact checked3
  · exact checked8
  · exact checked15
  · exact checked24
  · exact checked35
  · exact checked48
  · exact checked63
  · exact checked80
  · exact checked99

theorem exclude {m p q r : Nat} (hs : SmallBase m) (hp : 100000 < p)
    (hpq : p < q) (hqr : q < r) : ¬ Cube m p q r := by
  intro hc
  exact no_input hs (input hs hp hpq hqr hc)

/-- All nine bases are excluded for arbitrary ordered generators greater than one. -/
theorem no_cube {m p q r : Nat} (hs : SmallBase m) (hp : 1 < p)
    (hpq : p < q) (hqr : q < r) : ¬ Cube m p q r := by
  intro hc
  exact exclude hs (SmallUpper.from_cube hs hp hpq hqr hc).1 hpq hqr hc

#print axioms no_cube
theorem exclusion : CubeNatural.SmallExclusion := by
  intro m p q r hs hp hpq hqr _ _ _
  exact exclude hs hp hpq hqr
#print axioms exclusion
#print axioms no_input
#print axioms exclude
end SmallCF

