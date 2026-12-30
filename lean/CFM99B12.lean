import CFJoin

namespace SmallCF
set_option maxHeartbeats 80000000
set_option maxRecDepth 30000
set_option Elab.async false
private theorem row12288 : Cert 99 12288 32 := ⟨by decide +kernel⟩
private theorem row12320 : Cert 99 12320 32 := ⟨by decide +kernel⟩
private theorem row12352 : Cert 99 12352 32 := ⟨by decide +kernel⟩
private theorem row12384 : Cert 99 12384 32 := ⟨by decide +kernel⟩
private theorem row12416 : Cert 99 12416 32 := ⟨by decide +kernel⟩
private theorem row12448 : Cert 99 12448 32 := ⟨by decide +kernel⟩
private theorem row12480 : Cert 99 12480 32 := ⟨by decide +kernel⟩
private theorem row12512 : Cert 99 12512 32 := ⟨by decide +kernel⟩
private theorem row12544 : Cert 99 12544 32 := ⟨by decide +kernel⟩
private theorem row12576 : Cert 99 12576 32 := ⟨by decide +kernel⟩
private theorem row12608 : Cert 99 12608 32 := ⟨by decide +kernel⟩
private theorem row12640 : Cert 99 12640 32 := ⟨by decide +kernel⟩
private theorem row12672 : Cert 99 12672 32 := ⟨by decide +kernel⟩
private theorem row12704 : Cert 99 12704 32 := ⟨by decide +kernel⟩
private theorem row12736 : Cert 99 12736 32 := ⟨by decide +kernel⟩
private theorem row12768 : Cert 99 12768 32 := ⟨by decide +kernel⟩
private theorem row12800 : Cert 99 12800 32 := ⟨by decide +kernel⟩
private theorem row12832 : Cert 99 12832 32 := ⟨by decide +kernel⟩
private theorem row12864 : Cert 99 12864 32 := ⟨by decide +kernel⟩
private theorem row12896 : Cert 99 12896 32 := ⟨by decide +kernel⟩
private theorem row12928 : Cert 99 12928 32 := ⟨by decide +kernel⟩
private theorem row12960 : Cert 99 12960 32 := ⟨by decide +kernel⟩
private theorem row12992 : Cert 99 12992 32 := ⟨by decide +kernel⟩
private theorem row13024 : Cert 99 13024 32 := ⟨by decide +kernel⟩
private theorem row13056 : Cert 99 13056 32 := ⟨by decide +kernel⟩
private theorem row13088 : Cert 99 13088 32 := ⟨by decide +kernel⟩
private theorem row13120 : Cert 99 13120 32 := ⟨by decide +kernel⟩
private theorem row13152 : Cert 99 13152 32 := ⟨by decide +kernel⟩
private theorem row13184 : Cert 99 13184 32 := ⟨by decide +kernel⟩
private theorem row13216 : Cert 99 13216 32 := ⟨by decide +kernel⟩
private theorem row13248 : Cert 99 13248 32 := ⟨by decide +kernel⟩
private theorem row13280 : Cert 99 13280 32 := ⟨by decide +kernel⟩
theorem blockCFM99B12 : Cert 99 12288 1024 :=
  (cat (cat (cat (cat (cat row12288 row12320 rfl) (cat row12352 row12384 rfl) rfl) (cat (cat row12416 row12448 rfl) (cat row12480 row12512 rfl) rfl) rfl) (cat (cat (cat row12544 row12576 rfl) (cat row12608 row12640 rfl) rfl) (cat (cat row12672 row12704 rfl) (cat row12736 row12768 rfl) rfl) rfl) rfl) (cat (cat (cat (cat row12800 row12832 rfl) (cat row12864 row12896 rfl) rfl) (cat (cat row12928 row12960 rfl) (cat row12992 row13024 rfl) rfl) rfl) (cat (cat (cat row13056 row13088 rfl) (cat row13120 row13152 rfl) rfl) (cat (cat row13184 row13216 rfl) (cat row13248 row13280 rfl) rfl) rfl) rfl) rfl)
end SmallCF
