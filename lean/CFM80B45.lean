import CFJoin

namespace SmallCF
set_option maxHeartbeats 80000000
set_option maxRecDepth 30000
set_option Elab.async false
private theorem row46080 : Cert 80 46080 32 := ⟨by decide +kernel⟩
private theorem row46112 : Cert 80 46112 32 := ⟨by decide +kernel⟩
private theorem row46144 : Cert 80 46144 32 := ⟨by decide +kernel⟩
private theorem row46176 : Cert 80 46176 32 := ⟨by decide +kernel⟩
private theorem row46208 : Cert 80 46208 32 := ⟨by decide +kernel⟩
private theorem row46240 : Cert 80 46240 32 := ⟨by decide +kernel⟩
private theorem row46272 : Cert 80 46272 32 := ⟨by decide +kernel⟩
private theorem row46304 : Cert 80 46304 32 := ⟨by decide +kernel⟩
private theorem row46336 : Cert 80 46336 32 := ⟨by decide +kernel⟩
private theorem row46368 : Cert 80 46368 32 := ⟨by decide +kernel⟩
private theorem row46400 : Cert 80 46400 32 := ⟨by decide +kernel⟩
private theorem row46432 : Cert 80 46432 32 := ⟨by decide +kernel⟩
private theorem row46464 : Cert 80 46464 32 := ⟨by decide +kernel⟩
private theorem row46496 : Cert 80 46496 32 := ⟨by decide +kernel⟩
private theorem row46528 : Cert 80 46528 32 := ⟨by decide +kernel⟩
private theorem row46560 : Cert 80 46560 32 := ⟨by decide +kernel⟩
private theorem row46592 : Cert 80 46592 32 := ⟨by decide +kernel⟩
private theorem row46624 : Cert 80 46624 32 := ⟨by decide +kernel⟩
private theorem row46656 : Cert 80 46656 32 := ⟨by decide +kernel⟩
private theorem row46688 : Cert 80 46688 32 := ⟨by decide +kernel⟩
private theorem row46720 : Cert 80 46720 32 := ⟨by decide +kernel⟩
private theorem row46752 : Cert 80 46752 32 := ⟨by decide +kernel⟩
private theorem row46784 : Cert 80 46784 32 := ⟨by decide +kernel⟩
private theorem row46816 : Cert 80 46816 32 := ⟨by decide +kernel⟩
private theorem row46848 : Cert 80 46848 32 := ⟨by decide +kernel⟩
private theorem row46880 : Cert 80 46880 32 := ⟨by decide +kernel⟩
private theorem row46912 : Cert 80 46912 32 := ⟨by decide +kernel⟩
private theorem row46944 : Cert 80 46944 32 := ⟨by decide +kernel⟩
private theorem row46976 : Cert 80 46976 32 := ⟨by decide +kernel⟩
private theorem row47008 : Cert 80 47008 32 := ⟨by decide +kernel⟩
private theorem row47040 : Cert 80 47040 32 := ⟨by decide +kernel⟩
private theorem row47072 : Cert 80 47072 32 := ⟨by decide +kernel⟩
theorem blockCFM80B45 : Cert 80 46080 1024 :=
  (cat (cat (cat (cat (cat row46080 row46112 rfl) (cat row46144 row46176 rfl) rfl) (cat (cat row46208 row46240 rfl) (cat row46272 row46304 rfl) rfl) rfl) (cat (cat (cat row46336 row46368 rfl) (cat row46400 row46432 rfl) rfl) (cat (cat row46464 row46496 rfl) (cat row46528 row46560 rfl) rfl) rfl) rfl) (cat (cat (cat (cat row46592 row46624 rfl) (cat row46656 row46688 rfl) rfl) (cat (cat row46720 row46752 rfl) (cat row46784 row46816 rfl) rfl) rfl) (cat (cat (cat row46848 row46880 rfl) (cat row46912 row46944 rfl) rfl) (cat (cat row46976 row47008 rfl) (cat row47040 row47072 rfl) rfl) rfl) rfl) rfl)
end SmallCF
