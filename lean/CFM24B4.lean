import CFJoin

namespace SmallCF
set_option maxHeartbeats 80000000
set_option maxRecDepth 30000
set_option Elab.async false
private theorem row4096 : Cert 24 4096 32 := ⟨by decide +kernel⟩
private theorem row4128 : Cert 24 4128 32 := ⟨by decide +kernel⟩
private theorem row4160 : Cert 24 4160 32 := ⟨by decide +kernel⟩
private theorem row4192 : Cert 24 4192 32 := ⟨by decide +kernel⟩
private theorem row4224 : Cert 24 4224 32 := ⟨by decide +kernel⟩
private theorem row4256 : Cert 24 4256 32 := ⟨by decide +kernel⟩
private theorem row4288 : Cert 24 4288 32 := ⟨by decide +kernel⟩
private theorem row4320 : Cert 24 4320 32 := ⟨by decide +kernel⟩
private theorem row4352 : Cert 24 4352 32 := ⟨by decide +kernel⟩
private theorem row4384 : Cert 24 4384 32 := ⟨by decide +kernel⟩
private theorem row4416 : Cert 24 4416 32 := ⟨by decide +kernel⟩
private theorem row4448 : Cert 24 4448 32 := ⟨by decide +kernel⟩
private theorem row4480 : Cert 24 4480 32 := ⟨by decide +kernel⟩
private theorem row4512 : Cert 24 4512 32 := ⟨by decide +kernel⟩
private theorem row4544 : Cert 24 4544 32 := ⟨by decide +kernel⟩
private theorem row4576 : Cert 24 4576 32 := ⟨by decide +kernel⟩
private theorem row4608 : Cert 24 4608 32 := ⟨by decide +kernel⟩
private theorem row4640 : Cert 24 4640 32 := ⟨by decide +kernel⟩
private theorem row4672 : Cert 24 4672 32 := ⟨by decide +kernel⟩
private theorem row4704 : Cert 24 4704 32 := ⟨by decide +kernel⟩
private theorem row4736 : Cert 24 4736 32 := ⟨by decide +kernel⟩
private theorem row4768 : Cert 24 4768 32 := ⟨by decide +kernel⟩
private theorem row4800 : Cert 24 4800 32 := ⟨by decide +kernel⟩
private theorem row4832 : Cert 24 4832 32 := ⟨by decide +kernel⟩
private theorem row4864 : Cert 24 4864 32 := ⟨by decide +kernel⟩
private theorem row4896 : Cert 24 4896 32 := ⟨by decide +kernel⟩
private theorem row4928 : Cert 24 4928 32 := ⟨by decide +kernel⟩
private theorem row4960 : Cert 24 4960 32 := ⟨by decide +kernel⟩
private theorem row4992 : Cert 24 4992 32 := ⟨by decide +kernel⟩
private theorem row5024 : Cert 24 5024 32 := ⟨by decide +kernel⟩
private theorem row5056 : Cert 24 5056 32 := ⟨by decide +kernel⟩
private theorem row5088 : Cert 24 5088 32 := ⟨by decide +kernel⟩
theorem blockCFM24B4 : Cert 24 4096 1024 :=
  (cat (cat (cat (cat (cat row4096 row4128 rfl) (cat row4160 row4192 rfl) rfl) (cat (cat row4224 row4256 rfl) (cat row4288 row4320 rfl) rfl) rfl) (cat (cat (cat row4352 row4384 rfl) (cat row4416 row4448 rfl) rfl) (cat (cat row4480 row4512 rfl) (cat row4544 row4576 rfl) rfl) rfl) rfl) (cat (cat (cat (cat row4608 row4640 rfl) (cat row4672 row4704 rfl) rfl) (cat (cat row4736 row4768 rfl) (cat row4800 row4832 rfl) rfl) rfl) (cat (cat (cat row4864 row4896 rfl) (cat row4928 row4960 rfl) rfl) (cat (cat row4992 row5024 rfl) (cat row5056 row5088 rfl) rfl) rfl) rfl) rfl)
end SmallCF
