import CFJoin

namespace SmallCF
set_option maxHeartbeats 80000000
set_option maxRecDepth 30000
set_option Elab.async false
private theorem row0 : Cert 15 0 32 := ⟨by decide +kernel⟩
private theorem row32 : Cert 15 32 32 := ⟨by decide +kernel⟩
private theorem row64 : Cert 15 64 32 := ⟨by decide +kernel⟩
private theorem row96 : Cert 15 96 32 := ⟨by decide +kernel⟩
private theorem row128 : Cert 15 128 32 := ⟨by decide +kernel⟩
private theorem row160 : Cert 15 160 32 := ⟨by decide +kernel⟩
private theorem row192 : Cert 15 192 32 := ⟨by decide +kernel⟩
private theorem row224 : Cert 15 224 32 := ⟨by decide +kernel⟩
private theorem row256 : Cert 15 256 32 := ⟨by decide +kernel⟩
private theorem row288 : Cert 15 288 32 := ⟨by decide +kernel⟩
private theorem row320 : Cert 15 320 32 := ⟨by decide +kernel⟩
private theorem row352 : Cert 15 352 32 := ⟨by decide +kernel⟩
private theorem row384 : Cert 15 384 32 := ⟨by decide +kernel⟩
private theorem row416 : Cert 15 416 32 := ⟨by decide +kernel⟩
private theorem row448 : Cert 15 448 32 := ⟨by decide +kernel⟩
private theorem row480 : Cert 15 480 32 := ⟨by decide +kernel⟩
private theorem row512 : Cert 15 512 32 := ⟨by decide +kernel⟩
private theorem row544 : Cert 15 544 32 := ⟨by decide +kernel⟩
private theorem row576 : Cert 15 576 32 := ⟨by decide +kernel⟩
private theorem row608 : Cert 15 608 32 := ⟨by decide +kernel⟩
private theorem row640 : Cert 15 640 32 := ⟨by decide +kernel⟩
private theorem row672 : Cert 15 672 32 := ⟨by decide +kernel⟩
private theorem row704 : Cert 15 704 32 := ⟨by decide +kernel⟩
private theorem row736 : Cert 15 736 32 := ⟨by decide +kernel⟩
private theorem row768 : Cert 15 768 32 := ⟨by decide +kernel⟩
private theorem row800 : Cert 15 800 32 := ⟨by decide +kernel⟩
private theorem row832 : Cert 15 832 32 := ⟨by decide +kernel⟩
private theorem row864 : Cert 15 864 32 := ⟨by decide +kernel⟩
private theorem row896 : Cert 15 896 32 := ⟨by decide +kernel⟩
private theorem row928 : Cert 15 928 16 := ⟨by decide +kernel⟩
theorem blockCFM15B0 : Cert 15 0 944 :=
  (cat (cat (cat (cat row0 (cat row32 row64 rfl) rfl) (cat (cat row96 row128 rfl) (cat row160 row192 rfl) rfl) rfl) (cat (cat (cat row224 row256 rfl) (cat row288 row320 rfl) rfl) (cat (cat row352 row384 rfl) (cat row416 row448 rfl) rfl) rfl) rfl) (cat (cat (cat row480 (cat row512 row544 rfl) rfl) (cat (cat row576 row608 rfl) (cat row640 row672 rfl) rfl) rfl) (cat (cat (cat row704 row736 rfl) (cat row768 row800 rfl) rfl) (cat (cat row832 row864 rfl) (cat row896 row928 rfl) rfl) rfl) rfl) rfl)
end SmallCF
