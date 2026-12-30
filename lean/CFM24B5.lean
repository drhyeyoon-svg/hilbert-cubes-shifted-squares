import CFJoin

namespace SmallCF
set_option maxHeartbeats 80000000
set_option maxRecDepth 30000
set_option Elab.async false
private theorem row5120 : Cert 24 5120 32 := ⟨by decide +kernel⟩
private theorem row5152 : Cert 24 5152 32 := ⟨by decide +kernel⟩
private theorem row5184 : Cert 24 5184 32 := ⟨by decide +kernel⟩
private theorem row5216 : Cert 24 5216 32 := ⟨by decide +kernel⟩
private theorem row5248 : Cert 24 5248 32 := ⟨by decide +kernel⟩
private theorem row5280 : Cert 24 5280 32 := ⟨by decide +kernel⟩
private theorem row5312 : Cert 24 5312 32 := ⟨by decide +kernel⟩
private theorem row5344 : Cert 24 5344 32 := ⟨by decide +kernel⟩
private theorem row5376 : Cert 24 5376 32 := ⟨by decide +kernel⟩
private theorem row5408 : Cert 24 5408 32 := ⟨by decide +kernel⟩
private theorem row5440 : Cert 24 5440 32 := ⟨by decide +kernel⟩
private theorem row5472 : Cert 24 5472 32 := ⟨by decide +kernel⟩
private theorem row5504 : Cert 24 5504 32 := ⟨by decide +kernel⟩
private theorem row5536 : Cert 24 5536 32 := ⟨by decide +kernel⟩
private theorem row5568 : Cert 24 5568 32 := ⟨by decide +kernel⟩
private theorem row5600 : Cert 24 5600 32 := ⟨by decide +kernel⟩
private theorem row5632 : Cert 24 5632 32 := ⟨by decide +kernel⟩
private theorem row5664 : Cert 24 5664 32 := ⟨by decide +kernel⟩
private theorem row5696 : Cert 24 5696 32 := ⟨by decide +kernel⟩
private theorem row5728 : Cert 24 5728 32 := ⟨by decide +kernel⟩
private theorem row5760 : Cert 24 5760 32 := ⟨by decide +kernel⟩
private theorem row5792 : Cert 24 5792 32 := ⟨by decide +kernel⟩
private theorem row5824 : Cert 24 5824 32 := ⟨by decide +kernel⟩
private theorem row5856 : Cert 24 5856 32 := ⟨by decide +kernel⟩
private theorem row5888 : Cert 24 5888 32 := ⟨by decide +kernel⟩
private theorem row5920 : Cert 24 5920 32 := ⟨by decide +kernel⟩
private theorem row5952 : Cert 24 5952 32 := ⟨by decide +kernel⟩
private theorem row5984 : Cert 24 5984 32 := ⟨by decide +kernel⟩
private theorem row6016 : Cert 24 6016 32 := ⟨by decide +kernel⟩
private theorem row6048 : Cert 24 6048 32 := ⟨by decide +kernel⟩
private theorem row6080 : Cert 24 6080 32 := ⟨by decide +kernel⟩
private theorem row6112 : Cert 24 6112 32 := ⟨by decide +kernel⟩
theorem blockCFM24B5 : Cert 24 5120 1024 :=
  (cat (cat (cat (cat (cat row5120 row5152 rfl) (cat row5184 row5216 rfl) rfl) (cat (cat row5248 row5280 rfl) (cat row5312 row5344 rfl) rfl) rfl) (cat (cat (cat row5376 row5408 rfl) (cat row5440 row5472 rfl) rfl) (cat (cat row5504 row5536 rfl) (cat row5568 row5600 rfl) rfl) rfl) rfl) (cat (cat (cat (cat row5632 row5664 rfl) (cat row5696 row5728 rfl) rfl) (cat (cat row5760 row5792 rfl) (cat row5824 row5856 rfl) rfl) rfl) (cat (cat (cat row5888 row5920 rfl) (cat row5952 row5984 rfl) rfl) (cat (cat row6016 row6048 rfl) (cat row6080 row6112 rfl) rfl) rfl) rfl) rfl)
end SmallCF
