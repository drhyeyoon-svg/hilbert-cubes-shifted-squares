import CFJoin

namespace SmallCF
set_option maxHeartbeats 80000000
set_option maxRecDepth 30000
set_option Elab.async false
private theorem row33792 : Cert 48 33792 32 := ⟨by decide +kernel⟩
private theorem row33824 : Cert 48 33824 32 := ⟨by decide +kernel⟩
private theorem row33856 : Cert 48 33856 32 := ⟨by decide +kernel⟩
private theorem row33888 : Cert 48 33888 32 := ⟨by decide +kernel⟩
private theorem row33920 : Cert 48 33920 32 := ⟨by decide +kernel⟩
private theorem row33952 : Cert 48 33952 32 := ⟨by decide +kernel⟩
private theorem row33984 : Cert 48 33984 32 := ⟨by decide +kernel⟩
private theorem row34016 : Cert 48 34016 32 := ⟨by decide +kernel⟩
private theorem row34048 : Cert 48 34048 32 := ⟨by decide +kernel⟩
private theorem row34080 : Cert 48 34080 32 := ⟨by decide +kernel⟩
private theorem row34112 : Cert 48 34112 32 := ⟨by decide +kernel⟩
private theorem row34144 : Cert 48 34144 32 := ⟨by decide +kernel⟩
private theorem row34176 : Cert 48 34176 32 := ⟨by decide +kernel⟩
private theorem row34208 : Cert 48 34208 32 := ⟨by decide +kernel⟩
private theorem row34240 : Cert 48 34240 32 := ⟨by decide +kernel⟩
private theorem row34272 : Cert 48 34272 32 := ⟨by decide +kernel⟩
private theorem row34304 : Cert 48 34304 32 := ⟨by decide +kernel⟩
private theorem row34336 : Cert 48 34336 32 := ⟨by decide +kernel⟩
private theorem row34368 : Cert 48 34368 32 := ⟨by decide +kernel⟩
private theorem row34400 : Cert 48 34400 32 := ⟨by decide +kernel⟩
private theorem row34432 : Cert 48 34432 32 := ⟨by decide +kernel⟩
private theorem row34464 : Cert 48 34464 32 := ⟨by decide +kernel⟩
private theorem row34496 : Cert 48 34496 32 := ⟨by decide +kernel⟩
private theorem row34528 : Cert 48 34528 32 := ⟨by decide +kernel⟩
private theorem row34560 : Cert 48 34560 32 := ⟨by decide +kernel⟩
private theorem row34592 : Cert 48 34592 32 := ⟨by decide +kernel⟩
private theorem row34624 : Cert 48 34624 32 := ⟨by decide +kernel⟩
private theorem row34656 : Cert 48 34656 32 := ⟨by decide +kernel⟩
private theorem row34688 : Cert 48 34688 32 := ⟨by decide +kernel⟩
private theorem row34720 : Cert 48 34720 32 := ⟨by decide +kernel⟩
private theorem row34752 : Cert 48 34752 32 := ⟨by decide +kernel⟩
private theorem row34784 : Cert 48 34784 32 := ⟨by decide +kernel⟩
theorem blockCFM48B33 : Cert 48 33792 1024 :=
  (cat (cat (cat (cat (cat row33792 row33824 rfl) (cat row33856 row33888 rfl) rfl) (cat (cat row33920 row33952 rfl) (cat row33984 row34016 rfl) rfl) rfl) (cat (cat (cat row34048 row34080 rfl) (cat row34112 row34144 rfl) rfl) (cat (cat row34176 row34208 rfl) (cat row34240 row34272 rfl) rfl) rfl) rfl) (cat (cat (cat (cat row34304 row34336 rfl) (cat row34368 row34400 rfl) rfl) (cat (cat row34432 row34464 rfl) (cat row34496 row34528 rfl) rfl) rfl) (cat (cat (cat row34560 row34592 rfl) (cat row34624 row34656 rfl) rfl) (cat (cat row34688 row34720 rfl) (cat row34752 row34784 rfl) rfl) rfl) rfl) rfl)
end SmallCF
