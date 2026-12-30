import CFJoin

namespace SmallCF
set_option maxHeartbeats 80000000
set_option maxRecDepth 30000
set_option Elab.async false
private theorem row72704 : Cert 80 72704 32 := ⟨by decide +kernel⟩
private theorem row72736 : Cert 80 72736 32 := ⟨by decide +kernel⟩
private theorem row72768 : Cert 80 72768 32 := ⟨by decide +kernel⟩
private theorem row72800 : Cert 80 72800 32 := ⟨by decide +kernel⟩
private theorem row72832 : Cert 80 72832 32 := ⟨by decide +kernel⟩
private theorem row72864 : Cert 80 72864 32 := ⟨by decide +kernel⟩
private theorem row72896 : Cert 80 72896 32 := ⟨by decide +kernel⟩
private theorem row72928 : Cert 80 72928 32 := ⟨by decide +kernel⟩
private theorem row72960 : Cert 80 72960 32 := ⟨by decide +kernel⟩
private theorem row72992 : Cert 80 72992 32 := ⟨by decide +kernel⟩
private theorem row73024 : Cert 80 73024 32 := ⟨by decide +kernel⟩
private theorem row73056 : Cert 80 73056 32 := ⟨by decide +kernel⟩
private theorem row73088 : Cert 80 73088 32 := ⟨by decide +kernel⟩
private theorem row73120 : Cert 80 73120 32 := ⟨by decide +kernel⟩
private theorem row73152 : Cert 80 73152 32 := ⟨by decide +kernel⟩
private theorem row73184 : Cert 80 73184 32 := ⟨by decide +kernel⟩
private theorem row73216 : Cert 80 73216 32 := ⟨by decide +kernel⟩
private theorem row73248 : Cert 80 73248 32 := ⟨by decide +kernel⟩
private theorem row73280 : Cert 80 73280 32 := ⟨by decide +kernel⟩
private theorem row73312 : Cert 80 73312 32 := ⟨by decide +kernel⟩
private theorem row73344 : Cert 80 73344 32 := ⟨by decide +kernel⟩
private theorem row73376 : Cert 80 73376 32 := ⟨by decide +kernel⟩
private theorem row73408 : Cert 80 73408 32 := ⟨by decide +kernel⟩
private theorem row73440 : Cert 80 73440 32 := ⟨by decide +kernel⟩
private theorem row73472 : Cert 80 73472 32 := ⟨by decide +kernel⟩
private theorem row73504 : Cert 80 73504 32 := ⟨by decide +kernel⟩
private theorem row73536 : Cert 80 73536 32 := ⟨by decide +kernel⟩
private theorem row73568 : Cert 80 73568 32 := ⟨by decide +kernel⟩
private theorem row73600 : Cert 80 73600 32 := ⟨by decide +kernel⟩
private theorem row73632 : Cert 80 73632 32 := ⟨by decide +kernel⟩
private theorem row73664 : Cert 80 73664 32 := ⟨by decide +kernel⟩
private theorem row73696 : Cert 80 73696 32 := ⟨by decide +kernel⟩
theorem blockCFM80B71 : Cert 80 72704 1024 :=
  (cat (cat (cat (cat (cat row72704 row72736 rfl) (cat row72768 row72800 rfl) rfl) (cat (cat row72832 row72864 rfl) (cat row72896 row72928 rfl) rfl) rfl) (cat (cat (cat row72960 row72992 rfl) (cat row73024 row73056 rfl) rfl) (cat (cat row73088 row73120 rfl) (cat row73152 row73184 rfl) rfl) rfl) rfl) (cat (cat (cat (cat row73216 row73248 rfl) (cat row73280 row73312 rfl) rfl) (cat (cat row73344 row73376 rfl) (cat row73408 row73440 rfl) rfl) rfl) (cat (cat (cat row73472 row73504 rfl) (cat row73536 row73568 rfl) rfl) (cat (cat row73600 row73632 rfl) (cat row73664 row73696 rfl) rfl) rfl) rfl) rfl)
end SmallCF
