import CFJoin

namespace SmallCF
set_option maxHeartbeats 80000000
set_option maxRecDepth 30000
set_option Elab.async false
private theorem row56320 : Cert 80 56320 32 := ⟨by decide +kernel⟩
private theorem row56352 : Cert 80 56352 32 := ⟨by decide +kernel⟩
private theorem row56384 : Cert 80 56384 32 := ⟨by decide +kernel⟩
private theorem row56416 : Cert 80 56416 32 := ⟨by decide +kernel⟩
private theorem row56448 : Cert 80 56448 32 := ⟨by decide +kernel⟩
private theorem row56480 : Cert 80 56480 32 := ⟨by decide +kernel⟩
private theorem row56512 : Cert 80 56512 32 := ⟨by decide +kernel⟩
private theorem row56544 : Cert 80 56544 32 := ⟨by decide +kernel⟩
private theorem row56576 : Cert 80 56576 32 := ⟨by decide +kernel⟩
private theorem row56608 : Cert 80 56608 32 := ⟨by decide +kernel⟩
private theorem row56640 : Cert 80 56640 32 := ⟨by decide +kernel⟩
private theorem row56672 : Cert 80 56672 32 := ⟨by decide +kernel⟩
private theorem row56704 : Cert 80 56704 32 := ⟨by decide +kernel⟩
private theorem row56736 : Cert 80 56736 32 := ⟨by decide +kernel⟩
private theorem row56768 : Cert 80 56768 32 := ⟨by decide +kernel⟩
private theorem row56800 : Cert 80 56800 32 := ⟨by decide +kernel⟩
private theorem row56832 : Cert 80 56832 32 := ⟨by decide +kernel⟩
private theorem row56864 : Cert 80 56864 32 := ⟨by decide +kernel⟩
private theorem row56896 : Cert 80 56896 32 := ⟨by decide +kernel⟩
private theorem row56928 : Cert 80 56928 32 := ⟨by decide +kernel⟩
private theorem row56960 : Cert 80 56960 32 := ⟨by decide +kernel⟩
private theorem row56992 : Cert 80 56992 32 := ⟨by decide +kernel⟩
private theorem row57024 : Cert 80 57024 32 := ⟨by decide +kernel⟩
private theorem row57056 : Cert 80 57056 32 := ⟨by decide +kernel⟩
private theorem row57088 : Cert 80 57088 32 := ⟨by decide +kernel⟩
private theorem row57120 : Cert 80 57120 32 := ⟨by decide +kernel⟩
private theorem row57152 : Cert 80 57152 32 := ⟨by decide +kernel⟩
private theorem row57184 : Cert 80 57184 32 := ⟨by decide +kernel⟩
private theorem row57216 : Cert 80 57216 32 := ⟨by decide +kernel⟩
private theorem row57248 : Cert 80 57248 32 := ⟨by decide +kernel⟩
private theorem row57280 : Cert 80 57280 32 := ⟨by decide +kernel⟩
private theorem row57312 : Cert 80 57312 32 := ⟨by decide +kernel⟩
theorem blockCFM80B55 : Cert 80 56320 1024 :=
  (cat (cat (cat (cat (cat row56320 row56352 rfl) (cat row56384 row56416 rfl) rfl) (cat (cat row56448 row56480 rfl) (cat row56512 row56544 rfl) rfl) rfl) (cat (cat (cat row56576 row56608 rfl) (cat row56640 row56672 rfl) rfl) (cat (cat row56704 row56736 rfl) (cat row56768 row56800 rfl) rfl) rfl) rfl) (cat (cat (cat (cat row56832 row56864 rfl) (cat row56896 row56928 rfl) rfl) (cat (cat row56960 row56992 rfl) (cat row57024 row57056 rfl) rfl) rfl) (cat (cat (cat row57088 row57120 rfl) (cat row57152 row57184 rfl) rfl) (cat (cat row57216 row57248 rfl) (cat row57280 row57312 rfl) rfl) rfl) rfl) rfl)
end SmallCF
