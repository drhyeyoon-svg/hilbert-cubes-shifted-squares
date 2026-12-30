import CFJoin

namespace SmallCF
set_option maxHeartbeats 80000000
set_option maxRecDepth 30000
set_option Elab.async false
private theorem row23552 : Cert 99 23552 32 := ⟨by decide +kernel⟩
private theorem row23584 : Cert 99 23584 32 := ⟨by decide +kernel⟩
private theorem row23616 : Cert 99 23616 32 := ⟨by decide +kernel⟩
private theorem row23648 : Cert 99 23648 32 := ⟨by decide +kernel⟩
private theorem row23680 : Cert 99 23680 32 := ⟨by decide +kernel⟩
private theorem row23712 : Cert 99 23712 32 := ⟨by decide +kernel⟩
private theorem row23744 : Cert 99 23744 32 := ⟨by decide +kernel⟩
private theorem row23776 : Cert 99 23776 32 := ⟨by decide +kernel⟩
private theorem row23808 : Cert 99 23808 32 := ⟨by decide +kernel⟩
private theorem row23840 : Cert 99 23840 32 := ⟨by decide +kernel⟩
private theorem row23872 : Cert 99 23872 32 := ⟨by decide +kernel⟩
private theorem row23904 : Cert 99 23904 32 := ⟨by decide +kernel⟩
private theorem row23936 : Cert 99 23936 32 := ⟨by decide +kernel⟩
private theorem row23968 : Cert 99 23968 32 := ⟨by decide +kernel⟩
private theorem row24000 : Cert 99 24000 32 := ⟨by decide +kernel⟩
private theorem row24032 : Cert 99 24032 32 := ⟨by decide +kernel⟩
private theorem row24064 : Cert 99 24064 32 := ⟨by decide +kernel⟩
private theorem row24096 : Cert 99 24096 32 := ⟨by decide +kernel⟩
private theorem row24128 : Cert 99 24128 32 := ⟨by decide +kernel⟩
private theorem row24160 : Cert 99 24160 32 := ⟨by decide +kernel⟩
private theorem row24192 : Cert 99 24192 32 := ⟨by decide +kernel⟩
private theorem row24224 : Cert 99 24224 32 := ⟨by decide +kernel⟩
private theorem row24256 : Cert 99 24256 32 := ⟨by decide +kernel⟩
private theorem row24288 : Cert 99 24288 32 := ⟨by decide +kernel⟩
private theorem row24320 : Cert 99 24320 32 := ⟨by decide +kernel⟩
private theorem row24352 : Cert 99 24352 32 := ⟨by decide +kernel⟩
private theorem row24384 : Cert 99 24384 32 := ⟨by decide +kernel⟩
private theorem row24416 : Cert 99 24416 32 := ⟨by decide +kernel⟩
private theorem row24448 : Cert 99 24448 32 := ⟨by decide +kernel⟩
private theorem row24480 : Cert 99 24480 32 := ⟨by decide +kernel⟩
private theorem row24512 : Cert 99 24512 32 := ⟨by decide +kernel⟩
private theorem row24544 : Cert 99 24544 32 := ⟨by decide +kernel⟩
theorem blockCFM99B23 : Cert 99 23552 1024 :=
  (cat (cat (cat (cat (cat row23552 row23584 rfl) (cat row23616 row23648 rfl) rfl) (cat (cat row23680 row23712 rfl) (cat row23744 row23776 rfl) rfl) rfl) (cat (cat (cat row23808 row23840 rfl) (cat row23872 row23904 rfl) rfl) (cat (cat row23936 row23968 rfl) (cat row24000 row24032 rfl) rfl) rfl) rfl) (cat (cat (cat (cat row24064 row24096 rfl) (cat row24128 row24160 rfl) rfl) (cat (cat row24192 row24224 rfl) (cat row24256 row24288 rfl) rfl) rfl) (cat (cat (cat row24320 row24352 rfl) (cat row24384 row24416 rfl) rfl) (cat (cat row24448 row24480 rfl) (cat row24512 row24544 rfl) rfl) rfl) rfl) rfl)
end SmallCF
