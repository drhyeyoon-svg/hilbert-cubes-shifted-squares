import CFCheck
namespace SmallCF

def Start (m N s M R p : Nat) (b T : Int) : Prop :=
  let A := M^2*m
  let B := M*m*R
  let D := M^2*m*N
  0 < b ∧ b^2=(m:Int)*p+1 ∧ 0 < T ∧ T ≤ 10^70 ∧
  100000 < p ∧ p%m=N%m ∧ CubeNatural.Audit.test m p = false ∧
  0 < (A:Int)*T-(B:Int)*b ∧
  ((A:Int)*T-(B:Int)*b)^2-(D:Int)*b^2=(A:Int)*s ∧
  (A:Int) ∣ (B:Int)^2-(D:Int) ∧
  0 < A ∧ 0 < s ∧ 4*A < 3*Nat.sqrt (4*D) ∧ 4*s ≤ Nat.sqrt (4*D)

def Input (m : Nat) : Prop :=
  ∃ i : Nat, i < size m ∧
  (let s := if m%2 == 1 then 4*(i+1) else i+1
   let N := 16*m^3-s
   ∃ (p : Nat) (b T : Int),
    if m == 3 then Start m N s (4*m) N p b T ∨ Start m N s (4*m) (N-m) p b T
    else if m == 8 then Start m N s (4*m) (N-m*(N%2)) p b T
    else Start m N s m N p b T)
end SmallCF
