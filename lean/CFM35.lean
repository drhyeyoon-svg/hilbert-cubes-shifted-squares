import CFM35B0
import CFM35B1
import CFM35B2
import CFM35B3
import CFM35B4

namespace SmallCF
set_option maxHeartbeats 80000000
set_option maxRecDepth 30000
set_option Elab.async false
theorem checked35 : Cert 35 0 (size 35) :=
  (cat (cat blockCFM35B0 blockCFM35B1 rfl) (cat blockCFM35B2 (cat blockCFM35B3 blockCFM35B4 rfl) rfl) rfl)
#print axioms checked35
end SmallCF
