import CFJoin

namespace SmallCF
set_option maxHeartbeats 80000000
set_option maxRecDepth 30000
set_option Elab.async false
private theorem row93184 : Cert 80 93184 32 := ⟨by decide +kernel⟩
private theorem row93216 : Cert 80 93216 32 := ⟨by decide +kernel⟩
private theorem row93248 : Cert 80 93248 32 := ⟨by decide +kernel⟩
private theorem row93280 : Cert 80 93280 32 := ⟨by decide +kernel⟩
private theorem row93312 : Cert 80 93312 32 := ⟨by decide +kernel⟩
private theorem row93344 : Cert 80 93344 32 := ⟨by decide +kernel⟩
private theorem row93376 : Cert 80 93376 32 := ⟨by decide +kernel⟩
private theorem row93408 : Cert 80 93408 32 := ⟨by decide +kernel⟩
private theorem row93440 : Cert 80 93440 32 := ⟨by decide +kernel⟩
private theorem row93472 : Cert 80 93472 32 := ⟨by decide +kernel⟩
private theorem row93504 : Cert 80 93504 32 := ⟨by decide +kernel⟩
private theorem row93536 : Cert 80 93536 32 := ⟨by decide +kernel⟩
private theorem row93568 : Cert 80 93568 32 := ⟨by decide +kernel⟩
private theorem row93600 : Cert 80 93600 32 := ⟨by decide +kernel⟩
private theorem row93632 : Cert 80 93632 32 := ⟨by decide +kernel⟩
private theorem row93664 : Cert 80 93664 32 := ⟨by decide +kernel⟩
private theorem row93696 : Cert 80 93696 32 := ⟨by decide +kernel⟩
private theorem row93728 : Cert 80 93728 32 := ⟨by decide +kernel⟩
private theorem row93760 : Cert 80 93760 32 := ⟨by decide +kernel⟩
private theorem row93792 : Cert 80 93792 32 := ⟨by decide +kernel⟩
private theorem row93824 : Cert 80 93824 32 := ⟨by decide +kernel⟩
private theorem row93856 : Cert 80 93856 32 := ⟨by decide +kernel⟩
private theorem row93888 : Cert 80 93888 32 := ⟨by decide +kernel⟩
private theorem row93920 : Cert 80 93920 32 := ⟨by decide +kernel⟩
private theorem row93952 : Cert 80 93952 32 := ⟨by decide +kernel⟩
private theorem row93984 : Cert 80 93984 32 := ⟨by decide +kernel⟩
private theorem row94016 : Cert 80 94016 32 := ⟨by decide +kernel⟩
private theorem row94048 : Cert 80 94048 32 := ⟨by decide +kernel⟩
private theorem row94080 : Cert 80 94080 32 := ⟨by decide +kernel⟩
private theorem row94112 : Cert 80 94112 32 := ⟨by decide +kernel⟩
private theorem row94144 : Cert 80 94144 32 := ⟨by decide +kernel⟩
private theorem row94176 : Cert 80 94176 32 := ⟨by decide +kernel⟩
theorem blockCFM80B91 : Cert 80 93184 1024 :=
  (cat (cat (cat (cat (cat row93184 row93216 rfl) (cat row93248 row93280 rfl) rfl) (cat (cat row93312 row93344 rfl) (cat row93376 row93408 rfl) rfl) rfl) (cat (cat (cat row93440 row93472 rfl) (cat row93504 row93536 rfl) rfl) (cat (cat row93568 row93600 rfl) (cat row93632 row93664 rfl) rfl) rfl) rfl) (cat (cat (cat (cat row93696 row93728 rfl) (cat row93760 row93792 rfl) rfl) (cat (cat row93824 row93856 rfl) (cat row93888 row93920 rfl) rfl) rfl) (cat (cat (cat row93952 row93984 rfl) (cat row94016 row94048 rfl) rfl) (cat (cat row94080 row94112 rfl) (cat row94144 row94176 rfl) rfl) rfl) rfl) rfl)
end SmallCF
