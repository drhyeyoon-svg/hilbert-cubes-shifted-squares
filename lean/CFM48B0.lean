import CFJoin

namespace SmallCF
set_option maxHeartbeats 80000000
set_option maxRecDepth 30000
set_option Elab.async false
private theorem row0 : Cert 48 0 32 := ⟨by decide +kernel⟩
private theorem row32 : Cert 48 32 32 := ⟨by decide +kernel⟩
private theorem row64 : Cert 48 64 32 := ⟨by decide +kernel⟩
private theorem row96 : Cert 48 96 32 := ⟨by decide +kernel⟩
private theorem row128 : Cert 48 128 32 := ⟨by decide +kernel⟩
private theorem row160 : Cert 48 160 32 := ⟨by decide +kernel⟩
private theorem row192 : Cert 48 192 32 := ⟨by decide +kernel⟩
private theorem row224 : Cert 48 224 32 := ⟨by decide +kernel⟩
private theorem row256 : Cert 48 256 32 := ⟨by decide +kernel⟩
private theorem row288 : Cert 48 288 32 := ⟨by decide +kernel⟩
private theorem row320 : Cert 48 320 32 := ⟨by decide +kernel⟩
private theorem row352 : Cert 48 352 32 := ⟨by decide +kernel⟩
private theorem row384 : Cert 48 384 32 := ⟨by decide +kernel⟩
private theorem row416 : Cert 48 416 32 := ⟨by decide +kernel⟩
private theorem row448 : Cert 48 448 32 := ⟨by decide +kernel⟩
private theorem row480 : Cert 48 480 32 := ⟨by decide +kernel⟩
private theorem row512 : Cert 48 512 32 := ⟨by decide +kernel⟩
private theorem row544 : Cert 48 544 32 := ⟨by decide +kernel⟩
private theorem row576 : Cert 48 576 32 := ⟨by decide +kernel⟩
private theorem row608 : Cert 48 608 32 := ⟨by decide +kernel⟩
private theorem row640 : Cert 48 640 32 := ⟨by decide +kernel⟩
private theorem row672 : Cert 48 672 32 := ⟨by decide +kernel⟩
private theorem row704 : Cert 48 704 32 := ⟨by decide +kernel⟩
private theorem row736 : Cert 48 736 32 := ⟨by decide +kernel⟩
private theorem row768 : Cert 48 768 32 := ⟨by decide +kernel⟩
private theorem row800 : Cert 48 800 32 := ⟨by decide +kernel⟩
private theorem row832 : Cert 48 832 32 := ⟨by decide +kernel⟩
private theorem row864 : Cert 48 864 32 := ⟨by decide +kernel⟩
private theorem row896 : Cert 48 896 32 := ⟨by decide +kernel⟩
private theorem row928 : Cert 48 928 32 := ⟨by decide +kernel⟩
private theorem row960 : Cert 48 960 32 := ⟨by decide +kernel⟩
private theorem row992 : Cert 48 992 32 := ⟨by decide +kernel⟩
theorem blockCFM48B0 : Cert 48 0 1024 :=
  (cat (cat (cat (cat (cat row0 row32 rfl) (cat row64 row96 rfl) rfl) (cat (cat row128 row160 rfl) (cat row192 row224 rfl) rfl) rfl) (cat (cat (cat row256 row288 rfl) (cat row320 row352 rfl) rfl) (cat (cat row384 row416 rfl) (cat row448 row480 rfl) rfl) rfl) rfl) (cat (cat (cat (cat row512 row544 rfl) (cat row576 row608 rfl) rfl) (cat (cat row640 row672 rfl) (cat row704 row736 rfl) rfl) rfl) (cat (cat (cat row768 row800 rfl) (cat row832 row864 rfl) rfl) (cat (cat row896 row928 rfl) (cat row960 row992 rfl) rfl) rfl) rfl) rfl)
end SmallCF
