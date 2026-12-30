import CFJoin

namespace SmallCF
set_option maxHeartbeats 80000000
set_option maxRecDepth 30000
set_option Elab.async false
private theorem row79872 : Cert 80 79872 32 := ⟨by decide +kernel⟩
private theorem row79904 : Cert 80 79904 32 := ⟨by decide +kernel⟩
private theorem row79936 : Cert 80 79936 32 := ⟨by decide +kernel⟩
private theorem row79968 : Cert 80 79968 32 := ⟨by decide +kernel⟩
private theorem row80000 : Cert 80 80000 32 := ⟨by decide +kernel⟩
private theorem row80032 : Cert 80 80032 32 := ⟨by decide +kernel⟩
private theorem row80064 : Cert 80 80064 32 := ⟨by decide +kernel⟩
private theorem row80096 : Cert 80 80096 32 := ⟨by decide +kernel⟩
private theorem row80128 : Cert 80 80128 32 := ⟨by decide +kernel⟩
private theorem row80160 : Cert 80 80160 32 := ⟨by decide +kernel⟩
private theorem row80192 : Cert 80 80192 32 := ⟨by decide +kernel⟩
private theorem row80224 : Cert 80 80224 32 := ⟨by decide +kernel⟩
private theorem row80256 : Cert 80 80256 32 := ⟨by decide +kernel⟩
private theorem row80288 : Cert 80 80288 32 := ⟨by decide +kernel⟩
private theorem row80320 : Cert 80 80320 32 := ⟨by decide +kernel⟩
private theorem row80352 : Cert 80 80352 32 := ⟨by decide +kernel⟩
private theorem row80384 : Cert 80 80384 32 := ⟨by decide +kernel⟩
private theorem row80416 : Cert 80 80416 32 := ⟨by decide +kernel⟩
private theorem row80448 : Cert 80 80448 32 := ⟨by decide +kernel⟩
private theorem row80480 : Cert 80 80480 32 := ⟨by decide +kernel⟩
private theorem row80512 : Cert 80 80512 32 := ⟨by decide +kernel⟩
private theorem row80544 : Cert 80 80544 32 := ⟨by decide +kernel⟩
private theorem row80576 : Cert 80 80576 32 := ⟨by decide +kernel⟩
private theorem row80608 : Cert 80 80608 32 := ⟨by decide +kernel⟩
private theorem row80640 : Cert 80 80640 32 := ⟨by decide +kernel⟩
private theorem row80672 : Cert 80 80672 32 := ⟨by decide +kernel⟩
private theorem row80704 : Cert 80 80704 32 := ⟨by decide +kernel⟩
private theorem row80736 : Cert 80 80736 32 := ⟨by decide +kernel⟩
private theorem row80768 : Cert 80 80768 32 := ⟨by decide +kernel⟩
private theorem row80800 : Cert 80 80800 32 := ⟨by decide +kernel⟩
private theorem row80832 : Cert 80 80832 32 := ⟨by decide +kernel⟩
private theorem row80864 : Cert 80 80864 32 := ⟨by decide +kernel⟩
theorem blockCFM80B78 : Cert 80 79872 1024 :=
  (cat (cat (cat (cat (cat row79872 row79904 rfl) (cat row79936 row79968 rfl) rfl) (cat (cat row80000 row80032 rfl) (cat row80064 row80096 rfl) rfl) rfl) (cat (cat (cat row80128 row80160 rfl) (cat row80192 row80224 rfl) rfl) (cat (cat row80256 row80288 rfl) (cat row80320 row80352 rfl) rfl) rfl) rfl) (cat (cat (cat (cat row80384 row80416 rfl) (cat row80448 row80480 rfl) rfl) (cat (cat row80512 row80544 rfl) (cat row80576 row80608 rfl) rfl) rfl) (cat (cat (cat row80640 row80672 rfl) (cat row80704 row80736 rfl) rfl) (cat (cat row80768 row80800 rfl) (cat row80832 row80864 rfl) rfl) rfl) rfl) rfl)
end SmallCF
