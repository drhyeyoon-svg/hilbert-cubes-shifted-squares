import CFM15B0

namespace SmallCF
set_option maxHeartbeats 80000000
set_option maxRecDepth 30000
set_option Elab.async false
theorem checked15 : Cert 15 0 (size 15) :=
  blockCFM15B0
#print axioms checked15
end SmallCF
