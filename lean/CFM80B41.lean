import CFJoin

namespace SmallCF
set_option maxHeartbeats 80000000
set_option maxRecDepth 30000
set_option Elab.async false
private theorem row41984 : Cert 80 41984 32 := ⟨by decide +kernel⟩
private theorem row42016 : Cert 80 42016 32 := ⟨by decide +kernel⟩
private theorem row42048 : Cert 80 42048 32 := ⟨by decide +kernel⟩
private theorem row42080 : Cert 80 42080 32 := ⟨by decide +kernel⟩
private theorem row42112 : Cert 80 42112 32 := ⟨by decide +kernel⟩
private theorem row42144 : Cert 80 42144 32 := ⟨by decide +kernel⟩
private theorem row42176 : Cert 80 42176 32 := ⟨by decide +kernel⟩
private theorem row42208 : Cert 80 42208 32 := ⟨by decide +kernel⟩
private theorem row42240 : Cert 80 42240 32 := ⟨by decide +kernel⟩
private theorem row42272 : Cert 80 42272 32 := ⟨by decide +kernel⟩
private theorem row42304 : Cert 80 42304 32 := ⟨by decide +kernel⟩
private theorem row42336 : Cert 80 42336 32 := ⟨by decide +kernel⟩
private theorem row42368 : Cert 80 42368 32 := ⟨by decide +kernel⟩
private theorem row42400 : Cert 80 42400 32 := ⟨by decide +kernel⟩
private theorem row42432 : Cert 80 42432 32 := ⟨by decide +kernel⟩
private theorem row42464 : Cert 80 42464 32 := ⟨by decide +kernel⟩
private theorem row42496 : Cert 80 42496 32 := ⟨by decide +kernel⟩
private theorem row42528 : Cert 80 42528 32 := ⟨by decide +kernel⟩
private theorem row42560 : Cert 80 42560 32 := ⟨by decide +kernel⟩
private theorem row42592 : Cert 80 42592 32 := ⟨by decide +kernel⟩
private theorem row42624 : Cert 80 42624 32 := ⟨by decide +kernel⟩
private theorem row42656 : Cert 80 42656 32 := ⟨by decide +kernel⟩
private theorem row42688 : Cert 80 42688 32 := ⟨by decide +kernel⟩
private theorem row42720 : Cert 80 42720 32 := ⟨by decide +kernel⟩
private theorem row42752 : Cert 80 42752 32 := ⟨by decide +kernel⟩
private theorem row42784 : Cert 80 42784 32 := ⟨by decide +kernel⟩
private theorem row42816 : Cert 80 42816 32 := ⟨by decide +kernel⟩
private theorem row42848 : Cert 80 42848 32 := ⟨by decide +kernel⟩
private theorem row42880 : Cert 80 42880 32 := ⟨by decide +kernel⟩
private theorem row42912 : Cert 80 42912 32 := ⟨by decide +kernel⟩
private theorem row42944 : Cert 80 42944 32 := ⟨by decide +kernel⟩
private theorem row42976 : Cert 80 42976 32 := ⟨by decide +kernel⟩
theorem blockCFM80B41 : Cert 80 41984 1024 :=
  (cat (cat (cat (cat (cat row41984 row42016 rfl) (cat row42048 row42080 rfl) rfl) (cat (cat row42112 row42144 rfl) (cat row42176 row42208 rfl) rfl) rfl) (cat (cat (cat row42240 row42272 rfl) (cat row42304 row42336 rfl) rfl) (cat (cat row42368 row42400 rfl) (cat row42432 row42464 rfl) rfl) rfl) rfl) (cat (cat (cat (cat row42496 row42528 rfl) (cat row42560 row42592 rfl) rfl) (cat (cat row42624 row42656 rfl) (cat row42688 row42720 rfl) rfl) rfl) (cat (cat (cat row42752 row42784 rfl) (cat row42816 row42848 rfl) rfl) (cat (cat row42880 row42912 rfl) (cat row42944 row42976 rfl) rfl) rfl) rfl) rfl)
end SmallCF
