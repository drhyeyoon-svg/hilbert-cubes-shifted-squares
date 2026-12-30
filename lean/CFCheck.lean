import StageOne
namespace SmallCF

def last (m N s an : Nat) (c : Int) : Bool :=
  let t := Nat.sqrt (s/an)
  let b := c.natAbs*t
  let p := (b*b-1)/m
  !(t*t*an == s) || !((b*b-1)%m == 0) || (p ≤ 100000) || !(p%m == N%m) ||
    CubeNatural.Audit.test m p

def walk (m N s H D : Nat) (i a b U : Nat) (c d : Int) : Bool :=
  match i with
  | 0 => Nat.beq U 0 || Nat.beq a 0
  | i+1 =>
    Nat.beq U 0 || Nat.beq a 0 ||
    (let k := Nat.div (Nat.add (Nat.add H (Nat.add b b)) a) (Nat.add a a)
     let B := Nat.sub (Nat.mul a k) b
     let w := Nat.mul B B
     let A := Nat.div (Nat.add (Nat.sub D w) (Nat.sub w D)) a
     let c' := c*(k:Int)+d
     (!Nat.beq (Nat.mod s A) 0 || last m N s A c') &&
       walk m N s H D i A B (Nat.div (Nat.add U U) (Nat.sub (Nat.add k k) 1))
         (if w < D then -c' else c') (-c))

def probe (m N s M R : Nat) :=
  let D := M^2*m*N
  walk m N s (Nat.sqrt (4*D)) D 260 (M^2*m) (M*m*R) (10^70) 0 1

def check (m i : Nat) : Bool :=
  let s := if m%2 == 1 then 4*(i+1) else i+1
  let N := 16*m^3-s
  if m == 3 then probe m N s (4*m) N && probe m N s (4*m) (N-m)
  else if m == 8 then probe m N s (4*m) (N-m*(N%2))
  else probe m N s m N
def size (m : Nat) := (if m == 3 then 168 else 16*m^2+12*m-1) / (if m%2 == 1 then 4 else 1)
def verify (m lo n : Nat) : Bool :=
  CubeNatural.Audit.allBelow (check m) lo n
end SmallCF
