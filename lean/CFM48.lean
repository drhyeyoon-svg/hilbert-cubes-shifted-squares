import CFM48B0
import CFM48B1
import CFM48B2
import CFM48B3
import CFM48B4
import CFM48B5
import CFM48B6
import CFM48B7
import CFM48B8
import CFM48B9
import CFM48B10
import CFM48B11
import CFM48B12
import CFM48B13
import CFM48B14
import CFM48B15
import CFM48B16
import CFM48B17
import CFM48B18
import CFM48B19
import CFM48B20
import CFM48B21
import CFM48B22
import CFM48B23
import CFM48B24
import CFM48B25
import CFM48B26
import CFM48B27
import CFM48B28
import CFM48B29
import CFM48B30
import CFM48B31
import CFM48B32
import CFM48B33
import CFM48B34
import CFM48B35
import CFM48B36

namespace SmallCF
set_option maxHeartbeats 80000000
set_option maxRecDepth 30000
set_option Elab.async false
theorem checked48 : Cert 48 0 (size 48) :=
  (cat (cat (cat (cat (cat blockCFM48B0 blockCFM48B1 rfl) (cat blockCFM48B2 blockCFM48B3 rfl) rfl) (cat (cat blockCFM48B4 blockCFM48B5 rfl) (cat blockCFM48B6 (cat blockCFM48B7 blockCFM48B8 rfl) rfl) rfl) rfl) (cat (cat (cat blockCFM48B9 blockCFM48B10 rfl) (cat blockCFM48B11 blockCFM48B12 rfl) rfl) (cat (cat blockCFM48B13 blockCFM48B14 rfl) (cat blockCFM48B15 (cat blockCFM48B16 blockCFM48B17 rfl) rfl) rfl) rfl) rfl) (cat (cat (cat (cat blockCFM48B18 blockCFM48B19 rfl) (cat blockCFM48B20 blockCFM48B21 rfl) rfl) (cat (cat blockCFM48B22 blockCFM48B23 rfl) (cat blockCFM48B24 (cat blockCFM48B25 blockCFM48B26 rfl) rfl) rfl) rfl) (cat (cat (cat blockCFM48B27 blockCFM48B28 rfl) (cat blockCFM48B29 (cat blockCFM48B30 blockCFM48B31 rfl) rfl) rfl) (cat (cat blockCFM48B32 blockCFM48B33 rfl) (cat blockCFM48B34 (cat blockCFM48B35 blockCFM48B36 rfl) rfl) rfl) rfl) rfl) rfl)
#print axioms checked48
end SmallCF
