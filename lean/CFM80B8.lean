import CFJoin

namespace SmallCF
set_option maxHeartbeats 80000000
set_option maxRecDepth 30000
set_option Elab.async false
private theorem row8192 : Cert 80 8192 32 := ⟨by decide +kernel⟩
private theorem row8224 : Cert 80 8224 32 := ⟨by decide +kernel⟩
private theorem row8256 : Cert 80 8256 32 := ⟨by decide +kernel⟩
private theorem row8288 : Cert 80 8288 32 := ⟨by decide +kernel⟩
private theorem row8320 : Cert 80 8320 32 := ⟨by decide +kernel⟩
private theorem row8352 : Cert 80 8352 32 := ⟨by decide +kernel⟩
private theorem row8384 : Cert 80 8384 32 := ⟨by decide +kernel⟩
private theorem row8416 : Cert 80 8416 32 := ⟨by decide +kernel⟩
private theorem row8448 : Cert 80 8448 32 := ⟨by decide +kernel⟩
private theorem row8480 : Cert 80 8480 32 := ⟨by decide +kernel⟩
private theorem row8512 : Cert 80 8512 32 := ⟨by decide +kernel⟩
private theorem row8544 : Cert 80 8544 32 := ⟨by decide +kernel⟩
private theorem row8576 : Cert 80 8576 32 := ⟨by decide +kernel⟩
private theorem row8608 : Cert 80 8608 32 := ⟨by decide +kernel⟩
private theorem row8640 : Cert 80 8640 32 := ⟨by decide +kernel⟩
private theorem row8672 : Cert 80 8672 32 := ⟨by decide +kernel⟩
private theorem row8704 : Cert 80 8704 32 := ⟨by decide +kernel⟩
private theorem row8736 : Cert 80 8736 32 := ⟨by decide +kernel⟩
private theorem row8768 : Cert 80 8768 32 := ⟨by decide +kernel⟩
private theorem row8800 : Cert 80 8800 32 := ⟨by decide +kernel⟩
private theorem row8832 : Cert 80 8832 32 := ⟨by decide +kernel⟩
private theorem row8864 : Cert 80 8864 32 := ⟨by decide +kernel⟩
private theorem row8896 : Cert 80 8896 32 := ⟨by decide +kernel⟩
private theorem row8928 : Cert 80 8928 32 := ⟨by decide +kernel⟩
private theorem row8960 : Cert 80 8960 32 := ⟨by decide +kernel⟩
private theorem row8992 : Cert 80 8992 32 := ⟨by decide +kernel⟩
private theorem row9024 : Cert 80 9024 32 := ⟨by decide +kernel⟩
private theorem row9056 : Cert 80 9056 32 := ⟨by decide +kernel⟩
private theorem row9088 : Cert 80 9088 32 := ⟨by decide +kernel⟩
private theorem row9120 : Cert 80 9120 32 := ⟨by decide +kernel⟩
private theorem row9152 : Cert 80 9152 32 := ⟨by decide +kernel⟩
private theorem row9184 : Cert 80 9184 32 := ⟨by decide +kernel⟩
theorem blockCFM80B8 : Cert 80 8192 1024 :=
  (cat (cat (cat (cat (cat row8192 row8224 rfl) (cat row8256 row8288 rfl) rfl) (cat (cat row8320 row8352 rfl) (cat row8384 row8416 rfl) rfl) rfl) (cat (cat (cat row8448 row8480 rfl) (cat row8512 row8544 rfl) rfl) (cat (cat row8576 row8608 rfl) (cat row8640 row8672 rfl) rfl) rfl) rfl) (cat (cat (cat (cat row8704 row8736 rfl) (cat row8768 row8800 rfl) rfl) (cat (cat row8832 row8864 rfl) (cat row8896 row8928 rfl) rfl) rfl) (cat (cat (cat row8960 row8992 rfl) (cat row9024 row9056 rfl) rfl) (cat (cat row9088 row9120 rfl) (cat row9152 row9184 rfl) rfl) rfl) rfl) rfl)
end SmallCF
