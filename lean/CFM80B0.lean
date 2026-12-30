import CFJoin

namespace SmallCF
set_option maxHeartbeats 80000000
set_option maxRecDepth 30000
set_option Elab.async false
private theorem row0 : Cert 80 0 32 := ⟨by decide +kernel⟩
private theorem row32 : Cert 80 32 32 := ⟨by decide +kernel⟩
private theorem row64 : Cert 80 64 32 := ⟨by decide +kernel⟩
private theorem row96 : Cert 80 96 32 := ⟨by decide +kernel⟩
private theorem row128 : Cert 80 128 32 := ⟨by decide +kernel⟩
private theorem row160 : Cert 80 160 32 := ⟨by decide +kernel⟩
private theorem row192 : Cert 80 192 32 := ⟨by decide +kernel⟩
private theorem row224 : Cert 80 224 32 := ⟨by decide +kernel⟩
private theorem row256 : Cert 80 256 32 := ⟨by decide +kernel⟩
private theorem row288 : Cert 80 288 32 := ⟨by decide +kernel⟩
private theorem row320 : Cert 80 320 32 := ⟨by decide +kernel⟩
private theorem row352 : Cert 80 352 32 := ⟨by decide +kernel⟩
private theorem row384 : Cert 80 384 32 := ⟨by decide +kernel⟩
private theorem row416 : Cert 80 416 32 := ⟨by decide +kernel⟩
private theorem row448 : Cert 80 448 32 := ⟨by decide +kernel⟩
private theorem row480 : Cert 80 480 32 := ⟨by decide +kernel⟩
private theorem row512 : Cert 80 512 32 := ⟨by decide +kernel⟩
private theorem row544 : Cert 80 544 32 := ⟨by decide +kernel⟩
private theorem row576 : Cert 80 576 32 := ⟨by decide +kernel⟩
private theorem row608 : Cert 80 608 32 := ⟨by decide +kernel⟩
private theorem row640 : Cert 80 640 32 := ⟨by decide +kernel⟩
private theorem row672 : Cert 80 672 32 := ⟨by decide +kernel⟩
private theorem row704 : Cert 80 704 32 := ⟨by decide +kernel⟩
private theorem row736 : Cert 80 736 32 := ⟨by decide +kernel⟩
private theorem row768 : Cert 80 768 32 := ⟨by decide +kernel⟩
private theorem row800 : Cert 80 800 32 := ⟨by decide +kernel⟩
private theorem row832 : Cert 80 832 32 := ⟨by decide +kernel⟩
private theorem row864 : Cert 80 864 32 := ⟨by decide +kernel⟩
private theorem row896 : Cert 80 896 32 := ⟨by decide +kernel⟩
private theorem row928 : Cert 80 928 32 := ⟨by decide +kernel⟩
private theorem row960 : Cert 80 960 32 := ⟨by decide +kernel⟩
private theorem row992 : Cert 80 992 32 := ⟨by decide +kernel⟩
theorem blockCFM80B0 : Cert 80 0 1024 :=
  (cat (cat (cat (cat (cat row0 row32 rfl) (cat row64 row96 rfl) rfl) (cat (cat row128 row160 rfl) (cat row192 row224 rfl) rfl) rfl) (cat (cat (cat row256 row288 rfl) (cat row320 row352 rfl) rfl) (cat (cat row384 row416 rfl) (cat row448 row480 rfl) rfl) rfl) rfl) (cat (cat (cat (cat row512 row544 rfl) (cat row576 row608 rfl) rfl) (cat (cat row640 row672 rfl) (cat row704 row736 rfl) rfl) rfl) (cat (cat (cat row768 row800 rfl) (cat row832 row864 rfl) rfl) (cat (cat row896 row928 rfl) (cat row960 row992 rfl) rfl) rfl) rfl) rfl)
end SmallCF
