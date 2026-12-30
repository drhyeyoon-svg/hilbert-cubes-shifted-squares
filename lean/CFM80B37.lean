import CFJoin

namespace SmallCF
set_option maxHeartbeats 80000000
set_option maxRecDepth 30000
set_option Elab.async false
private theorem row37888 : Cert 80 37888 32 := ⟨by decide +kernel⟩
private theorem row37920 : Cert 80 37920 32 := ⟨by decide +kernel⟩
private theorem row37952 : Cert 80 37952 32 := ⟨by decide +kernel⟩
private theorem row37984 : Cert 80 37984 32 := ⟨by decide +kernel⟩
private theorem row38016 : Cert 80 38016 32 := ⟨by decide +kernel⟩
private theorem row38048 : Cert 80 38048 32 := ⟨by decide +kernel⟩
private theorem row38080 : Cert 80 38080 32 := ⟨by decide +kernel⟩
private theorem row38112 : Cert 80 38112 32 := ⟨by decide +kernel⟩
private theorem row38144 : Cert 80 38144 32 := ⟨by decide +kernel⟩
private theorem row38176 : Cert 80 38176 32 := ⟨by decide +kernel⟩
private theorem row38208 : Cert 80 38208 32 := ⟨by decide +kernel⟩
private theorem row38240 : Cert 80 38240 32 := ⟨by decide +kernel⟩
private theorem row38272 : Cert 80 38272 32 := ⟨by decide +kernel⟩
private theorem row38304 : Cert 80 38304 32 := ⟨by decide +kernel⟩
private theorem row38336 : Cert 80 38336 32 := ⟨by decide +kernel⟩
private theorem row38368 : Cert 80 38368 32 := ⟨by decide +kernel⟩
private theorem row38400 : Cert 80 38400 32 := ⟨by decide +kernel⟩
private theorem row38432 : Cert 80 38432 32 := ⟨by decide +kernel⟩
private theorem row38464 : Cert 80 38464 32 := ⟨by decide +kernel⟩
private theorem row38496 : Cert 80 38496 32 := ⟨by decide +kernel⟩
private theorem row38528 : Cert 80 38528 32 := ⟨by decide +kernel⟩
private theorem row38560 : Cert 80 38560 32 := ⟨by decide +kernel⟩
private theorem row38592 : Cert 80 38592 32 := ⟨by decide +kernel⟩
private theorem row38624 : Cert 80 38624 32 := ⟨by decide +kernel⟩
private theorem row38656 : Cert 80 38656 32 := ⟨by decide +kernel⟩
private theorem row38688 : Cert 80 38688 32 := ⟨by decide +kernel⟩
private theorem row38720 : Cert 80 38720 32 := ⟨by decide +kernel⟩
private theorem row38752 : Cert 80 38752 32 := ⟨by decide +kernel⟩
private theorem row38784 : Cert 80 38784 32 := ⟨by decide +kernel⟩
private theorem row38816 : Cert 80 38816 32 := ⟨by decide +kernel⟩
private theorem row38848 : Cert 80 38848 32 := ⟨by decide +kernel⟩
private theorem row38880 : Cert 80 38880 32 := ⟨by decide +kernel⟩
theorem blockCFM80B37 : Cert 80 37888 1024 :=
  (cat (cat (cat (cat (cat row37888 row37920 rfl) (cat row37952 row37984 rfl) rfl) (cat (cat row38016 row38048 rfl) (cat row38080 row38112 rfl) rfl) rfl) (cat (cat (cat row38144 row38176 rfl) (cat row38208 row38240 rfl) rfl) (cat (cat row38272 row38304 rfl) (cat row38336 row38368 rfl) rfl) rfl) rfl) (cat (cat (cat (cat row38400 row38432 rfl) (cat row38464 row38496 rfl) rfl) (cat (cat row38528 row38560 rfl) (cat row38592 row38624 rfl) rfl) rfl) (cat (cat (cat row38656 row38688 rfl) (cat row38720 row38752 rfl) rfl) (cat (cat row38784 row38816 rfl) (cat row38848 row38880 rfl) rfl) rfl) rfl) rfl)
end SmallCF
