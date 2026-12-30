import CFJoin

namespace SmallCF
set_option maxHeartbeats 80000000
set_option maxRecDepth 30000
set_option Elab.async false
private theorem row99328 : Cert 80 99328 32 := ⟨by decide +kernel⟩
private theorem row99360 : Cert 80 99360 32 := ⟨by decide +kernel⟩
private theorem row99392 : Cert 80 99392 32 := ⟨by decide +kernel⟩
private theorem row99424 : Cert 80 99424 32 := ⟨by decide +kernel⟩
private theorem row99456 : Cert 80 99456 32 := ⟨by decide +kernel⟩
private theorem row99488 : Cert 80 99488 32 := ⟨by decide +kernel⟩
private theorem row99520 : Cert 80 99520 32 := ⟨by decide +kernel⟩
private theorem row99552 : Cert 80 99552 32 := ⟨by decide +kernel⟩
private theorem row99584 : Cert 80 99584 32 := ⟨by decide +kernel⟩
private theorem row99616 : Cert 80 99616 32 := ⟨by decide +kernel⟩
private theorem row99648 : Cert 80 99648 32 := ⟨by decide +kernel⟩
private theorem row99680 : Cert 80 99680 32 := ⟨by decide +kernel⟩
private theorem row99712 : Cert 80 99712 32 := ⟨by decide +kernel⟩
private theorem row99744 : Cert 80 99744 32 := ⟨by decide +kernel⟩
private theorem row99776 : Cert 80 99776 32 := ⟨by decide +kernel⟩
private theorem row99808 : Cert 80 99808 32 := ⟨by decide +kernel⟩
private theorem row99840 : Cert 80 99840 32 := ⟨by decide +kernel⟩
private theorem row99872 : Cert 80 99872 32 := ⟨by decide +kernel⟩
private theorem row99904 : Cert 80 99904 32 := ⟨by decide +kernel⟩
private theorem row99936 : Cert 80 99936 32 := ⟨by decide +kernel⟩
private theorem row99968 : Cert 80 99968 32 := ⟨by decide +kernel⟩
private theorem row100000 : Cert 80 100000 32 := ⟨by decide +kernel⟩
private theorem row100032 : Cert 80 100032 32 := ⟨by decide +kernel⟩
private theorem row100064 : Cert 80 100064 32 := ⟨by decide +kernel⟩
private theorem row100096 : Cert 80 100096 32 := ⟨by decide +kernel⟩
private theorem row100128 : Cert 80 100128 32 := ⟨by decide +kernel⟩
private theorem row100160 : Cert 80 100160 32 := ⟨by decide +kernel⟩
private theorem row100192 : Cert 80 100192 32 := ⟨by decide +kernel⟩
private theorem row100224 : Cert 80 100224 32 := ⟨by decide +kernel⟩
private theorem row100256 : Cert 80 100256 32 := ⟨by decide +kernel⟩
private theorem row100288 : Cert 80 100288 32 := ⟨by decide +kernel⟩
private theorem row100320 : Cert 80 100320 32 := ⟨by decide +kernel⟩
theorem blockCFM80B97 : Cert 80 99328 1024 :=
  (cat (cat (cat (cat (cat row99328 row99360 rfl) (cat row99392 row99424 rfl) rfl) (cat (cat row99456 row99488 rfl) (cat row99520 row99552 rfl) rfl) rfl) (cat (cat (cat row99584 row99616 rfl) (cat row99648 row99680 rfl) rfl) (cat (cat row99712 row99744 rfl) (cat row99776 row99808 rfl) rfl) rfl) rfl) (cat (cat (cat (cat row99840 row99872 rfl) (cat row99904 row99936 rfl) rfl) (cat (cat row99968 row100000 rfl) (cat row100032 row100064 rfl) rfl) rfl) (cat (cat (cat row100096 row100128 rfl) (cat row100160 row100192 rfl) rfl) (cat (cat row100224 row100256 rfl) (cat row100288 row100320 rfl) rfl) rfl) rfl) rfl)
end SmallCF
