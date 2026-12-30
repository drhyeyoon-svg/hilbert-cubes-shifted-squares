import CFJoin

namespace SmallCF
set_option maxHeartbeats 80000000
set_option maxRecDepth 30000
set_option Elab.async false
private theorem row81920 : Cert 80 81920 32 := ⟨by decide +kernel⟩
private theorem row81952 : Cert 80 81952 32 := ⟨by decide +kernel⟩
private theorem row81984 : Cert 80 81984 32 := ⟨by decide +kernel⟩
private theorem row82016 : Cert 80 82016 32 := ⟨by decide +kernel⟩
private theorem row82048 : Cert 80 82048 32 := ⟨by decide +kernel⟩
private theorem row82080 : Cert 80 82080 32 := ⟨by decide +kernel⟩
private theorem row82112 : Cert 80 82112 32 := ⟨by decide +kernel⟩
private theorem row82144 : Cert 80 82144 32 := ⟨by decide +kernel⟩
private theorem row82176 : Cert 80 82176 32 := ⟨by decide +kernel⟩
private theorem row82208 : Cert 80 82208 32 := ⟨by decide +kernel⟩
private theorem row82240 : Cert 80 82240 32 := ⟨by decide +kernel⟩
private theorem row82272 : Cert 80 82272 32 := ⟨by decide +kernel⟩
private theorem row82304 : Cert 80 82304 32 := ⟨by decide +kernel⟩
private theorem row82336 : Cert 80 82336 32 := ⟨by decide +kernel⟩
private theorem row82368 : Cert 80 82368 32 := ⟨by decide +kernel⟩
private theorem row82400 : Cert 80 82400 32 := ⟨by decide +kernel⟩
private theorem row82432 : Cert 80 82432 32 := ⟨by decide +kernel⟩
private theorem row82464 : Cert 80 82464 32 := ⟨by decide +kernel⟩
private theorem row82496 : Cert 80 82496 32 := ⟨by decide +kernel⟩
private theorem row82528 : Cert 80 82528 32 := ⟨by decide +kernel⟩
private theorem row82560 : Cert 80 82560 32 := ⟨by decide +kernel⟩
private theorem row82592 : Cert 80 82592 32 := ⟨by decide +kernel⟩
private theorem row82624 : Cert 80 82624 32 := ⟨by decide +kernel⟩
private theorem row82656 : Cert 80 82656 32 := ⟨by decide +kernel⟩
private theorem row82688 : Cert 80 82688 32 := ⟨by decide +kernel⟩
private theorem row82720 : Cert 80 82720 32 := ⟨by decide +kernel⟩
private theorem row82752 : Cert 80 82752 32 := ⟨by decide +kernel⟩
private theorem row82784 : Cert 80 82784 32 := ⟨by decide +kernel⟩
private theorem row82816 : Cert 80 82816 32 := ⟨by decide +kernel⟩
private theorem row82848 : Cert 80 82848 32 := ⟨by decide +kernel⟩
private theorem row82880 : Cert 80 82880 32 := ⟨by decide +kernel⟩
private theorem row82912 : Cert 80 82912 32 := ⟨by decide +kernel⟩
theorem blockCFM80B80 : Cert 80 81920 1024 :=
  (cat (cat (cat (cat (cat row81920 row81952 rfl) (cat row81984 row82016 rfl) rfl) (cat (cat row82048 row82080 rfl) (cat row82112 row82144 rfl) rfl) rfl) (cat (cat (cat row82176 row82208 rfl) (cat row82240 row82272 rfl) rfl) (cat (cat row82304 row82336 rfl) (cat row82368 row82400 rfl) rfl) rfl) rfl) (cat (cat (cat (cat row82432 row82464 rfl) (cat row82496 row82528 rfl) rfl) (cat (cat row82560 row82592 rfl) (cat row82624 row82656 rfl) rfl) rfl) (cat (cat (cat row82688 row82720 rfl) (cat row82752 row82784 rfl) rfl) (cat (cat row82816 row82848 rfl) (cat row82880 row82912 rfl) rfl) rfl) rfl) rfl)
end SmallCF
