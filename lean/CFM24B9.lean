import CFJoin

namespace SmallCF
set_option maxHeartbeats 80000000
set_option maxRecDepth 30000
set_option Elab.async false
private theorem row9216 : Cert 24 9216 32 := ⟨by decide +kernel⟩
private theorem row9248 : Cert 24 9248 32 := ⟨by decide +kernel⟩
private theorem row9280 : Cert 24 9280 32 := ⟨by decide +kernel⟩
private theorem row9312 : Cert 24 9312 32 := ⟨by decide +kernel⟩
private theorem row9344 : Cert 24 9344 32 := ⟨by decide +kernel⟩
private theorem row9376 : Cert 24 9376 32 := ⟨by decide +kernel⟩
private theorem row9408 : Cert 24 9408 32 := ⟨by decide +kernel⟩
private theorem row9440 : Cert 24 9440 32 := ⟨by decide +kernel⟩
private theorem row9472 : Cert 24 9472 31 := ⟨by decide +kernel⟩
theorem blockCFM24B9 : Cert 24 9216 287 :=
  (cat (cat (cat row9216 row9248 rfl) (cat row9280 row9312 rfl) rfl) (cat (cat row9344 row9376 rfl) (cat row9408 (cat row9440 row9472 rfl) rfl) rfl) rfl)
end SmallCF
