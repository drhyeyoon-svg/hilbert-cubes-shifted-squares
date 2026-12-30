import CFJoin

namespace SmallCF
set_option maxHeartbeats 80000000
set_option maxRecDepth 30000
set_option Elab.async false
private theorem row31744 : Cert 99 31744 32 := ⟨by decide +kernel⟩
private theorem row31776 : Cert 99 31776 32 := ⟨by decide +kernel⟩
private theorem row31808 : Cert 99 31808 32 := ⟨by decide +kernel⟩
private theorem row31840 : Cert 99 31840 32 := ⟨by decide +kernel⟩
private theorem row31872 : Cert 99 31872 32 := ⟨by decide +kernel⟩
private theorem row31904 : Cert 99 31904 32 := ⟨by decide +kernel⟩
private theorem row31936 : Cert 99 31936 32 := ⟨by decide +kernel⟩
private theorem row31968 : Cert 99 31968 32 := ⟨by decide +kernel⟩
private theorem row32000 : Cert 99 32000 32 := ⟨by decide +kernel⟩
private theorem row32032 : Cert 99 32032 32 := ⟨by decide +kernel⟩
private theorem row32064 : Cert 99 32064 32 := ⟨by decide +kernel⟩
private theorem row32096 : Cert 99 32096 32 := ⟨by decide +kernel⟩
private theorem row32128 : Cert 99 32128 32 := ⟨by decide +kernel⟩
private theorem row32160 : Cert 99 32160 32 := ⟨by decide +kernel⟩
private theorem row32192 : Cert 99 32192 32 := ⟨by decide +kernel⟩
private theorem row32224 : Cert 99 32224 32 := ⟨by decide +kernel⟩
private theorem row32256 : Cert 99 32256 32 := ⟨by decide +kernel⟩
private theorem row32288 : Cert 99 32288 32 := ⟨by decide +kernel⟩
private theorem row32320 : Cert 99 32320 32 := ⟨by decide +kernel⟩
private theorem row32352 : Cert 99 32352 32 := ⟨by decide +kernel⟩
private theorem row32384 : Cert 99 32384 32 := ⟨by decide +kernel⟩
private theorem row32416 : Cert 99 32416 32 := ⟨by decide +kernel⟩
private theorem row32448 : Cert 99 32448 32 := ⟨by decide +kernel⟩
private theorem row32480 : Cert 99 32480 32 := ⟨by decide +kernel⟩
private theorem row32512 : Cert 99 32512 32 := ⟨by decide +kernel⟩
private theorem row32544 : Cert 99 32544 32 := ⟨by decide +kernel⟩
private theorem row32576 : Cert 99 32576 32 := ⟨by decide +kernel⟩
private theorem row32608 : Cert 99 32608 32 := ⟨by decide +kernel⟩
private theorem row32640 : Cert 99 32640 32 := ⟨by decide +kernel⟩
private theorem row32672 : Cert 99 32672 32 := ⟨by decide +kernel⟩
private theorem row32704 : Cert 99 32704 32 := ⟨by decide +kernel⟩
private theorem row32736 : Cert 99 32736 32 := ⟨by decide +kernel⟩
theorem blockCFM99B31 : Cert 99 31744 1024 :=
  (cat (cat (cat (cat (cat row31744 row31776 rfl) (cat row31808 row31840 rfl) rfl) (cat (cat row31872 row31904 rfl) (cat row31936 row31968 rfl) rfl) rfl) (cat (cat (cat row32000 row32032 rfl) (cat row32064 row32096 rfl) rfl) (cat (cat row32128 row32160 rfl) (cat row32192 row32224 rfl) rfl) rfl) rfl) (cat (cat (cat (cat row32256 row32288 rfl) (cat row32320 row32352 rfl) rfl) (cat (cat row32384 row32416 rfl) (cat row32448 row32480 rfl) rfl) rfl) (cat (cat (cat row32512 row32544 rfl) (cat row32576 row32608 rfl) rfl) (cat (cat row32640 row32672 rfl) (cat row32704 row32736 rfl) rfl) rfl) rfl) rfl)
end SmallCF
