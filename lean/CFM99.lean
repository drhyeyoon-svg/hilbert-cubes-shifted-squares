import CFM99B0
import CFM99B1
import CFM99B2
import CFM99B3
import CFM99B4
import CFM99B5
import CFM99B6
import CFM99B7
import CFM99B8
import CFM99B9
import CFM99B10
import CFM99B11
import CFM99B12
import CFM99B13
import CFM99B14
import CFM99B15
import CFM99B16
import CFM99B17
import CFM99B18
import CFM99B19
import CFM99B20
import CFM99B21
import CFM99B22
import CFM99B23
import CFM99B24
import CFM99B25
import CFM99B26
import CFM99B27
import CFM99B28
import CFM99B29
import CFM99B30
import CFM99B31
import CFM99B32
import CFM99B33
import CFM99B34
import CFM99B35
import CFM99B36
import CFM99B37
import CFM99B38

namespace SmallCF
set_option maxHeartbeats 80000000
set_option maxRecDepth 30000
set_option Elab.async false
theorem checked99 : Cert 99 0 (size 99) :=
  (cat (cat (cat (cat (cat blockCFM99B0 blockCFM99B1 rfl) (cat blockCFM99B2 blockCFM99B3 rfl) rfl) (cat (cat blockCFM99B4 blockCFM99B5 rfl) (cat blockCFM99B6 (cat blockCFM99B7 blockCFM99B8 rfl) rfl) rfl) rfl) (cat (cat (cat blockCFM99B9 blockCFM99B10 rfl) (cat blockCFM99B11 (cat blockCFM99B12 blockCFM99B13 rfl) rfl) rfl) (cat (cat blockCFM99B14 blockCFM99B15 rfl) (cat blockCFM99B16 (cat blockCFM99B17 blockCFM99B18 rfl) rfl) rfl) rfl) rfl) (cat (cat (cat (cat blockCFM99B19 blockCFM99B20 rfl) (cat blockCFM99B21 (cat blockCFM99B22 blockCFM99B23 rfl) rfl) rfl) (cat (cat blockCFM99B24 blockCFM99B25 rfl) (cat blockCFM99B26 (cat blockCFM99B27 blockCFM99B28 rfl) rfl) rfl) rfl) (cat (cat (cat blockCFM99B29 blockCFM99B30 rfl) (cat blockCFM99B31 (cat blockCFM99B32 blockCFM99B33 rfl) rfl) rfl) (cat (cat blockCFM99B34 blockCFM99B35 rfl) (cat blockCFM99B36 (cat blockCFM99B37 blockCFM99B38 rfl) rfl) rfl) rfl) rfl) rfl)
#print axioms checked99
end SmallCF
