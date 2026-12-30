import CFJoin

namespace SmallCF
set_option maxHeartbeats 80000000
set_option maxRecDepth 30000
set_option Elab.async false
private theorem row90112 : Cert 80 90112 32 := ⟨by decide +kernel⟩
private theorem row90144 : Cert 80 90144 32 := ⟨by decide +kernel⟩
private theorem row90176 : Cert 80 90176 32 := ⟨by decide +kernel⟩
private theorem row90208 : Cert 80 90208 32 := ⟨by decide +kernel⟩
private theorem row90240 : Cert 80 90240 32 := ⟨by decide +kernel⟩
private theorem row90272 : Cert 80 90272 32 := ⟨by decide +kernel⟩
private theorem row90304 : Cert 80 90304 32 := ⟨by decide +kernel⟩
private theorem row90336 : Cert 80 90336 32 := ⟨by decide +kernel⟩
private theorem row90368 : Cert 80 90368 32 := ⟨by decide +kernel⟩
private theorem row90400 : Cert 80 90400 32 := ⟨by decide +kernel⟩
private theorem row90432 : Cert 80 90432 32 := ⟨by decide +kernel⟩
private theorem row90464 : Cert 80 90464 32 := ⟨by decide +kernel⟩
private theorem row90496 : Cert 80 90496 32 := ⟨by decide +kernel⟩
private theorem row90528 : Cert 80 90528 32 := ⟨by decide +kernel⟩
private theorem row90560 : Cert 80 90560 32 := ⟨by decide +kernel⟩
private theorem row90592 : Cert 80 90592 32 := ⟨by decide +kernel⟩
private theorem row90624 : Cert 80 90624 32 := ⟨by decide +kernel⟩
private theorem row90656 : Cert 80 90656 32 := ⟨by decide +kernel⟩
private theorem row90688 : Cert 80 90688 32 := ⟨by decide +kernel⟩
private theorem row90720 : Cert 80 90720 32 := ⟨by decide +kernel⟩
private theorem row90752 : Cert 80 90752 32 := ⟨by decide +kernel⟩
private theorem row90784 : Cert 80 90784 32 := ⟨by decide +kernel⟩
private theorem row90816 : Cert 80 90816 32 := ⟨by decide +kernel⟩
private theorem row90848 : Cert 80 90848 32 := ⟨by decide +kernel⟩
private theorem row90880 : Cert 80 90880 32 := ⟨by decide +kernel⟩
private theorem row90912 : Cert 80 90912 32 := ⟨by decide +kernel⟩
private theorem row90944 : Cert 80 90944 32 := ⟨by decide +kernel⟩
private theorem row90976 : Cert 80 90976 32 := ⟨by decide +kernel⟩
private theorem row91008 : Cert 80 91008 32 := ⟨by decide +kernel⟩
private theorem row91040 : Cert 80 91040 32 := ⟨by decide +kernel⟩
private theorem row91072 : Cert 80 91072 32 := ⟨by decide +kernel⟩
private theorem row91104 : Cert 80 91104 32 := ⟨by decide +kernel⟩
theorem blockCFM80B88 : Cert 80 90112 1024 :=
  (cat (cat (cat (cat (cat row90112 row90144 rfl) (cat row90176 row90208 rfl) rfl) (cat (cat row90240 row90272 rfl) (cat row90304 row90336 rfl) rfl) rfl) (cat (cat (cat row90368 row90400 rfl) (cat row90432 row90464 rfl) rfl) (cat (cat row90496 row90528 rfl) (cat row90560 row90592 rfl) rfl) rfl) rfl) (cat (cat (cat (cat row90624 row90656 rfl) (cat row90688 row90720 rfl) rfl) (cat (cat row90752 row90784 rfl) (cat row90816 row90848 rfl) rfl) rfl) (cat (cat (cat row90880 row90912 rfl) (cat row90944 row90976 rfl) rfl) (cat (cat row91008 row91040 rfl) (cat row91072 row91104 rfl) rfl) rfl) rfl) rfl)
end SmallCF
