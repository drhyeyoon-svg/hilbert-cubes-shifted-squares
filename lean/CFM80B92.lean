import CFJoin

namespace SmallCF
set_option maxHeartbeats 80000000
set_option maxRecDepth 30000
set_option Elab.async false
private theorem row94208 : Cert 80 94208 32 := ⟨by decide +kernel⟩
private theorem row94240 : Cert 80 94240 32 := ⟨by decide +kernel⟩
private theorem row94272 : Cert 80 94272 32 := ⟨by decide +kernel⟩
private theorem row94304 : Cert 80 94304 32 := ⟨by decide +kernel⟩
private theorem row94336 : Cert 80 94336 32 := ⟨by decide +kernel⟩
private theorem row94368 : Cert 80 94368 32 := ⟨by decide +kernel⟩
private theorem row94400 : Cert 80 94400 32 := ⟨by decide +kernel⟩
private theorem row94432 : Cert 80 94432 32 := ⟨by decide +kernel⟩
private theorem row94464 : Cert 80 94464 32 := ⟨by decide +kernel⟩
private theorem row94496 : Cert 80 94496 32 := ⟨by decide +kernel⟩
private theorem row94528 : Cert 80 94528 32 := ⟨by decide +kernel⟩
private theorem row94560 : Cert 80 94560 32 := ⟨by decide +kernel⟩
private theorem row94592 : Cert 80 94592 32 := ⟨by decide +kernel⟩
private theorem row94624 : Cert 80 94624 32 := ⟨by decide +kernel⟩
private theorem row94656 : Cert 80 94656 32 := ⟨by decide +kernel⟩
private theorem row94688 : Cert 80 94688 32 := ⟨by decide +kernel⟩
private theorem row94720 : Cert 80 94720 32 := ⟨by decide +kernel⟩
private theorem row94752 : Cert 80 94752 32 := ⟨by decide +kernel⟩
private theorem row94784 : Cert 80 94784 32 := ⟨by decide +kernel⟩
private theorem row94816 : Cert 80 94816 32 := ⟨by decide +kernel⟩
private theorem row94848 : Cert 80 94848 32 := ⟨by decide +kernel⟩
private theorem row94880 : Cert 80 94880 32 := ⟨by decide +kernel⟩
private theorem row94912 : Cert 80 94912 32 := ⟨by decide +kernel⟩
private theorem row94944 : Cert 80 94944 32 := ⟨by decide +kernel⟩
private theorem row94976 : Cert 80 94976 32 := ⟨by decide +kernel⟩
private theorem row95008 : Cert 80 95008 32 := ⟨by decide +kernel⟩
private theorem row95040 : Cert 80 95040 32 := ⟨by decide +kernel⟩
private theorem row95072 : Cert 80 95072 32 := ⟨by decide +kernel⟩
private theorem row95104 : Cert 80 95104 32 := ⟨by decide +kernel⟩
private theorem row95136 : Cert 80 95136 32 := ⟨by decide +kernel⟩
private theorem row95168 : Cert 80 95168 32 := ⟨by decide +kernel⟩
private theorem row95200 : Cert 80 95200 32 := ⟨by decide +kernel⟩
theorem blockCFM80B92 : Cert 80 94208 1024 :=
  (cat (cat (cat (cat (cat row94208 row94240 rfl) (cat row94272 row94304 rfl) rfl) (cat (cat row94336 row94368 rfl) (cat row94400 row94432 rfl) rfl) rfl) (cat (cat (cat row94464 row94496 rfl) (cat row94528 row94560 rfl) rfl) (cat (cat row94592 row94624 rfl) (cat row94656 row94688 rfl) rfl) rfl) rfl) (cat (cat (cat (cat row94720 row94752 rfl) (cat row94784 row94816 rfl) rfl) (cat (cat row94848 row94880 rfl) (cat row94912 row94944 rfl) rfl) rfl) (cat (cat (cat row94976 row95008 rfl) (cat row95040 row95072 rfl) rfl) (cat (cat row95104 row95136 rfl) (cat row95168 row95200 rfl) rfl) rfl) rfl) rfl)
end SmallCF
