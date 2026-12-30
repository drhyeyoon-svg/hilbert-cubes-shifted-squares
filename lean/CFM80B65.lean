import CFJoin

namespace SmallCF
set_option maxHeartbeats 80000000
set_option maxRecDepth 30000
set_option Elab.async false
private theorem row66560 : Cert 80 66560 32 := ⟨by decide +kernel⟩
private theorem row66592 : Cert 80 66592 32 := ⟨by decide +kernel⟩
private theorem row66624 : Cert 80 66624 32 := ⟨by decide +kernel⟩
private theorem row66656 : Cert 80 66656 32 := ⟨by decide +kernel⟩
private theorem row66688 : Cert 80 66688 32 := ⟨by decide +kernel⟩
private theorem row66720 : Cert 80 66720 32 := ⟨by decide +kernel⟩
private theorem row66752 : Cert 80 66752 32 := ⟨by decide +kernel⟩
private theorem row66784 : Cert 80 66784 32 := ⟨by decide +kernel⟩
private theorem row66816 : Cert 80 66816 32 := ⟨by decide +kernel⟩
private theorem row66848 : Cert 80 66848 32 := ⟨by decide +kernel⟩
private theorem row66880 : Cert 80 66880 32 := ⟨by decide +kernel⟩
private theorem row66912 : Cert 80 66912 32 := ⟨by decide +kernel⟩
private theorem row66944 : Cert 80 66944 32 := ⟨by decide +kernel⟩
private theorem row66976 : Cert 80 66976 32 := ⟨by decide +kernel⟩
private theorem row67008 : Cert 80 67008 32 := ⟨by decide +kernel⟩
private theorem row67040 : Cert 80 67040 32 := ⟨by decide +kernel⟩
private theorem row67072 : Cert 80 67072 32 := ⟨by decide +kernel⟩
private theorem row67104 : Cert 80 67104 32 := ⟨by decide +kernel⟩
private theorem row67136 : Cert 80 67136 32 := ⟨by decide +kernel⟩
private theorem row67168 : Cert 80 67168 32 := ⟨by decide +kernel⟩
private theorem row67200 : Cert 80 67200 32 := ⟨by decide +kernel⟩
private theorem row67232 : Cert 80 67232 32 := ⟨by decide +kernel⟩
private theorem row67264 : Cert 80 67264 32 := ⟨by decide +kernel⟩
private theorem row67296 : Cert 80 67296 32 := ⟨by decide +kernel⟩
private theorem row67328 : Cert 80 67328 32 := ⟨by decide +kernel⟩
private theorem row67360 : Cert 80 67360 32 := ⟨by decide +kernel⟩
private theorem row67392 : Cert 80 67392 32 := ⟨by decide +kernel⟩
private theorem row67424 : Cert 80 67424 32 := ⟨by decide +kernel⟩
private theorem row67456 : Cert 80 67456 32 := ⟨by decide +kernel⟩
private theorem row67488 : Cert 80 67488 32 := ⟨by decide +kernel⟩
private theorem row67520 : Cert 80 67520 32 := ⟨by decide +kernel⟩
private theorem row67552 : Cert 80 67552 32 := ⟨by decide +kernel⟩
theorem blockCFM80B65 : Cert 80 66560 1024 :=
  (cat (cat (cat (cat (cat row66560 row66592 rfl) (cat row66624 row66656 rfl) rfl) (cat (cat row66688 row66720 rfl) (cat row66752 row66784 rfl) rfl) rfl) (cat (cat (cat row66816 row66848 rfl) (cat row66880 row66912 rfl) rfl) (cat (cat row66944 row66976 rfl) (cat row67008 row67040 rfl) rfl) rfl) rfl) (cat (cat (cat (cat row67072 row67104 rfl) (cat row67136 row67168 rfl) rfl) (cat (cat row67200 row67232 rfl) (cat row67264 row67296 rfl) rfl) rfl) (cat (cat (cat row67328 row67360 rfl) (cat row67392 row67424 rfl) rfl) (cat (cat row67456 row67488 rfl) (cat row67520 row67552 rfl) rfl) rfl) rfl) rfl)
end SmallCF
