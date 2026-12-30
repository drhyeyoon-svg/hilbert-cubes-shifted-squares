import CFJoin

namespace SmallCF
set_option maxHeartbeats 80000000
set_option maxRecDepth 30000
set_option Elab.async false
private theorem row77824 : Cert 80 77824 32 := ⟨by decide +kernel⟩
private theorem row77856 : Cert 80 77856 32 := ⟨by decide +kernel⟩
private theorem row77888 : Cert 80 77888 32 := ⟨by decide +kernel⟩
private theorem row77920 : Cert 80 77920 32 := ⟨by decide +kernel⟩
private theorem row77952 : Cert 80 77952 32 := ⟨by decide +kernel⟩
private theorem row77984 : Cert 80 77984 32 := ⟨by decide +kernel⟩
private theorem row78016 : Cert 80 78016 32 := ⟨by decide +kernel⟩
private theorem row78048 : Cert 80 78048 32 := ⟨by decide +kernel⟩
private theorem row78080 : Cert 80 78080 32 := ⟨by decide +kernel⟩
private theorem row78112 : Cert 80 78112 32 := ⟨by decide +kernel⟩
private theorem row78144 : Cert 80 78144 32 := ⟨by decide +kernel⟩
private theorem row78176 : Cert 80 78176 32 := ⟨by decide +kernel⟩
private theorem row78208 : Cert 80 78208 32 := ⟨by decide +kernel⟩
private theorem row78240 : Cert 80 78240 32 := ⟨by decide +kernel⟩
private theorem row78272 : Cert 80 78272 32 := ⟨by decide +kernel⟩
private theorem row78304 : Cert 80 78304 32 := ⟨by decide +kernel⟩
private theorem row78336 : Cert 80 78336 32 := ⟨by decide +kernel⟩
private theorem row78368 : Cert 80 78368 32 := ⟨by decide +kernel⟩
private theorem row78400 : Cert 80 78400 32 := ⟨by decide +kernel⟩
private theorem row78432 : Cert 80 78432 32 := ⟨by decide +kernel⟩
private theorem row78464 : Cert 80 78464 32 := ⟨by decide +kernel⟩
private theorem row78496 : Cert 80 78496 32 := ⟨by decide +kernel⟩
private theorem row78528 : Cert 80 78528 32 := ⟨by decide +kernel⟩
private theorem row78560 : Cert 80 78560 32 := ⟨by decide +kernel⟩
private theorem row78592 : Cert 80 78592 32 := ⟨by decide +kernel⟩
private theorem row78624 : Cert 80 78624 32 := ⟨by decide +kernel⟩
private theorem row78656 : Cert 80 78656 32 := ⟨by decide +kernel⟩
private theorem row78688 : Cert 80 78688 32 := ⟨by decide +kernel⟩
private theorem row78720 : Cert 80 78720 32 := ⟨by decide +kernel⟩
private theorem row78752 : Cert 80 78752 32 := ⟨by decide +kernel⟩
private theorem row78784 : Cert 80 78784 32 := ⟨by decide +kernel⟩
private theorem row78816 : Cert 80 78816 32 := ⟨by decide +kernel⟩
theorem blockCFM80B76 : Cert 80 77824 1024 :=
  (cat (cat (cat (cat (cat row77824 row77856 rfl) (cat row77888 row77920 rfl) rfl) (cat (cat row77952 row77984 rfl) (cat row78016 row78048 rfl) rfl) rfl) (cat (cat (cat row78080 row78112 rfl) (cat row78144 row78176 rfl) rfl) (cat (cat row78208 row78240 rfl) (cat row78272 row78304 rfl) rfl) rfl) rfl) (cat (cat (cat (cat row78336 row78368 rfl) (cat row78400 row78432 rfl) rfl) (cat (cat row78464 row78496 rfl) (cat row78528 row78560 rfl) rfl) rfl) (cat (cat (cat row78592 row78624 rfl) (cat row78656 row78688 rfl) rfl) (cat (cat row78720 row78752 rfl) (cat row78784 row78816 rfl) rfl) rfl) rfl) rfl)
end SmallCF
