import CertCore
namespace Cert
set_option maxHeartbeats 1200000
def roots (a b c d e f g h : Int) (s : Nat) : Int :=
  a^(s%16)*d^(s/16%16)*c^(s/256%16)*g^(s/4096%16)*
  b^(s/65536%16)*f^(s/1048576%16)*e^(s/16777216%16)*h^(s/268435456%16)

def raw (m p q r a b c d e f g h : Int) (z : Nat) : Int :=
  m^(z%16)*p^(z/16%16)*q^(z/256%16)*r^(z/4096%16)*roots a b c d e f g h (z/65536)

def eval (f : Nat → Int) : L → Int
 | [] => 0
 | (j,v)::l => v*f j + eval f l

end Cert
