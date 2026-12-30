import CFJoin

namespace SmallCF
set_option maxHeartbeats 80000000
set_option maxRecDepth 30000
set_option Elab.async false
private theorem row54272 : Cert 80 54272 32 := ⟨by decide +kernel⟩
private theorem row54304 : Cert 80 54304 32 := ⟨by decide +kernel⟩
private theorem row54336 : Cert 80 54336 32 := ⟨by decide +kernel⟩
private theorem row54368 : Cert 80 54368 32 := ⟨by decide +kernel⟩
private theorem row54400 : Cert 80 54400 32 := ⟨by decide +kernel⟩
private theorem row54432 : Cert 80 54432 32 := ⟨by decide +kernel⟩
private theorem row54464 : Cert 80 54464 32 := ⟨by decide +kernel⟩
private theorem row54496 : Cert 80 54496 32 := ⟨by decide +kernel⟩
private theorem row54528 : Cert 80 54528 32 := ⟨by decide +kernel⟩
private theorem row54560 : Cert 80 54560 32 := ⟨by decide +kernel⟩
private theorem row54592 : Cert 80 54592 32 := ⟨by decide +kernel⟩
private theorem row54624 : Cert 80 54624 32 := ⟨by decide +kernel⟩
private theorem row54656 : Cert 80 54656 32 := ⟨by decide +kernel⟩
private theorem row54688 : Cert 80 54688 32 := ⟨by decide +kernel⟩
private theorem row54720 : Cert 80 54720 32 := ⟨by decide +kernel⟩
private theorem row54752 : Cert 80 54752 32 := ⟨by decide +kernel⟩
private theorem row54784 : Cert 80 54784 32 := ⟨by decide +kernel⟩
private theorem row54816 : Cert 80 54816 32 := ⟨by decide +kernel⟩
private theorem row54848 : Cert 80 54848 32 := ⟨by decide +kernel⟩
private theorem row54880 : Cert 80 54880 32 := ⟨by decide +kernel⟩
private theorem row54912 : Cert 80 54912 32 := ⟨by decide +kernel⟩
private theorem row54944 : Cert 80 54944 32 := ⟨by decide +kernel⟩
private theorem row54976 : Cert 80 54976 32 := ⟨by decide +kernel⟩
private theorem row55008 : Cert 80 55008 32 := ⟨by decide +kernel⟩
private theorem row55040 : Cert 80 55040 32 := ⟨by decide +kernel⟩
private theorem row55072 : Cert 80 55072 32 := ⟨by decide +kernel⟩
private theorem row55104 : Cert 80 55104 32 := ⟨by decide +kernel⟩
private theorem row55136 : Cert 80 55136 32 := ⟨by decide +kernel⟩
private theorem row55168 : Cert 80 55168 32 := ⟨by decide +kernel⟩
private theorem row55200 : Cert 80 55200 32 := ⟨by decide +kernel⟩
private theorem row55232 : Cert 80 55232 32 := ⟨by decide +kernel⟩
private theorem row55264 : Cert 80 55264 32 := ⟨by decide +kernel⟩
theorem blockCFM80B53 : Cert 80 54272 1024 :=
  (cat (cat (cat (cat (cat row54272 row54304 rfl) (cat row54336 row54368 rfl) rfl) (cat (cat row54400 row54432 rfl) (cat row54464 row54496 rfl) rfl) rfl) (cat (cat (cat row54528 row54560 rfl) (cat row54592 row54624 rfl) rfl) (cat (cat row54656 row54688 rfl) (cat row54720 row54752 rfl) rfl) rfl) rfl) (cat (cat (cat (cat row54784 row54816 rfl) (cat row54848 row54880 rfl) rfl) (cat (cat row54912 row54944 rfl) (cat row54976 row55008 rfl) rfl) rfl) (cat (cat (cat row55040 row55072 rfl) (cat row55104 row55136 rfl) rfl) (cat (cat row55168 row55200 rfl) (cat row55232 row55264 rfl) rfl) rfl) rfl) rfl)
end SmallCF
