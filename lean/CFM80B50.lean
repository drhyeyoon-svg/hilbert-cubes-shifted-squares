import CFJoin

namespace SmallCF
set_option maxHeartbeats 80000000
set_option maxRecDepth 30000
set_option Elab.async false
private theorem row51200 : Cert 80 51200 32 := ⟨by decide +kernel⟩
private theorem row51232 : Cert 80 51232 32 := ⟨by decide +kernel⟩
private theorem row51264 : Cert 80 51264 32 := ⟨by decide +kernel⟩
private theorem row51296 : Cert 80 51296 32 := ⟨by decide +kernel⟩
private theorem row51328 : Cert 80 51328 32 := ⟨by decide +kernel⟩
private theorem row51360 : Cert 80 51360 32 := ⟨by decide +kernel⟩
private theorem row51392 : Cert 80 51392 32 := ⟨by decide +kernel⟩
private theorem row51424 : Cert 80 51424 32 := ⟨by decide +kernel⟩
private theorem row51456 : Cert 80 51456 32 := ⟨by decide +kernel⟩
private theorem row51488 : Cert 80 51488 32 := ⟨by decide +kernel⟩
private theorem row51520 : Cert 80 51520 32 := ⟨by decide +kernel⟩
private theorem row51552 : Cert 80 51552 32 := ⟨by decide +kernel⟩
private theorem row51584 : Cert 80 51584 32 := ⟨by decide +kernel⟩
private theorem row51616 : Cert 80 51616 32 := ⟨by decide +kernel⟩
private theorem row51648 : Cert 80 51648 32 := ⟨by decide +kernel⟩
private theorem row51680 : Cert 80 51680 32 := ⟨by decide +kernel⟩
private theorem row51712 : Cert 80 51712 32 := ⟨by decide +kernel⟩
private theorem row51744 : Cert 80 51744 32 := ⟨by decide +kernel⟩
private theorem row51776 : Cert 80 51776 32 := ⟨by decide +kernel⟩
private theorem row51808 : Cert 80 51808 32 := ⟨by decide +kernel⟩
private theorem row51840 : Cert 80 51840 32 := ⟨by decide +kernel⟩
private theorem row51872 : Cert 80 51872 32 := ⟨by decide +kernel⟩
private theorem row51904 : Cert 80 51904 32 := ⟨by decide +kernel⟩
private theorem row51936 : Cert 80 51936 32 := ⟨by decide +kernel⟩
private theorem row51968 : Cert 80 51968 32 := ⟨by decide +kernel⟩
private theorem row52000 : Cert 80 52000 32 := ⟨by decide +kernel⟩
private theorem row52032 : Cert 80 52032 32 := ⟨by decide +kernel⟩
private theorem row52064 : Cert 80 52064 32 := ⟨by decide +kernel⟩
private theorem row52096 : Cert 80 52096 32 := ⟨by decide +kernel⟩
private theorem row52128 : Cert 80 52128 32 := ⟨by decide +kernel⟩
private theorem row52160 : Cert 80 52160 32 := ⟨by decide +kernel⟩
private theorem row52192 : Cert 80 52192 32 := ⟨by decide +kernel⟩
theorem blockCFM80B50 : Cert 80 51200 1024 :=
  (cat (cat (cat (cat (cat row51200 row51232 rfl) (cat row51264 row51296 rfl) rfl) (cat (cat row51328 row51360 rfl) (cat row51392 row51424 rfl) rfl) rfl) (cat (cat (cat row51456 row51488 rfl) (cat row51520 row51552 rfl) rfl) (cat (cat row51584 row51616 rfl) (cat row51648 row51680 rfl) rfl) rfl) rfl) (cat (cat (cat (cat row51712 row51744 rfl) (cat row51776 row51808 rfl) rfl) (cat (cat row51840 row51872 rfl) (cat row51904 row51936 rfl) rfl) rfl) (cat (cat (cat row51968 row52000 rfl) (cat row52032 row52064 rfl) rfl) (cat (cat row52096 row52128 rfl) (cat row52160 row52192 rfl) rfl) rfl) rfl) rfl)
end SmallCF
