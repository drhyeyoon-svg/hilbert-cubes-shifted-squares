import CubeWeight
namespace Cert

def atom (m p q r M F j : Nat) : Int :=
  weight m p q r M F (j%64) (j/64%64) (j/4096%64) (j/262144%64)

/-- No index carries in the k successive steps. The shape of delta
is a separate hypothesis of atom_error. -/
def ac (delta j k : Nat) : Bool :=
  Nat.ble (j%64 + k) 63 &&
  Nat.ble (j/64%64 + k*(delta/64%64)) 63 &&
  Nat.ble (j/4096%64 + k*(delta/4096%64)) 63 &&
  Nat.ble (j/262144%64 + k*(delta/262144%64)) 63

def poly (f : Nat → Int) (step j : Nat) : Nat → Nat → Int
  | _,0 => 0
  | n,k+1 => CubeTaylor.coeff n*f j + poly f step (j+step) (n+1) k

end Cert
