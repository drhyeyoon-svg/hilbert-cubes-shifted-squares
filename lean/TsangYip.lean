import CubeThree

/-!
Tsang and Yip, Research in Number Theory 12 (2026), article 16,
Question 1.6, with k = 2 and n = 1. DOI 10.1007/s40993-026-00709-2.
The dimension counts distinct positive generators. The empty sublist
is included and different sublists can have the same product.
-/
namespace TsangYip

def InShift (v : Nat) : Prop :=
  ∃ x : Nat, 0 < x ∧ v = x^2 - 1

theorem inShift_iff (v : Nat) : InShift v ↔ CubeNatural.step v := by
  constructor
  · rintro ⟨x,hx,hv⟩
    have h : 0 < x^2 := Nat.pow_pos hx
    exact ⟨x, by omega⟩
  · rintro ⟨x,hx⟩
    have hp : 0 < x := by
      apply Nat.pos_of_ne_zero
      intro hz
      subst x
      simp at hx
    exact ⟨x,hp,by omega⟩

def Cube (m : Nat) (xs : List Nat) : Prop :=
  0 < m ∧ xs.Nodup ∧ (∀ x ∈ xs, 0 < x) ∧
  ∀ ys : List Nat, ys.Sublist xs → InShift (m * ys.prod)

theorem remove_one {m : Nat} {xs : List Nat} (h : Cube m xs) :
    CubeNatural.Hilbert m (xs.erase 1) := by
  rcases h with ⟨hm, nd, hp, hh⟩
  refine ⟨hm, nd.erase 1, ?_, ?_⟩
  · intro x hx
    have ⟨hne,hmem⟩ := nd.mem_erase_iff.mp hx
    have hpos := hp x hmem
    omega
  · intro ys hys
    exact (inShift_iff _).mp (hh ys (hys.trans List.erase_sublist))

theorem adjoin_one {m : Nat} {xs : List Nat} (h : CubeNatural.Hilbert m xs) :
    Cube m (1 :: xs) := by
  rcases h with ⟨hm,nd,hp,hh⟩
  have h1 : 1 ∉ xs := by
    intro hx
    have := hp 1 hx
    omega
  refine ⟨hm, List.nodup_cons.mpr ⟨h1,nd⟩, ?_, ?_⟩
  · intro x hx
    rcases List.mem_cons.mp hx with rfl | hx'
    · decide
    · exact Nat.lt_trans (by decide : 0 < 1) (hp x hx')
  · intro ys hys
    rcases List.sublist_cons_iff.mp hys with hs | ⟨zs,rfl,hs⟩
    · exact (inShift_iff _).mpr (hh ys hs)
    · rw [List.prod_cons,Nat.one_mul]
      exact (inShift_iff _).mpr (hh zs hs)

theorem sharp_bound {m : Nat} {xs : List Nat} (h : Cube m xs) :
    xs.length ≤ if 1 ∈ xs then 3 else 2 := by
  have hle := CubeNatural.dimension_le_two (remove_one h)
  rw [List.length_erase] at hle
  by_cases h1 : 1 ∈ xs
  · rw [if_pos h1] at hle ⊢
    omega
  · rw [if_neg h1] at hle ⊢
    exact hle

theorem three_requires_one {m : Nat} {xs : List Nat}
    (h : Cube m xs) (hd : xs.length = 3) : 1 ∈ xs := by
  have hle := sharp_bound h
  by_cases h1 : 1 ∈ xs
  · exact h1
  · rw [if_neg h1] at hle
    omega

theorem three_attained : Cube 3 [1,5,8] :=
  adjoin_one CubeNatural.two_attained

theorem exact_dimension :
    (∀ m xs, Cube m xs → xs.length ≤ 3) ∧
    (∃ m xs, Cube m xs ∧ xs.length = 3) := by
  refine ⟨?_,3,[1,5,8],three_attained,rfl⟩
  intro m xs h
  have hl := sharp_bound h
  split at hl <;> omega

#print InShift
#print Cube
#check sharp_bound
#check three_requires_one
#check three_attained
#check exact_dimension
#print axioms inShift_iff
#print axioms remove_one
#print axioms adjoin_one
#print axioms sharp_bound
#print axioms three_requires_one
#print axioms three_attained
#print axioms exact_dimension
#print axioms CubeNatural.exact_dimension
#print axioms CubeNatural.no_eight_squares
#print axioms CubeNatural.noThree
#print axioms CubeNatural.standard_statement
#print axioms SmallCF.no_cube
#print axioms Cert.analytic
end TsangYip

/- The following reports expose the eight-column path to a reviewer. -/
#print CubeNatural.EightSmall
#check CubeObstruction.modular_obstruction
#check EightMinors.obstruction
#print axioms CubeObstruction.modular_obstruction
#print axioms CubeObstruction.cube_obstruction
#print axioms EightMinors.obstruction
#print axioms EightMinors.checked0
#print axioms EightMinors.checked1
#print axioms EightMinors.checked2
#print axioms EightMinors.checked3
#print axioms EightMinors.checked4
#print axioms EightMinors.checked5
#print axioms EightMinors.checked6
#print axioms EightMinors.checked7
#print axioms EightMinors.checked8
#print axioms EightMinors.checked9
#print axioms EightMinors.checked10
#print axioms EightMinors.checked11
#print axioms EightMinors.checked12
#print axioms EightMinors.checked13
#print axioms EightMinors.checked14
#print axioms EightMinors.checked15

