import CFJoin

namespace SmallCF
set_option maxHeartbeats 80000000
set_option maxRecDepth 30000
set_option Elab.async false
private theorem row4096 : Cert 63 4096 32 := ⟨by decide +kernel⟩
private theorem row4128 : Cert 63 4128 32 := ⟨by decide +kernel⟩
private theorem row4160 : Cert 63 4160 32 := ⟨by decide +kernel⟩
private theorem row4192 : Cert 63 4192 32 := ⟨by decide +kernel⟩
private theorem row4224 : Cert 63 4224 32 := ⟨by decide +kernel⟩
private theorem row4256 : Cert 63 4256 32 := ⟨by decide +kernel⟩
private theorem row4288 : Cert 63 4288 32 := ⟨by decide +kernel⟩
private theorem row4320 : Cert 63 4320 32 := ⟨by decide +kernel⟩
private theorem row4352 : Cert 63 4352 32 := ⟨by decide +kernel⟩
private theorem row4384 : Cert 63 4384 32 := ⟨by decide +kernel⟩
private theorem row4416 : Cert 63 4416 32 := ⟨by decide +kernel⟩
private theorem row4448 : Cert 63 4448 32 := ⟨by decide +kernel⟩
private theorem row4480 : Cert 63 4480 32 := ⟨by decide +kernel⟩
private theorem row4512 : Cert 63 4512 32 := ⟨by decide +kernel⟩
private theorem row4544 : Cert 63 4544 32 := ⟨by decide +kernel⟩
private theorem row4576 : Cert 63 4576 32 := ⟨by decide +kernel⟩
private theorem row4608 : Cert 63 4608 32 := ⟨by decide +kernel⟩
private theorem row4640 : Cert 63 4640 32 := ⟨by decide +kernel⟩
private theorem row4672 : Cert 63 4672 32 := ⟨by decide +kernel⟩
private theorem row4704 : Cert 63 4704 32 := ⟨by decide +kernel⟩
private theorem row4736 : Cert 63 4736 32 := ⟨by decide +kernel⟩
private theorem row4768 : Cert 63 4768 32 := ⟨by decide +kernel⟩
private theorem row4800 : Cert 63 4800 32 := ⟨by decide +kernel⟩
private theorem row4832 : Cert 63 4832 32 := ⟨by decide +kernel⟩
private theorem row4864 : Cert 63 4864 32 := ⟨by decide +kernel⟩
private theorem row4896 : Cert 63 4896 32 := ⟨by decide +kernel⟩
private theorem row4928 : Cert 63 4928 32 := ⟨by decide +kernel⟩
private theorem row4960 : Cert 63 4960 32 := ⟨by decide +kernel⟩
private theorem row4992 : Cert 63 4992 32 := ⟨by decide +kernel⟩
private theorem row5024 : Cert 63 5024 32 := ⟨by decide +kernel⟩
private theorem row5056 : Cert 63 5056 32 := ⟨by decide +kernel⟩
private theorem row5088 : Cert 63 5088 32 := ⟨by decide +kernel⟩
theorem blockCFM63B4 : Cert 63 4096 1024 :=
  (cat (cat (cat (cat (cat row4096 row4128 rfl) (cat row4160 row4192 rfl) rfl) (cat (cat row4224 row4256 rfl) (cat row4288 row4320 rfl) rfl) rfl) (cat (cat (cat row4352 row4384 rfl) (cat row4416 row4448 rfl) rfl) (cat (cat row4480 row4512 rfl) (cat row4544 row4576 rfl) rfl) rfl) rfl) (cat (cat (cat (cat row4608 row4640 rfl) (cat row4672 row4704 rfl) rfl) (cat (cat row4736 row4768 rfl) (cat row4800 row4832 rfl) rfl) rfl) (cat (cat (cat row4864 row4896 rfl) (cat row4928 row4960 rfl) rfl) (cat (cat row4992 row5024 rfl) (cat row5056 row5088 rfl) rfl) rfl) rfl) rfl)
end SmallCF
