import CFM24B0
import CFM24B1
import CFM24B2
import CFM24B3
import CFM24B4
import CFM24B5
import CFM24B6
import CFM24B7
import CFM24B8
import CFM24B9

namespace SmallCF
set_option maxHeartbeats 80000000
set_option maxRecDepth 30000
set_option Elab.async false
theorem checked24 : Cert 24 0 (size 24) :=
  (cat (cat (cat blockCFM24B0 blockCFM24B1 rfl) (cat blockCFM24B2 (cat blockCFM24B3 blockCFM24B4 rfl) rfl) rfl) (cat (cat blockCFM24B5 blockCFM24B6 rfl) (cat blockCFM24B7 (cat blockCFM24B8 blockCFM24B9 rfl) rfl) rfl) rfl)
#print axioms checked24
end SmallCF
