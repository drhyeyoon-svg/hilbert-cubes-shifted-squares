import CFJoin

namespace SmallCF
set_option maxHeartbeats 80000000
set_option maxRecDepth 30000
set_option Elab.async false
private theorem row48128 : Cert 80 48128 32 := ⟨by decide +kernel⟩
private theorem row48160 : Cert 80 48160 32 := ⟨by decide +kernel⟩
private theorem row48192 : Cert 80 48192 32 := ⟨by decide +kernel⟩
private theorem row48224 : Cert 80 48224 32 := ⟨by decide +kernel⟩
private theorem row48256 : Cert 80 48256 32 := ⟨by decide +kernel⟩
private theorem row48288 : Cert 80 48288 32 := ⟨by decide +kernel⟩
private theorem row48320 : Cert 80 48320 32 := ⟨by decide +kernel⟩
private theorem row48352 : Cert 80 48352 32 := ⟨by decide +kernel⟩
private theorem row48384 : Cert 80 48384 32 := ⟨by decide +kernel⟩
private theorem row48416 : Cert 80 48416 32 := ⟨by decide +kernel⟩
private theorem row48448 : Cert 80 48448 32 := ⟨by decide +kernel⟩
private theorem row48480 : Cert 80 48480 32 := ⟨by decide +kernel⟩
private theorem row48512 : Cert 80 48512 32 := ⟨by decide +kernel⟩
private theorem row48544 : Cert 80 48544 32 := ⟨by decide +kernel⟩
private theorem row48576 : Cert 80 48576 32 := ⟨by decide +kernel⟩
private theorem row48608 : Cert 80 48608 32 := ⟨by decide +kernel⟩
private theorem row48640 : Cert 80 48640 32 := ⟨by decide +kernel⟩
private theorem row48672 : Cert 80 48672 32 := ⟨by decide +kernel⟩
private theorem row48704 : Cert 80 48704 32 := ⟨by decide +kernel⟩
private theorem row48736 : Cert 80 48736 32 := ⟨by decide +kernel⟩
private theorem row48768 : Cert 80 48768 32 := ⟨by decide +kernel⟩
private theorem row48800 : Cert 80 48800 32 := ⟨by decide +kernel⟩
private theorem row48832 : Cert 80 48832 32 := ⟨by decide +kernel⟩
private theorem row48864 : Cert 80 48864 32 := ⟨by decide +kernel⟩
private theorem row48896 : Cert 80 48896 32 := ⟨by decide +kernel⟩
private theorem row48928 : Cert 80 48928 32 := ⟨by decide +kernel⟩
private theorem row48960 : Cert 80 48960 32 := ⟨by decide +kernel⟩
private theorem row48992 : Cert 80 48992 32 := ⟨by decide +kernel⟩
private theorem row49024 : Cert 80 49024 32 := ⟨by decide +kernel⟩
private theorem row49056 : Cert 80 49056 32 := ⟨by decide +kernel⟩
private theorem row49088 : Cert 80 49088 32 := ⟨by decide +kernel⟩
private theorem row49120 : Cert 80 49120 32 := ⟨by decide +kernel⟩
theorem blockCFM80B47 : Cert 80 48128 1024 :=
  (cat (cat (cat (cat (cat row48128 row48160 rfl) (cat row48192 row48224 rfl) rfl) (cat (cat row48256 row48288 rfl) (cat row48320 row48352 rfl) rfl) rfl) (cat (cat (cat row48384 row48416 rfl) (cat row48448 row48480 rfl) rfl) (cat (cat row48512 row48544 rfl) (cat row48576 row48608 rfl) rfl) rfl) rfl) (cat (cat (cat (cat row48640 row48672 rfl) (cat row48704 row48736 rfl) rfl) (cat (cat row48768 row48800 rfl) (cat row48832 row48864 rfl) rfl) rfl) (cat (cat (cat row48896 row48928 rfl) (cat row48960 row48992 rfl) rfl) (cat (cat row49024 row49056 rfl) (cat row49088 row49120 rfl) rfl) rfl) rfl) rfl)
end SmallCF
