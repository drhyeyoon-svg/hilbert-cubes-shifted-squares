import CFJoin

namespace SmallCF
set_option maxHeartbeats 80000000
set_option maxRecDepth 30000
set_option Elab.async false
private theorem row50176 : Cert 80 50176 32 := ⟨by decide +kernel⟩
private theorem row50208 : Cert 80 50208 32 := ⟨by decide +kernel⟩
private theorem row50240 : Cert 80 50240 32 := ⟨by decide +kernel⟩
private theorem row50272 : Cert 80 50272 32 := ⟨by decide +kernel⟩
private theorem row50304 : Cert 80 50304 32 := ⟨by decide +kernel⟩
private theorem row50336 : Cert 80 50336 32 := ⟨by decide +kernel⟩
private theorem row50368 : Cert 80 50368 32 := ⟨by decide +kernel⟩
private theorem row50400 : Cert 80 50400 32 := ⟨by decide +kernel⟩
private theorem row50432 : Cert 80 50432 32 := ⟨by decide +kernel⟩
private theorem row50464 : Cert 80 50464 32 := ⟨by decide +kernel⟩
private theorem row50496 : Cert 80 50496 32 := ⟨by decide +kernel⟩
private theorem row50528 : Cert 80 50528 32 := ⟨by decide +kernel⟩
private theorem row50560 : Cert 80 50560 32 := ⟨by decide +kernel⟩
private theorem row50592 : Cert 80 50592 32 := ⟨by decide +kernel⟩
private theorem row50624 : Cert 80 50624 32 := ⟨by decide +kernel⟩
private theorem row50656 : Cert 80 50656 32 := ⟨by decide +kernel⟩
private theorem row50688 : Cert 80 50688 32 := ⟨by decide +kernel⟩
private theorem row50720 : Cert 80 50720 32 := ⟨by decide +kernel⟩
private theorem row50752 : Cert 80 50752 32 := ⟨by decide +kernel⟩
private theorem row50784 : Cert 80 50784 32 := ⟨by decide +kernel⟩
private theorem row50816 : Cert 80 50816 32 := ⟨by decide +kernel⟩
private theorem row50848 : Cert 80 50848 32 := ⟨by decide +kernel⟩
private theorem row50880 : Cert 80 50880 32 := ⟨by decide +kernel⟩
private theorem row50912 : Cert 80 50912 32 := ⟨by decide +kernel⟩
private theorem row50944 : Cert 80 50944 32 := ⟨by decide +kernel⟩
private theorem row50976 : Cert 80 50976 32 := ⟨by decide +kernel⟩
private theorem row51008 : Cert 80 51008 32 := ⟨by decide +kernel⟩
private theorem row51040 : Cert 80 51040 32 := ⟨by decide +kernel⟩
private theorem row51072 : Cert 80 51072 32 := ⟨by decide +kernel⟩
private theorem row51104 : Cert 80 51104 32 := ⟨by decide +kernel⟩
private theorem row51136 : Cert 80 51136 32 := ⟨by decide +kernel⟩
private theorem row51168 : Cert 80 51168 32 := ⟨by decide +kernel⟩
theorem blockCFM80B49 : Cert 80 50176 1024 :=
  (cat (cat (cat (cat (cat row50176 row50208 rfl) (cat row50240 row50272 rfl) rfl) (cat (cat row50304 row50336 rfl) (cat row50368 row50400 rfl) rfl) rfl) (cat (cat (cat row50432 row50464 rfl) (cat row50496 row50528 rfl) rfl) (cat (cat row50560 row50592 rfl) (cat row50624 row50656 rfl) rfl) rfl) rfl) (cat (cat (cat (cat row50688 row50720 rfl) (cat row50752 row50784 rfl) rfl) (cat (cat row50816 row50848 rfl) (cat row50880 row50912 rfl) rfl) rfl) (cat (cat (cat row50944 row50976 rfl) (cat row51008 row51040 rfl) rfl) (cat (cat row51072 row51104 rfl) (cat row51136 row51168 rfl) rfl) rfl) rfl) rfl)
end SmallCF
