import CubeTarget
import CubeAnalytic
import SmallExclusion
import CubeDimension

/-!
# Multiplicative Hilbert cubes in the shifted squares

All variables below are natural numbers. No bound on any parameter is assumed.
The direction of the shift is that the positive vertex PLUS ONE is a square.
-/

namespace CubeNatural

theorem noThree : NoThree := reduce_to_bounds SmallCF.exclusion Cert.analytic

theorem no_cube {m p q r : Nat} (hm : 0 < m) (hp : 1 < p) (hq : p < q) (hr : q < r) :
    ¬ Cube m p q r := noThree m p q r hm hp hq hr

/-- A formulation without any domain-specific definitions. -/
theorem no_eight_squares {m p q r a b c d e f g h : Nat}
    (hm : 0 < m) (hp : 1 < p) (hq : p < q) (hr : q < r)
    (ha : a^2 = m+1)       (hb : b^2 = m*p+1)
    (hc : c^2 = m*q+1)     (hd : d^2 = m*r+1)
    (he : e^2 = m*p*q+1)   (hf : f^2 = m*p*r+1)
    (hg : g^2 = m*q*r+1)   (hh : h^2 = m*p*q*r+1) : False :=
  no_cube hm hp hq hr ⟨⟨a,ha⟩,⟨b,hb⟩,⟨c,hc⟩,⟨d,hd⟩,⟨e,he⟩,⟨f,hf⟩,⟨g,hg⟩,⟨h,hh⟩⟩

/-- Match the separately specified statement that imports only Std. -/
theorem standard_statement : CubeTarget.statement := by
  intro m p q r hm hp hq hr hc
  rcases hc with ⟨⟨a,ha⟩,⟨b,hb⟩,⟨c,hc⟩,⟨d,hd⟩,⟨e,he⟩,⟨f,hf⟩,⟨g,hg⟩,⟨h,hh⟩⟩
  exact no_eight_squares hm hp hq hr
    ((Nat.pow_two a).trans ha.symm) ((Nat.pow_two b).trans hb.symm)
    ((Nat.pow_two c).trans hc.symm) ((Nat.pow_two d).trans hd.symm)
    ((Nat.pow_two e).trans he.symm) ((Nat.pow_two f).trans hf.symm)
    ((Nat.pow_two g).trans hg.symm) ((Nat.pow_two h).trans hh.symm)

theorem dimension_le_two {m : Nat} {xs : List Nat} (H : Hilbert m xs) :
    xs.length ≤ 2 := length_from noThree H

/-- The largest possible number of distinct generators larger than one is two. -/
theorem exact_dimension :
    (∀ (m : Nat) (xs : List Nat), Hilbert m xs → xs.length ≤ 2) ∧
    (∃ (m : Nat) (xs : List Nat), Hilbert m xs ∧ xs.length = 2) :=
  ⟨fun _ _ H => dimension_le_two H, 3, [5,8], two_attained, rfl⟩

#print CubeTarget.square
#print CubeTarget.statement
#print step
#print Cube
#print NoThree
#print Hilbert
#check no_eight_squares
#check exact_dimension
#check SmallCF.no_cube
#check Cert.analytic
#print axioms Cert.Box.checked
#print axioms Cert.analytic
#print axioms Cert.largeExclusion
#print axioms SmallUpper.from_cube
#print axioms SmallCF.no_cube
#print axioms SmallCF.exclusion
#print axioms standard_statement
#print axioms noThree
#print axioms no_cube
#print axioms no_eight_squares
#print axioms dimension_le_two
#print axioms two_attained
#print axioms exact_dimension
end CubeNatural

