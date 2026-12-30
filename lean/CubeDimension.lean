import CubeBridge

namespace CubeNatural
set_option maxHeartbeats 1000000

/-- Positive base, distinct generators greater than one, and a square after
adding one to every subset product times the base, including the empty one.
Products arising from different subsets need not be distinct. -/
def Hilbert (m : Nat) (xs : List Nat) : Prop :=
  0 < m ∧ xs.Nodup ∧ (∀ x ∈ xs, 1 < x) ∧
  ∀ ys : List Nat, ys.Sublist xs → step (m * ys.prod)

private theorem swapLeft {m x y z : Nat} (hc : Cube m x y z) : Cube m y x z := by
  rcases hc with ⟨a,b,c,d,e,f,g,h⟩
  rw [Nat.mul_right_comm m x y] at e h
  exact ⟨a,c,b,d,e,g,f,h⟩

private theorem swapRight {m x y z : Nat} (hc : Cube m x y z) : Cube m x z y := by
  rcases hc with ⟨a,b,c,d,e,f,g,h⟩
  rw [Nat.mul_right_comm m y z] at g
  rw [Nat.mul_right_comm (m*x) y z] at h
  exact ⟨a,b,d,c,f,e,g,h⟩

theorem unordered_from (nn : NoThree) {m x y z : Nat}
    (hm : 0 < m) (hx : 1 < x) (hy : 1 < y) (hz : 1 < z)
    (hxy : x ≠ y) (hyz : y ≠ z) (hxz : x ≠ z) (hc : Cube m x y z) : False := by
  by_cases a : x < y
  · by_cases b : y < z
    · exact nn m x y z hm hx a b hc
    by_cases c : x < z
    · exact nn m x z y hm hx c (by omega) (swapRight hc)
    exact nn m z x y hm hz (by omega) a (swapLeft (swapRight hc))
  by_cases b : x < z
  · exact nn m y x z hm hy (by omega) b (swapLeft hc)
  by_cases c : y < z
  · exact nn m y z x hm hy c (by omega) (swapRight (swapLeft hc))
  exact nn m z y x hm hz (by omega) (by omega) (swapLeft (swapRight (swapLeft hc)))

private theorem first_three {m x y z : Nat} {xs : List Nat}
    (H : Hilbert m (x :: y :: z :: xs)) : Cube m x y z := by
  have h := H.2.2.2
  have e := List.nil_sublist xs
  unfold Cube
  refine ⟨?_,?_,?_,?_,?_,?_,?_,?_⟩
  · simpa only [List.prod_cons,List.prod_nil,Nat.mul_one,Nat.mul_assoc] using
      h _ (((e.cons z).cons y).cons x)
  · simpa only [List.prod_cons,List.prod_nil,Nat.mul_one,Nat.mul_assoc] using
      h _ (((e.cons z).cons y).cons_cons x)
  · simpa only [List.prod_cons,List.prod_nil,Nat.mul_one,Nat.mul_assoc] using
      h _ (((e.cons z).cons_cons y).cons x)
  · simpa only [List.prod_cons,List.prod_nil,Nat.mul_one,Nat.mul_assoc] using
      h _ (((e.cons_cons z).cons y).cons x)
  · simpa only [List.prod_cons,List.prod_nil,Nat.mul_one,Nat.mul_assoc] using
      h _ (((e.cons z).cons_cons y).cons_cons x)
  · simpa only [List.prod_cons,List.prod_nil,Nat.mul_one,Nat.mul_assoc] using
      h _ (((e.cons_cons z).cons y).cons_cons x)
  · simpa only [List.prod_cons,List.prod_nil,Nat.mul_one,Nat.mul_assoc] using
      h _ (((e.cons_cons z).cons_cons y).cons x)
  · simpa only [List.prod_cons,List.prod_nil,Nat.mul_one,Nat.mul_assoc] using
      h _ (((e.cons_cons z).cons_cons y).cons_cons x)

theorem length_from (nn : NoThree) {m : Nat} {xs : List Nat} (H : Hilbert m xs) :
    xs.length ≤ 2 := by
  match xs with
  | [] | [_] | [_,_] => simp
  | x :: y :: z :: tail =>
    have nd := H.2.1
    simp only [List.nodup_cons, List.mem_cons, not_or] at nd
    have h := H.2.2.1
    exact False.elim (unordered_from nn H.1 (h x (by simp)) (h y (by simp)) (h z (by simp))
      nd.1.1 nd.2.1.1 nd.1.2.1 (first_three H))

theorem two_attained : Hilbert 3 [5,8] := by
  refine ⟨by decide, by decide, ?_, ?_⟩
  · simp
  · intro ys hs
    have h : ys = [] ∨ ys = [5] ∨ ys = [8] ∨ ys = [5,8] := by
      simp only [List.sublist_cons_iff, List.sublist_nil] at hs
      grind
    obtain ⟨a,b,c,d⟩ := dimension_two
    rcases h with rfl|rfl|rfl|rfl
    · exact a
    · exact b
    · exact c
    · exact d

end CubeNatural
