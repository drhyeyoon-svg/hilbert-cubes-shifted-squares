import CFJoin

namespace SmallCF
set_option maxHeartbeats 80000000
set_option maxRecDepth 30000
set_option Elab.async false
private theorem row69632 : Cert 80 69632 32 := ⟨by decide +kernel⟩
private theorem row69664 : Cert 80 69664 32 := ⟨by decide +kernel⟩
private theorem row69696 : Cert 80 69696 32 := ⟨by decide +kernel⟩
private theorem row69728 : Cert 80 69728 32 := ⟨by decide +kernel⟩
private theorem row69760 : Cert 80 69760 32 := ⟨by decide +kernel⟩
private theorem row69792 : Cert 80 69792 32 := ⟨by decide +kernel⟩
private theorem row69824 : Cert 80 69824 32 := ⟨by decide +kernel⟩
private theorem row69856 : Cert 80 69856 32 := ⟨by decide +kernel⟩
private theorem row69888 : Cert 80 69888 32 := ⟨by decide +kernel⟩
private theorem row69920 : Cert 80 69920 32 := ⟨by decide +kernel⟩
private theorem row69952 : Cert 80 69952 32 := ⟨by decide +kernel⟩
private theorem row69984 : Cert 80 69984 32 := ⟨by decide +kernel⟩
private theorem row70016 : Cert 80 70016 32 := ⟨by decide +kernel⟩
private theorem row70048 : Cert 80 70048 32 := ⟨by decide +kernel⟩
private theorem row70080 : Cert 80 70080 32 := ⟨by decide +kernel⟩
private theorem row70112 : Cert 80 70112 32 := ⟨by decide +kernel⟩
private theorem row70144 : Cert 80 70144 32 := ⟨by decide +kernel⟩
private theorem row70176 : Cert 80 70176 32 := ⟨by decide +kernel⟩
private theorem row70208 : Cert 80 70208 32 := ⟨by decide +kernel⟩
private theorem row70240 : Cert 80 70240 32 := ⟨by decide +kernel⟩
private theorem row70272 : Cert 80 70272 32 := ⟨by decide +kernel⟩
private theorem row70304 : Cert 80 70304 32 := ⟨by decide +kernel⟩
private theorem row70336 : Cert 80 70336 32 := ⟨by decide +kernel⟩
private theorem row70368 : Cert 80 70368 32 := ⟨by decide +kernel⟩
private theorem row70400 : Cert 80 70400 32 := ⟨by decide +kernel⟩
private theorem row70432 : Cert 80 70432 32 := ⟨by decide +kernel⟩
private theorem row70464 : Cert 80 70464 32 := ⟨by decide +kernel⟩
private theorem row70496 : Cert 80 70496 32 := ⟨by decide +kernel⟩
private theorem row70528 : Cert 80 70528 32 := ⟨by decide +kernel⟩
private theorem row70560 : Cert 80 70560 32 := ⟨by decide +kernel⟩
private theorem row70592 : Cert 80 70592 32 := ⟨by decide +kernel⟩
private theorem row70624 : Cert 80 70624 32 := ⟨by decide +kernel⟩
theorem blockCFM80B68 : Cert 80 69632 1024 :=
  (cat (cat (cat (cat (cat row69632 row69664 rfl) (cat row69696 row69728 rfl) rfl) (cat (cat row69760 row69792 rfl) (cat row69824 row69856 rfl) rfl) rfl) (cat (cat (cat row69888 row69920 rfl) (cat row69952 row69984 rfl) rfl) (cat (cat row70016 row70048 rfl) (cat row70080 row70112 rfl) rfl) rfl) rfl) (cat (cat (cat (cat row70144 row70176 rfl) (cat row70208 row70240 rfl) rfl) (cat (cat row70272 row70304 rfl) (cat row70336 row70368 rfl) rfl) rfl) (cat (cat (cat row70400 row70432 rfl) (cat row70464 row70496 rfl) rfl) (cat (cat row70528 row70560 rfl) (cat row70592 row70624 rfl) rfl) rfl) rfl) rfl)
end SmallCF
