import Cube3Range

/-!
Cleared-denominator bounds for the large-base estimates.
Write s=p/m^4 and z=pq/r. When the exponent of z is nonnegative,
the conclusion bounds s^(-n)*z^e by one of the two endpoint bounds.
-/
namespace CubeEnvelope
open CubeNatural
set_option maxHeartbeats 1200000
variable {A B C D K U : Nat}

private theorem plain (n e : Nat) (h : K*B ≤ A) (g : C ≤ U*D) :
    (K*B)^n*C^e ≤ A^n*(U*D)^e :=
  Nat.mul_le_mul (Nat.pow_le_pow_left h n) (Nat.pow_le_pow_left g e)

private theorem left (n e : Nat) (ord : 2*e ≤ n) (h : K*B ≤ A)
    (g : (K*B)^2*C ≤ A^2*(U*D)) :
    (K*B)^n*C^e ≤ A^n*(U*D)^e := by
  obtain ⟨l,hl⟩ := Nat.exists_eq_add_of_le ord
  have t := Nat.pow_le_pow_left g e
  rw [Nat.mul_pow,Nat.mul_pow (A^2)] at t
  rw [hl,Nat.pow_add,Nat.pow_add A,Nat.pow_mul,Nat.pow_mul A]
  exact (by
    rw [Nat.mul_right_comm (((K*B)^2)^e) _ _,Nat.mul_right_comm ((A^2)^e) _ _]
    exact Nat.mul_le_mul t (Nat.pow_le_pow_left h l))

private theorem right (n e : Nat) (ord : n ≤ 2*e)
    (ha : 0 < A) (h : A ≤ K*B) (g : (K*B)^2*C ≤ A^2*(U*D)) :
    (K*B)^n*C^e ≤ A^n*(U*D)^e := by
  obtain ⟨l,hl⟩ := Nat.exists_eq_add_of_le ord
  have t := Nat.pow_le_pow_left g e
  rw [Nat.mul_pow,Nat.mul_pow (A^2),←Nat.pow_mul,←Nat.pow_mul A,hl,Nat.pow_add,Nat.pow_add A] at t
  apply Nat.le_of_mul_le_mul_right _ (Nat.pow_pos (n:=l) ha)
  calc
    _ = (K*B)^n*A^l*C^e := by ac_rfl
    _ ≤ (K*B)^n*(K*B)^l*C^e :=
        Nat.mul_le_mul_right _ (Nat.mul_le_mul_left _ (Nat.pow_le_pow_left h l))
    _ ≤ _ := t
    _ = _ := by ac_rfl

private theorem compare (K U : Nat) (h : (100*B)^2*C ≤ A^2*D)
    (le : K^2 ≤ 100^2*U) :
    (K*B)^2*C ≤ A^2*(U*D) := by
  calc
    _ = K^2*(B^2*C) := by grind
    _ ≤ 100^2*U*(B^2*C) := Nat.mul_le_mul_right _ le
    _ = U*((100*B)^2*C) := by grind
    _ ≤ U*(A^2*D) := Nat.mul_le_mul_left _ h
    _ = _ := by ac_rfl

private theorem split_bound (hB : 0 < B)
    (g : 4*C*(64*B)^2 < (640*B+A)^2*D) :
    (C ≤ 1024*D ∧ A ≤ 3200*B) ∨ (3200*B ≤ A ∧ (100*B)^2*C ≤ A^2*D) := by
  by_cases lo : A ≤ 3200*B
  · left
    refine ⟨?_,lo⟩
    have z := Nat.pow_le_pow_left (show 640*B+A ≤ 4096*B by omega) 2
    have h := Nat.mul_le_mul_right D z
    apply Nat.le_of_mul_le_mul_left _ (show 0 < 4*(64*B)^2 from
        Nat.mul_pos (by decide) (Nat.pow_pos (Nat.mul_pos (by decide) hB)))
    calc
      _ = 4*C*(64*B)^2 := by ac_rfl
      _ ≤ (640*B+A)^2*D := Nat.le_of_lt g
      _ ≤ (4096*B)^2*D := h
      _ = _ := by grind
  right
  refine ⟨by omega,?_⟩
  have z := Nat.pow_le_pow_left (show 100*(640*B+A) ≤ 128*A by omega) 2
  apply Nat.le_of_mul_le_mul_left _ (show 0 < 128^2 from by decide)
  calc
    _ = 100^2*(4*C*(64*B)^2) := by grind
    _ ≤ 100^2*((640*B+A)^2*D) := Nat.mul_le_mul_left _ (Nat.le_of_lt g)
    _ = (100*(640*B+A))^2*D := by grind
    _ ≤ (128*A)^2*D := Nat.mul_le_mul_right _ z
    _ = _ := by grind

theorem endpoints {m p q r : Nat} (region : Region m p q r) (n e : Nat) :
    (56*m^4)^n*(p*q)^e ≤ p^n*(1024*r)^e ∨
    (400*m^2*m^4)^n*(p*q)^e ≤ p^n*(17*m^4*r)^e := by
  obtain ⟨hm,hp,_,_,_,_,hhi,h⟩ := region
  have pm : 0 < m := by omega
  have pp : 0 < p := by omega
  by_cases hs : 400*m^2*m^4 ≤ p
  · exact Or.inr (plain n e hs (Nat.le_of_lt hhi))
  rw [show 4*p*q=4*(p*q) by grind] at h
  rcases split_bound (Nat.pow_pos pm) h with ⟨hl,_⟩|⟨ha,hb⟩
  · exact Or.inl (plain n e (Nat.le_of_lt hp) hl)
  rcases Nat.le_total (2*e) n with ord|ord
  · left
    have hl := left n e ord ha (compare 3200 1024 hb (by decide))
    exact Nat.le_trans
      (Nat.mul_le_mul_right _ (Nat.pow_le_pow_left (show 56*m^4 ≤ 3200*m^4 by omega) n)) hl
  · right
    have le : (400*m^2)^2 ≤ 100^2*(17*m^4) := by
      rw [show (400*m^2)^2=160000*m^4 by grind,show 100^2*(17*m^4)=170000*m^4 by grind]
      omega
    exact right n e ord pp (by omega) (compare (400*m^2) (17*m^4) hb le)

theorem inverse_z {m p q r : Nat} (region : Region m p q r) (n e : Nat) :
    (56*m^4)^n*r^e ≤ p^n*(100*m*(p*q))^e := by
  obtain ⟨_,hp,_,_,_,hr,_⟩ := region
  rw [show 100*m*p*q=100*m*(p*q) by grind] at hr
  exact plain n e (Nat.le_of_lt hp) (Nat.le_of_lt hr)

#print axioms endpoints
#print axioms inverse_z
end CubeEnvelope
