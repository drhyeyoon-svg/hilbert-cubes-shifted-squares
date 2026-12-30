import CFJoin

namespace SmallCF
set_option maxHeartbeats 80000000
set_option maxRecDepth 30000
set_option Elab.async false
private theorem row13312 : Cert 99 13312 32 := ⟨by decide +kernel⟩
private theorem row13344 : Cert 99 13344 32 := ⟨by decide +kernel⟩
private theorem row13376 : Cert 99 13376 32 := ⟨by decide +kernel⟩
private theorem row13408 : Cert 99 13408 32 := ⟨by decide +kernel⟩
private theorem row13440 : Cert 99 13440 32 := ⟨by decide +kernel⟩
private theorem row13472 : Cert 99 13472 32 := ⟨by decide +kernel⟩
private theorem row13504 : Cert 99 13504 32 := ⟨by decide +kernel⟩
private theorem row13536 : Cert 99 13536 32 := ⟨by decide +kernel⟩
private theorem row13568 : Cert 99 13568 32 := ⟨by decide +kernel⟩
private theorem row13600 : Cert 99 13600 32 := ⟨by decide +kernel⟩
private theorem row13632 : Cert 99 13632 32 := ⟨by decide +kernel⟩
private theorem row13664 : Cert 99 13664 32 := ⟨by decide +kernel⟩
private theorem row13696 : Cert 99 13696 32 := ⟨by decide +kernel⟩
private theorem row13728 : Cert 99 13728 32 := ⟨by decide +kernel⟩
private theorem row13760 : Cert 99 13760 32 := ⟨by decide +kernel⟩
private theorem row13792 : Cert 99 13792 32 := ⟨by decide +kernel⟩
private theorem row13824 : Cert 99 13824 32 := ⟨by decide +kernel⟩
private theorem row13856 : Cert 99 13856 32 := ⟨by decide +kernel⟩
private theorem row13888 : Cert 99 13888 32 := ⟨by decide +kernel⟩
private theorem row13920 : Cert 99 13920 32 := ⟨by decide +kernel⟩
private theorem row13952 : Cert 99 13952 32 := ⟨by decide +kernel⟩
private theorem row13984 : Cert 99 13984 32 := ⟨by decide +kernel⟩
private theorem row14016 : Cert 99 14016 32 := ⟨by decide +kernel⟩
private theorem row14048 : Cert 99 14048 32 := ⟨by decide +kernel⟩
private theorem row14080 : Cert 99 14080 32 := ⟨by decide +kernel⟩
private theorem row14112 : Cert 99 14112 32 := ⟨by decide +kernel⟩
private theorem row14144 : Cert 99 14144 32 := ⟨by decide +kernel⟩
private theorem row14176 : Cert 99 14176 32 := ⟨by decide +kernel⟩
private theorem row14208 : Cert 99 14208 32 := ⟨by decide +kernel⟩
private theorem row14240 : Cert 99 14240 32 := ⟨by decide +kernel⟩
private theorem row14272 : Cert 99 14272 32 := ⟨by decide +kernel⟩
private theorem row14304 : Cert 99 14304 32 := ⟨by decide +kernel⟩
theorem blockCFM99B13 : Cert 99 13312 1024 :=
  (cat (cat (cat (cat (cat row13312 row13344 rfl) (cat row13376 row13408 rfl) rfl) (cat (cat row13440 row13472 rfl) (cat row13504 row13536 rfl) rfl) rfl) (cat (cat (cat row13568 row13600 rfl) (cat row13632 row13664 rfl) rfl) (cat (cat row13696 row13728 rfl) (cat row13760 row13792 rfl) rfl) rfl) rfl) (cat (cat (cat (cat row13824 row13856 rfl) (cat row13888 row13920 rfl) rfl) (cat (cat row13952 row13984 rfl) (cat row14016 row14048 rfl) rfl) rfl) (cat (cat (cat row14080 row14112 rfl) (cat row14144 row14176 rfl) rfl) (cat (cat row14208 row14240 rfl) (cat row14272 row14304 rfl) rfl) rfl) rfl) rfl)
end SmallCF
