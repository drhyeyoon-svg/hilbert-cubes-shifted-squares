import CFJoin

namespace SmallCF
set_option maxHeartbeats 80000000
set_option maxRecDepth 30000
set_option Elab.async false
private theorem row74752 : Cert 80 74752 32 := ⟨by decide +kernel⟩
private theorem row74784 : Cert 80 74784 32 := ⟨by decide +kernel⟩
private theorem row74816 : Cert 80 74816 32 := ⟨by decide +kernel⟩
private theorem row74848 : Cert 80 74848 32 := ⟨by decide +kernel⟩
private theorem row74880 : Cert 80 74880 32 := ⟨by decide +kernel⟩
private theorem row74912 : Cert 80 74912 32 := ⟨by decide +kernel⟩
private theorem row74944 : Cert 80 74944 32 := ⟨by decide +kernel⟩
private theorem row74976 : Cert 80 74976 32 := ⟨by decide +kernel⟩
private theorem row75008 : Cert 80 75008 32 := ⟨by decide +kernel⟩
private theorem row75040 : Cert 80 75040 32 := ⟨by decide +kernel⟩
private theorem row75072 : Cert 80 75072 32 := ⟨by decide +kernel⟩
private theorem row75104 : Cert 80 75104 32 := ⟨by decide +kernel⟩
private theorem row75136 : Cert 80 75136 32 := ⟨by decide +kernel⟩
private theorem row75168 : Cert 80 75168 32 := ⟨by decide +kernel⟩
private theorem row75200 : Cert 80 75200 32 := ⟨by decide +kernel⟩
private theorem row75232 : Cert 80 75232 32 := ⟨by decide +kernel⟩
private theorem row75264 : Cert 80 75264 32 := ⟨by decide +kernel⟩
private theorem row75296 : Cert 80 75296 32 := ⟨by decide +kernel⟩
private theorem row75328 : Cert 80 75328 32 := ⟨by decide +kernel⟩
private theorem row75360 : Cert 80 75360 32 := ⟨by decide +kernel⟩
private theorem row75392 : Cert 80 75392 32 := ⟨by decide +kernel⟩
private theorem row75424 : Cert 80 75424 32 := ⟨by decide +kernel⟩
private theorem row75456 : Cert 80 75456 32 := ⟨by decide +kernel⟩
private theorem row75488 : Cert 80 75488 32 := ⟨by decide +kernel⟩
private theorem row75520 : Cert 80 75520 32 := ⟨by decide +kernel⟩
private theorem row75552 : Cert 80 75552 32 := ⟨by decide +kernel⟩
private theorem row75584 : Cert 80 75584 32 := ⟨by decide +kernel⟩
private theorem row75616 : Cert 80 75616 32 := ⟨by decide +kernel⟩
private theorem row75648 : Cert 80 75648 32 := ⟨by decide +kernel⟩
private theorem row75680 : Cert 80 75680 32 := ⟨by decide +kernel⟩
private theorem row75712 : Cert 80 75712 32 := ⟨by decide +kernel⟩
private theorem row75744 : Cert 80 75744 32 := ⟨by decide +kernel⟩
theorem blockCFM80B73 : Cert 80 74752 1024 :=
  (cat (cat (cat (cat (cat row74752 row74784 rfl) (cat row74816 row74848 rfl) rfl) (cat (cat row74880 row74912 rfl) (cat row74944 row74976 rfl) rfl) rfl) (cat (cat (cat row75008 row75040 rfl) (cat row75072 row75104 rfl) rfl) (cat (cat row75136 row75168 rfl) (cat row75200 row75232 rfl) rfl) rfl) rfl) (cat (cat (cat (cat row75264 row75296 rfl) (cat row75328 row75360 rfl) rfl) (cat (cat row75392 row75424 rfl) (cat row75456 row75488 rfl) rfl) rfl) (cat (cat (cat row75520 row75552 rfl) (cat row75584 row75616 rfl) rfl) (cat (cat row75648 row75680 rfl) (cat row75712 row75744 rfl) rfl) rfl) rfl) rfl)
end SmallCF
