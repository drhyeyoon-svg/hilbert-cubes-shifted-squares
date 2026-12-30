import CFJoin

namespace SmallCF
set_option maxHeartbeats 80000000
set_option maxRecDepth 30000
set_option Elab.async false
private theorem row55296 : Cert 80 55296 32 := ⟨by decide +kernel⟩
private theorem row55328 : Cert 80 55328 32 := ⟨by decide +kernel⟩
private theorem row55360 : Cert 80 55360 32 := ⟨by decide +kernel⟩
private theorem row55392 : Cert 80 55392 32 := ⟨by decide +kernel⟩
private theorem row55424 : Cert 80 55424 32 := ⟨by decide +kernel⟩
private theorem row55456 : Cert 80 55456 32 := ⟨by decide +kernel⟩
private theorem row55488 : Cert 80 55488 32 := ⟨by decide +kernel⟩
private theorem row55520 : Cert 80 55520 32 := ⟨by decide +kernel⟩
private theorem row55552 : Cert 80 55552 32 := ⟨by decide +kernel⟩
private theorem row55584 : Cert 80 55584 32 := ⟨by decide +kernel⟩
private theorem row55616 : Cert 80 55616 32 := ⟨by decide +kernel⟩
private theorem row55648 : Cert 80 55648 32 := ⟨by decide +kernel⟩
private theorem row55680 : Cert 80 55680 32 := ⟨by decide +kernel⟩
private theorem row55712 : Cert 80 55712 32 := ⟨by decide +kernel⟩
private theorem row55744 : Cert 80 55744 32 := ⟨by decide +kernel⟩
private theorem row55776 : Cert 80 55776 32 := ⟨by decide +kernel⟩
private theorem row55808 : Cert 80 55808 32 := ⟨by decide +kernel⟩
private theorem row55840 : Cert 80 55840 32 := ⟨by decide +kernel⟩
private theorem row55872 : Cert 80 55872 32 := ⟨by decide +kernel⟩
private theorem row55904 : Cert 80 55904 32 := ⟨by decide +kernel⟩
private theorem row55936 : Cert 80 55936 32 := ⟨by decide +kernel⟩
private theorem row55968 : Cert 80 55968 32 := ⟨by decide +kernel⟩
private theorem row56000 : Cert 80 56000 32 := ⟨by decide +kernel⟩
private theorem row56032 : Cert 80 56032 32 := ⟨by decide +kernel⟩
private theorem row56064 : Cert 80 56064 32 := ⟨by decide +kernel⟩
private theorem row56096 : Cert 80 56096 32 := ⟨by decide +kernel⟩
private theorem row56128 : Cert 80 56128 32 := ⟨by decide +kernel⟩
private theorem row56160 : Cert 80 56160 32 := ⟨by decide +kernel⟩
private theorem row56192 : Cert 80 56192 32 := ⟨by decide +kernel⟩
private theorem row56224 : Cert 80 56224 32 := ⟨by decide +kernel⟩
private theorem row56256 : Cert 80 56256 32 := ⟨by decide +kernel⟩
private theorem row56288 : Cert 80 56288 32 := ⟨by decide +kernel⟩
theorem blockCFM80B54 : Cert 80 55296 1024 :=
  (cat (cat (cat (cat (cat row55296 row55328 rfl) (cat row55360 row55392 rfl) rfl) (cat (cat row55424 row55456 rfl) (cat row55488 row55520 rfl) rfl) rfl) (cat (cat (cat row55552 row55584 rfl) (cat row55616 row55648 rfl) rfl) (cat (cat row55680 row55712 rfl) (cat row55744 row55776 rfl) rfl) rfl) rfl) (cat (cat (cat (cat row55808 row55840 rfl) (cat row55872 row55904 rfl) rfl) (cat (cat row55936 row55968 rfl) (cat row56000 row56032 rfl) rfl) rfl) (cat (cat (cat row56064 row56096 rfl) (cat row56128 row56160 rfl) rfl) (cat (cat row56192 row56224 rfl) (cat row56256 row56288 rfl) rfl) rfl) rfl) rfl)
end SmallCF
