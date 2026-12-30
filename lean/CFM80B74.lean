import CFJoin

namespace SmallCF
set_option maxHeartbeats 80000000
set_option maxRecDepth 30000
set_option Elab.async false
private theorem row75776 : Cert 80 75776 32 := ⟨by decide +kernel⟩
private theorem row75808 : Cert 80 75808 32 := ⟨by decide +kernel⟩
private theorem row75840 : Cert 80 75840 32 := ⟨by decide +kernel⟩
private theorem row75872 : Cert 80 75872 32 := ⟨by decide +kernel⟩
private theorem row75904 : Cert 80 75904 32 := ⟨by decide +kernel⟩
private theorem row75936 : Cert 80 75936 32 := ⟨by decide +kernel⟩
private theorem row75968 : Cert 80 75968 32 := ⟨by decide +kernel⟩
private theorem row76000 : Cert 80 76000 32 := ⟨by decide +kernel⟩
private theorem row76032 : Cert 80 76032 32 := ⟨by decide +kernel⟩
private theorem row76064 : Cert 80 76064 32 := ⟨by decide +kernel⟩
private theorem row76096 : Cert 80 76096 32 := ⟨by decide +kernel⟩
private theorem row76128 : Cert 80 76128 32 := ⟨by decide +kernel⟩
private theorem row76160 : Cert 80 76160 32 := ⟨by decide +kernel⟩
private theorem row76192 : Cert 80 76192 32 := ⟨by decide +kernel⟩
private theorem row76224 : Cert 80 76224 32 := ⟨by decide +kernel⟩
private theorem row76256 : Cert 80 76256 32 := ⟨by decide +kernel⟩
private theorem row76288 : Cert 80 76288 32 := ⟨by decide +kernel⟩
private theorem row76320 : Cert 80 76320 32 := ⟨by decide +kernel⟩
private theorem row76352 : Cert 80 76352 32 := ⟨by decide +kernel⟩
private theorem row76384 : Cert 80 76384 32 := ⟨by decide +kernel⟩
private theorem row76416 : Cert 80 76416 32 := ⟨by decide +kernel⟩
private theorem row76448 : Cert 80 76448 32 := ⟨by decide +kernel⟩
private theorem row76480 : Cert 80 76480 32 := ⟨by decide +kernel⟩
private theorem row76512 : Cert 80 76512 32 := ⟨by decide +kernel⟩
private theorem row76544 : Cert 80 76544 32 := ⟨by decide +kernel⟩
private theorem row76576 : Cert 80 76576 32 := ⟨by decide +kernel⟩
private theorem row76608 : Cert 80 76608 32 := ⟨by decide +kernel⟩
private theorem row76640 : Cert 80 76640 32 := ⟨by decide +kernel⟩
private theorem row76672 : Cert 80 76672 32 := ⟨by decide +kernel⟩
private theorem row76704 : Cert 80 76704 32 := ⟨by decide +kernel⟩
private theorem row76736 : Cert 80 76736 32 := ⟨by decide +kernel⟩
private theorem row76768 : Cert 80 76768 32 := ⟨by decide +kernel⟩
theorem blockCFM80B74 : Cert 80 75776 1024 :=
  (cat (cat (cat (cat (cat row75776 row75808 rfl) (cat row75840 row75872 rfl) rfl) (cat (cat row75904 row75936 rfl) (cat row75968 row76000 rfl) rfl) rfl) (cat (cat (cat row76032 row76064 rfl) (cat row76096 row76128 rfl) rfl) (cat (cat row76160 row76192 rfl) (cat row76224 row76256 rfl) rfl) rfl) rfl) (cat (cat (cat (cat row76288 row76320 rfl) (cat row76352 row76384 rfl) rfl) (cat (cat row76416 row76448 rfl) (cat row76480 row76512 rfl) rfl) rfl) (cat (cat (cat row76544 row76576 rfl) (cat row76608 row76640 rfl) rfl) (cat (cat row76672 row76704 rfl) (cat row76736 row76768 rfl) rfl) rfl) rfl) rfl)
end SmallCF
