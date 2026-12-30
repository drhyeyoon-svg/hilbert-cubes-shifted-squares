import CFJoin

namespace SmallCF
set_option maxHeartbeats 80000000
set_option maxRecDepth 30000
set_option Elab.async false
private theorem row86016 : Cert 80 86016 32 := ⟨by decide +kernel⟩
private theorem row86048 : Cert 80 86048 32 := ⟨by decide +kernel⟩
private theorem row86080 : Cert 80 86080 32 := ⟨by decide +kernel⟩
private theorem row86112 : Cert 80 86112 32 := ⟨by decide +kernel⟩
private theorem row86144 : Cert 80 86144 32 := ⟨by decide +kernel⟩
private theorem row86176 : Cert 80 86176 32 := ⟨by decide +kernel⟩
private theorem row86208 : Cert 80 86208 32 := ⟨by decide +kernel⟩
private theorem row86240 : Cert 80 86240 32 := ⟨by decide +kernel⟩
private theorem row86272 : Cert 80 86272 32 := ⟨by decide +kernel⟩
private theorem row86304 : Cert 80 86304 32 := ⟨by decide +kernel⟩
private theorem row86336 : Cert 80 86336 32 := ⟨by decide +kernel⟩
private theorem row86368 : Cert 80 86368 32 := ⟨by decide +kernel⟩
private theorem row86400 : Cert 80 86400 32 := ⟨by decide +kernel⟩
private theorem row86432 : Cert 80 86432 32 := ⟨by decide +kernel⟩
private theorem row86464 : Cert 80 86464 32 := ⟨by decide +kernel⟩
private theorem row86496 : Cert 80 86496 32 := ⟨by decide +kernel⟩
private theorem row86528 : Cert 80 86528 32 := ⟨by decide +kernel⟩
private theorem row86560 : Cert 80 86560 32 := ⟨by decide +kernel⟩
private theorem row86592 : Cert 80 86592 32 := ⟨by decide +kernel⟩
private theorem row86624 : Cert 80 86624 32 := ⟨by decide +kernel⟩
private theorem row86656 : Cert 80 86656 32 := ⟨by decide +kernel⟩
private theorem row86688 : Cert 80 86688 32 := ⟨by decide +kernel⟩
private theorem row86720 : Cert 80 86720 32 := ⟨by decide +kernel⟩
private theorem row86752 : Cert 80 86752 32 := ⟨by decide +kernel⟩
private theorem row86784 : Cert 80 86784 32 := ⟨by decide +kernel⟩
private theorem row86816 : Cert 80 86816 32 := ⟨by decide +kernel⟩
private theorem row86848 : Cert 80 86848 32 := ⟨by decide +kernel⟩
private theorem row86880 : Cert 80 86880 32 := ⟨by decide +kernel⟩
private theorem row86912 : Cert 80 86912 32 := ⟨by decide +kernel⟩
private theorem row86944 : Cert 80 86944 32 := ⟨by decide +kernel⟩
private theorem row86976 : Cert 80 86976 32 := ⟨by decide +kernel⟩
private theorem row87008 : Cert 80 87008 32 := ⟨by decide +kernel⟩
theorem blockCFM80B84 : Cert 80 86016 1024 :=
  (cat (cat (cat (cat (cat row86016 row86048 rfl) (cat row86080 row86112 rfl) rfl) (cat (cat row86144 row86176 rfl) (cat row86208 row86240 rfl) rfl) rfl) (cat (cat (cat row86272 row86304 rfl) (cat row86336 row86368 rfl) rfl) (cat (cat row86400 row86432 rfl) (cat row86464 row86496 rfl) rfl) rfl) rfl) (cat (cat (cat (cat row86528 row86560 rfl) (cat row86592 row86624 rfl) rfl) (cat (cat row86656 row86688 rfl) (cat row86720 row86752 rfl) rfl) rfl) (cat (cat (cat row86784 row86816 rfl) (cat row86848 row86880 rfl) rfl) (cat (cat row86912 row86944 rfl) (cat row86976 row87008 rfl) rfl) rfl) rfl) rfl)
end SmallCF
