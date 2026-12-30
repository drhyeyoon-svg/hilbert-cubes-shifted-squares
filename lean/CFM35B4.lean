import CFJoin

namespace SmallCF
set_option maxHeartbeats 80000000
set_option maxRecDepth 30000
set_option Elab.async false
private theorem row4096 : Cert 35 4096 32 := ⟨by decide +kernel⟩
private theorem row4128 : Cert 35 4128 32 := ⟨by decide +kernel⟩
private theorem row4160 : Cert 35 4160 32 := ⟨by decide +kernel⟩
private theorem row4192 : Cert 35 4192 32 := ⟨by decide +kernel⟩
private theorem row4224 : Cert 35 4224 32 := ⟨by decide +kernel⟩
private theorem row4256 : Cert 35 4256 32 := ⟨by decide +kernel⟩
private theorem row4288 : Cert 35 4288 32 := ⟨by decide +kernel⟩
private theorem row4320 : Cert 35 4320 32 := ⟨by decide +kernel⟩
private theorem row4352 : Cert 35 4352 32 := ⟨by decide +kernel⟩
private theorem row4384 : Cert 35 4384 32 := ⟨by decide +kernel⟩
private theorem row4416 : Cert 35 4416 32 := ⟨by decide +kernel⟩
private theorem row4448 : Cert 35 4448 32 := ⟨by decide +kernel⟩
private theorem row4480 : Cert 35 4480 32 := ⟨by decide +kernel⟩
private theorem row4512 : Cert 35 4512 32 := ⟨by decide +kernel⟩
private theorem row4544 : Cert 35 4544 32 := ⟨by decide +kernel⟩
private theorem row4576 : Cert 35 4576 32 := ⟨by decide +kernel⟩
private theorem row4608 : Cert 35 4608 32 := ⟨by decide +kernel⟩
private theorem row4640 : Cert 35 4640 32 := ⟨by decide +kernel⟩
private theorem row4672 : Cert 35 4672 32 := ⟨by decide +kernel⟩
private theorem row4704 : Cert 35 4704 32 := ⟨by decide +kernel⟩
private theorem row4736 : Cert 35 4736 32 := ⟨by decide +kernel⟩
private theorem row4768 : Cert 35 4768 32 := ⟨by decide +kernel⟩
private theorem row4800 : Cert 35 4800 32 := ⟨by decide +kernel⟩
private theorem row4832 : Cert 35 4832 32 := ⟨by decide +kernel⟩
private theorem row4864 : Cert 35 4864 32 := ⟨by decide +kernel⟩
private theorem row4896 : Cert 35 4896 32 := ⟨by decide +kernel⟩
private theorem row4928 : Cert 35 4928 32 := ⟨by decide +kernel⟩
private theorem row4960 : Cert 35 4960 32 := ⟨by decide +kernel⟩
private theorem row4992 : Cert 35 4992 12 := ⟨by decide +kernel⟩
theorem blockCFM35B4 : Cert 35 4096 908 :=
  (cat (cat (cat (cat row4096 (cat row4128 row4160 rfl) rfl) (cat (cat row4192 row4224 rfl) (cat row4256 row4288 rfl) rfl) rfl) (cat (cat row4320 (cat row4352 row4384 rfl) rfl) (cat (cat row4416 row4448 rfl) (cat row4480 row4512 rfl) rfl) rfl) rfl) (cat (cat (cat row4544 (cat row4576 row4608 rfl) rfl) (cat (cat row4640 row4672 rfl) (cat row4704 row4736 rfl) rfl) rfl) (cat (cat (cat row4768 row4800 rfl) (cat row4832 row4864 rfl) rfl) (cat (cat row4896 row4928 rfl) (cat row4960 row4992 rfl) rfl) rfl) rfl) rfl)
end SmallCF
