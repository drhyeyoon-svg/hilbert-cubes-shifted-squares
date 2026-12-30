import CFJoin

namespace SmallCF
set_option maxHeartbeats 80000000
set_option maxRecDepth 30000
set_option Elab.async false
private theorem row10240 : Cert 80 10240 32 := ⟨by decide +kernel⟩
private theorem row10272 : Cert 80 10272 32 := ⟨by decide +kernel⟩
private theorem row10304 : Cert 80 10304 32 := ⟨by decide +kernel⟩
private theorem row10336 : Cert 80 10336 32 := ⟨by decide +kernel⟩
private theorem row10368 : Cert 80 10368 32 := ⟨by decide +kernel⟩
private theorem row10400 : Cert 80 10400 32 := ⟨by decide +kernel⟩
private theorem row10432 : Cert 80 10432 32 := ⟨by decide +kernel⟩
private theorem row10464 : Cert 80 10464 32 := ⟨by decide +kernel⟩
private theorem row10496 : Cert 80 10496 32 := ⟨by decide +kernel⟩
private theorem row10528 : Cert 80 10528 32 := ⟨by decide +kernel⟩
private theorem row10560 : Cert 80 10560 32 := ⟨by decide +kernel⟩
private theorem row10592 : Cert 80 10592 32 := ⟨by decide +kernel⟩
private theorem row10624 : Cert 80 10624 32 := ⟨by decide +kernel⟩
private theorem row10656 : Cert 80 10656 32 := ⟨by decide +kernel⟩
private theorem row10688 : Cert 80 10688 32 := ⟨by decide +kernel⟩
private theorem row10720 : Cert 80 10720 32 := ⟨by decide +kernel⟩
private theorem row10752 : Cert 80 10752 32 := ⟨by decide +kernel⟩
private theorem row10784 : Cert 80 10784 32 := ⟨by decide +kernel⟩
private theorem row10816 : Cert 80 10816 32 := ⟨by decide +kernel⟩
private theorem row10848 : Cert 80 10848 32 := ⟨by decide +kernel⟩
private theorem row10880 : Cert 80 10880 32 := ⟨by decide +kernel⟩
private theorem row10912 : Cert 80 10912 32 := ⟨by decide +kernel⟩
private theorem row10944 : Cert 80 10944 32 := ⟨by decide +kernel⟩
private theorem row10976 : Cert 80 10976 32 := ⟨by decide +kernel⟩
private theorem row11008 : Cert 80 11008 32 := ⟨by decide +kernel⟩
private theorem row11040 : Cert 80 11040 32 := ⟨by decide +kernel⟩
private theorem row11072 : Cert 80 11072 32 := ⟨by decide +kernel⟩
private theorem row11104 : Cert 80 11104 32 := ⟨by decide +kernel⟩
private theorem row11136 : Cert 80 11136 32 := ⟨by decide +kernel⟩
private theorem row11168 : Cert 80 11168 32 := ⟨by decide +kernel⟩
private theorem row11200 : Cert 80 11200 32 := ⟨by decide +kernel⟩
private theorem row11232 : Cert 80 11232 32 := ⟨by decide +kernel⟩
theorem blockCFM80B10 : Cert 80 10240 1024 :=
  (cat (cat (cat (cat (cat row10240 row10272 rfl) (cat row10304 row10336 rfl) rfl) (cat (cat row10368 row10400 rfl) (cat row10432 row10464 rfl) rfl) rfl) (cat (cat (cat row10496 row10528 rfl) (cat row10560 row10592 rfl) rfl) (cat (cat row10624 row10656 rfl) (cat row10688 row10720 rfl) rfl) rfl) rfl) (cat (cat (cat (cat row10752 row10784 rfl) (cat row10816 row10848 rfl) rfl) (cat (cat row10880 row10912 rfl) (cat row10944 row10976 rfl) rfl) rfl) (cat (cat (cat row11008 row11040 rfl) (cat row11072 row11104 rfl) rfl) (cat (cat row11136 row11168 rfl) (cat row11200 row11232 rfl) rfl) rfl) rfl) rfl)
end SmallCF
