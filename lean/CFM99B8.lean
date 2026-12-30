import CFJoin

namespace SmallCF
set_option maxHeartbeats 80000000
set_option maxRecDepth 30000
set_option Elab.async false
private theorem row8192 : Cert 99 8192 32 := ⟨by decide +kernel⟩
private theorem row8224 : Cert 99 8224 32 := ⟨by decide +kernel⟩
private theorem row8256 : Cert 99 8256 32 := ⟨by decide +kernel⟩
private theorem row8288 : Cert 99 8288 32 := ⟨by decide +kernel⟩
private theorem row8320 : Cert 99 8320 32 := ⟨by decide +kernel⟩
private theorem row8352 : Cert 99 8352 32 := ⟨by decide +kernel⟩
private theorem row8384 : Cert 99 8384 32 := ⟨by decide +kernel⟩
private theorem row8416 : Cert 99 8416 32 := ⟨by decide +kernel⟩
private theorem row8448 : Cert 99 8448 32 := ⟨by decide +kernel⟩
private theorem row8480 : Cert 99 8480 32 := ⟨by decide +kernel⟩
private theorem row8512 : Cert 99 8512 32 := ⟨by decide +kernel⟩
private theorem row8544 : Cert 99 8544 32 := ⟨by decide +kernel⟩
private theorem row8576 : Cert 99 8576 32 := ⟨by decide +kernel⟩
private theorem row8608 : Cert 99 8608 32 := ⟨by decide +kernel⟩
private theorem row8640 : Cert 99 8640 32 := ⟨by decide +kernel⟩
private theorem row8672 : Cert 99 8672 32 := ⟨by decide +kernel⟩
private theorem row8704 : Cert 99 8704 32 := ⟨by decide +kernel⟩
private theorem row8736 : Cert 99 8736 32 := ⟨by decide +kernel⟩
private theorem row8768 : Cert 99 8768 32 := ⟨by decide +kernel⟩
private theorem row8800 : Cert 99 8800 32 := ⟨by decide +kernel⟩
private theorem row8832 : Cert 99 8832 32 := ⟨by decide +kernel⟩
private theorem row8864 : Cert 99 8864 32 := ⟨by decide +kernel⟩
private theorem row8896 : Cert 99 8896 32 := ⟨by decide +kernel⟩
private theorem row8928 : Cert 99 8928 32 := ⟨by decide +kernel⟩
private theorem row8960 : Cert 99 8960 32 := ⟨by decide +kernel⟩
private theorem row8992 : Cert 99 8992 32 := ⟨by decide +kernel⟩
private theorem row9024 : Cert 99 9024 32 := ⟨by decide +kernel⟩
private theorem row9056 : Cert 99 9056 32 := ⟨by decide +kernel⟩
private theorem row9088 : Cert 99 9088 32 := ⟨by decide +kernel⟩
private theorem row9120 : Cert 99 9120 32 := ⟨by decide +kernel⟩
private theorem row9152 : Cert 99 9152 32 := ⟨by decide +kernel⟩
private theorem row9184 : Cert 99 9184 32 := ⟨by decide +kernel⟩
theorem blockCFM99B8 : Cert 99 8192 1024 :=
  (cat (cat (cat (cat (cat row8192 row8224 rfl) (cat row8256 row8288 rfl) rfl) (cat (cat row8320 row8352 rfl) (cat row8384 row8416 rfl) rfl) rfl) (cat (cat (cat row8448 row8480 rfl) (cat row8512 row8544 rfl) rfl) (cat (cat row8576 row8608 rfl) (cat row8640 row8672 rfl) rfl) rfl) rfl) (cat (cat (cat (cat row8704 row8736 rfl) (cat row8768 row8800 rfl) rfl) (cat (cat row8832 row8864 rfl) (cat row8896 row8928 rfl) rfl) rfl) (cat (cat (cat row8960 row8992 rfl) (cat row9024 row9056 rfl) rfl) (cat (cat row9088 row9120 rfl) (cat row9152 row9184 rfl) rfl) rfl) rfl) rfl)
end SmallCF
