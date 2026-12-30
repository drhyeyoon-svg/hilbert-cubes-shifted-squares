import CFJoin

namespace SmallCF
set_option maxHeartbeats 80000000
set_option maxRecDepth 30000
set_option Elab.async false
private theorem row0 : Cert 3 0 32 := ⟨by decide +kernel⟩
private theorem row32 : Cert 3 32 10 := ⟨by decide +kernel⟩
theorem blockCFM3B0 : Cert 3 0 42 :=
  (cat row0 row32 rfl)
end SmallCF
