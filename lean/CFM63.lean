import CFM63B0
import CFM63B1
import CFM63B2
import CFM63B3
import CFM63B4
import CFM63B5
import CFM63B6
import CFM63B7
import CFM63B8
import CFM63B9
import CFM63B10
import CFM63B11
import CFM63B12
import CFM63B13
import CFM63B14
import CFM63B15

namespace SmallCF
set_option maxHeartbeats 80000000
set_option maxRecDepth 30000
set_option Elab.async false
theorem checked63 : Cert 63 0 (size 63) :=
  (cat (cat (cat (cat blockCFM63B0 blockCFM63B1 rfl) (cat blockCFM63B2 blockCFM63B3 rfl) rfl) (cat (cat blockCFM63B4 blockCFM63B5 rfl) (cat blockCFM63B6 blockCFM63B7 rfl) rfl) rfl) (cat (cat (cat blockCFM63B8 blockCFM63B9 rfl) (cat blockCFM63B10 blockCFM63B11 rfl) rfl) (cat (cat blockCFM63B12 blockCFM63B13 rfl) (cat blockCFM63B14 blockCFM63B15 rfl) rfl) rfl) rfl)
#print axioms checked63
end SmallCF
