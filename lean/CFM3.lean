import CFM3B0

namespace SmallCF
set_option maxHeartbeats 80000000
set_option maxRecDepth 30000
set_option Elab.async false
theorem checked3 : Cert 3 0 (size 3) :=
  blockCFM3B0
#print axioms checked3
end SmallCF
