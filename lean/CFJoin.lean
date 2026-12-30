import CFCheck
namespace SmallCF
theorem join {m i n j k : Nat} (a : verify m i n=true) (b : verify m j k=true) (h : i+n=j) :
    verify m i (n+k)=true := by
  subst j
  induction k with
  | zero => exact a
  | succ k ih =>
    simp only [verify,CubeNatural.Audit.allBelow,Bool.and_eq_true] at b
    rw [verify, Nat.add_succ,CubeNatural.Audit.allBelow,Bool.and_eq_true]
    refine ⟨?_,ih b.2⟩
    rw [← Nat.add_assoc]
    exact b.1
end SmallCF
namespace SmallCF
structure Cert (m i n : Nat) : Prop where
  ok : verify m i n=true
theorem cat {m i n j k : Nat} (a : Cert m i n) (b : Cert m j k) (h : i+n=j) :
    Cert m i (n+k) := ⟨join a.ok b.ok h⟩
end SmallCF
