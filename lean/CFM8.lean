import CFM8B0
import CFM8B1

namespace SmallCF
set_option maxHeartbeats 80000000
set_option maxRecDepth 30000
set_option Elab.async false
theorem checked8 : Cert 8 0 (size 8) :=
  (cat blockCFM8B0 blockCFM8B1 rfl)
#print axioms checked8
end SmallCF
