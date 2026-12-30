import CFJoin

namespace SmallCF
set_option maxHeartbeats 80000000
set_option maxRecDepth 30000
set_option Elab.async false
private theorem row83968 : Cert 80 83968 32 := ⟨by decide +kernel⟩
private theorem row84000 : Cert 80 84000 32 := ⟨by decide +kernel⟩
private theorem row84032 : Cert 80 84032 32 := ⟨by decide +kernel⟩
private theorem row84064 : Cert 80 84064 32 := ⟨by decide +kernel⟩
private theorem row84096 : Cert 80 84096 32 := ⟨by decide +kernel⟩
private theorem row84128 : Cert 80 84128 32 := ⟨by decide +kernel⟩
private theorem row84160 : Cert 80 84160 32 := ⟨by decide +kernel⟩
private theorem row84192 : Cert 80 84192 32 := ⟨by decide +kernel⟩
private theorem row84224 : Cert 80 84224 32 := ⟨by decide +kernel⟩
private theorem row84256 : Cert 80 84256 32 := ⟨by decide +kernel⟩
private theorem row84288 : Cert 80 84288 32 := ⟨by decide +kernel⟩
private theorem row84320 : Cert 80 84320 32 := ⟨by decide +kernel⟩
private theorem row84352 : Cert 80 84352 32 := ⟨by decide +kernel⟩
private theorem row84384 : Cert 80 84384 32 := ⟨by decide +kernel⟩
private theorem row84416 : Cert 80 84416 32 := ⟨by decide +kernel⟩
private theorem row84448 : Cert 80 84448 32 := ⟨by decide +kernel⟩
private theorem row84480 : Cert 80 84480 32 := ⟨by decide +kernel⟩
private theorem row84512 : Cert 80 84512 32 := ⟨by decide +kernel⟩
private theorem row84544 : Cert 80 84544 32 := ⟨by decide +kernel⟩
private theorem row84576 : Cert 80 84576 32 := ⟨by decide +kernel⟩
private theorem row84608 : Cert 80 84608 32 := ⟨by decide +kernel⟩
private theorem row84640 : Cert 80 84640 32 := ⟨by decide +kernel⟩
private theorem row84672 : Cert 80 84672 32 := ⟨by decide +kernel⟩
private theorem row84704 : Cert 80 84704 32 := ⟨by decide +kernel⟩
private theorem row84736 : Cert 80 84736 32 := ⟨by decide +kernel⟩
private theorem row84768 : Cert 80 84768 32 := ⟨by decide +kernel⟩
private theorem row84800 : Cert 80 84800 32 := ⟨by decide +kernel⟩
private theorem row84832 : Cert 80 84832 32 := ⟨by decide +kernel⟩
private theorem row84864 : Cert 80 84864 32 := ⟨by decide +kernel⟩
private theorem row84896 : Cert 80 84896 32 := ⟨by decide +kernel⟩
private theorem row84928 : Cert 80 84928 32 := ⟨by decide +kernel⟩
private theorem row84960 : Cert 80 84960 32 := ⟨by decide +kernel⟩
theorem blockCFM80B82 : Cert 80 83968 1024 :=
  (cat (cat (cat (cat (cat row83968 row84000 rfl) (cat row84032 row84064 rfl) rfl) (cat (cat row84096 row84128 rfl) (cat row84160 row84192 rfl) rfl) rfl) (cat (cat (cat row84224 row84256 rfl) (cat row84288 row84320 rfl) rfl) (cat (cat row84352 row84384 rfl) (cat row84416 row84448 rfl) rfl) rfl) rfl) (cat (cat (cat (cat row84480 row84512 rfl) (cat row84544 row84576 rfl) rfl) (cat (cat row84608 row84640 rfl) (cat row84672 row84704 rfl) rfl) rfl) (cat (cat (cat row84736 row84768 rfl) (cat row84800 row84832 rfl) rfl) (cat (cat row84864 row84896 rfl) (cat row84928 row84960 rfl) rfl) rfl) rfl) rfl)
end SmallCF
