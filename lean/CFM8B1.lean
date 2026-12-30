import CFJoin

namespace SmallCF
set_option maxHeartbeats 80000000
set_option maxRecDepth 30000
set_option Elab.async false
private theorem row1024 : Cert 8 1024 32 := ⟨by decide +kernel⟩
private theorem row1056 : Cert 8 1056 32 := ⟨by decide +kernel⟩
private theorem row1088 : Cert 8 1088 31 := ⟨by decide +kernel⟩
theorem blockCFM8B1 : Cert 8 1024 95 :=
  (cat row1024 (cat row1056 row1088 rfl) rfl)
end SmallCF
