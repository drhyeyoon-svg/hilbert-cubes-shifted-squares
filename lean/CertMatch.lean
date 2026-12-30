import CertLinear
namespace Cert
set_option maxHeartbeats 1600000
set_option maxRecDepth 7000
variable {m p q r a b c d e f g h : Int}

private theorem extraOK : CubeForms.rows.all (fun x => Nat.ble (x.1%16) 14) = true := by
  decide +kernel

private theorem extraTerm (z v i : Nat) (hz : z%16 ≤ 14) :
    CubeForms.coeff v i * raw m p q r a b c d e f g h (z+1) =
    m * CubeForms.term m p q r a b c d e f g h i (z,v) := by
  have A : (z+1)%16=z%16+1 := by omega
  have B : (z+1)/16=z/16 := by omega
  have C : (z+1)/256=z/256 := by omega
  have D : (z+1)/4096=z/4096 := by omega
  have E : (z+1)/65536=z/65536 := by omega
  unfold raw roots
  rw [A,B,C,D,E,Int.pow_succ]
  simp only [CubeForms.term,CubeForms.power,Nat.reducePow,Nat.div_one,Nat.div_div_eq_div_mul,
    Nat.reduceMul]
  ac_rfl

private theorem extraList (xs : List (Nat × Nat)) (i : Nat) (t : Int)
    (hx : xs.all (fun x => Nat.ble (x.1%16) 14) = true) :
    m * xs.foldl (fun v z => v + CubeForms.term m p q r a b c d e f g h i z) t =
    m*t+eval (raw m p q r a b c d e f g h)
      (xs.map (fun z => (z.1+1,CubeForms.coeff z.2 i))) := by
  induction xs generalizing t with
  | nil => simp [eval]
  | cons u xs ih =>
    rcases u with ⟨z,v⟩
    simp only [List.all_cons,Bool.and_eq_true,Nat.ble_eq] at hx
    rw [List.foldl_cons,ih _ hx.2,List.map_cons,eval]
    simp only
    rw [extraTerm z v i hx.1]
    grind

theorem matched_eq (t : Hist) (l : L) (i : Nat) (hmatch : matched t l i = true) :
    eval (raw m p q r a b c d e f g h) (source start 0 t) =
      eval (raw m p q r a b c d e f g h) l + m * CubeForms.T m p q r a b c d e f g h i := by
  have hg := eq_of_beq (show (source start 0 t == compact (sort (l ++ extra i))) = true from hmatch)
  rw [hg,compact_eq,sort_eq,eval_append]
  unfold CubeForms.T extra
  rw [extraList _ _ _ extraOK, Int.mul_zero, Int.zero_add]

#print axioms matched_eq
end Cert
