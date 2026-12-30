import CFJoin

namespace SmallCF
set_option maxHeartbeats 80000000
set_option maxRecDepth 30000
set_option Elab.async false
private theorem row39936 : Cert 80 39936 32 := ⟨by decide +kernel⟩
private theorem row39968 : Cert 80 39968 32 := ⟨by decide +kernel⟩
private theorem row40000 : Cert 80 40000 32 := ⟨by decide +kernel⟩
private theorem row40032 : Cert 80 40032 32 := ⟨by decide +kernel⟩
private theorem row40064 : Cert 80 40064 32 := ⟨by decide +kernel⟩
private theorem row40096 : Cert 80 40096 32 := ⟨by decide +kernel⟩
private theorem row40128 : Cert 80 40128 32 := ⟨by decide +kernel⟩
private theorem row40160 : Cert 80 40160 32 := ⟨by decide +kernel⟩
private theorem row40192 : Cert 80 40192 32 := ⟨by decide +kernel⟩
private theorem row40224 : Cert 80 40224 32 := ⟨by decide +kernel⟩
private theorem row40256 : Cert 80 40256 32 := ⟨by decide +kernel⟩
private theorem row40288 : Cert 80 40288 32 := ⟨by decide +kernel⟩
private theorem row40320 : Cert 80 40320 32 := ⟨by decide +kernel⟩
private theorem row40352 : Cert 80 40352 32 := ⟨by decide +kernel⟩
private theorem row40384 : Cert 80 40384 32 := ⟨by decide +kernel⟩
private theorem row40416 : Cert 80 40416 32 := ⟨by decide +kernel⟩
private theorem row40448 : Cert 80 40448 32 := ⟨by decide +kernel⟩
private theorem row40480 : Cert 80 40480 32 := ⟨by decide +kernel⟩
private theorem row40512 : Cert 80 40512 32 := ⟨by decide +kernel⟩
private theorem row40544 : Cert 80 40544 32 := ⟨by decide +kernel⟩
private theorem row40576 : Cert 80 40576 32 := ⟨by decide +kernel⟩
private theorem row40608 : Cert 80 40608 32 := ⟨by decide +kernel⟩
private theorem row40640 : Cert 80 40640 32 := ⟨by decide +kernel⟩
private theorem row40672 : Cert 80 40672 32 := ⟨by decide +kernel⟩
private theorem row40704 : Cert 80 40704 32 := ⟨by decide +kernel⟩
private theorem row40736 : Cert 80 40736 32 := ⟨by decide +kernel⟩
private theorem row40768 : Cert 80 40768 32 := ⟨by decide +kernel⟩
private theorem row40800 : Cert 80 40800 32 := ⟨by decide +kernel⟩
private theorem row40832 : Cert 80 40832 32 := ⟨by decide +kernel⟩
private theorem row40864 : Cert 80 40864 32 := ⟨by decide +kernel⟩
private theorem row40896 : Cert 80 40896 32 := ⟨by decide +kernel⟩
private theorem row40928 : Cert 80 40928 32 := ⟨by decide +kernel⟩
theorem blockCFM80B39 : Cert 80 39936 1024 :=
  (cat (cat (cat (cat (cat row39936 row39968 rfl) (cat row40000 row40032 rfl) rfl) (cat (cat row40064 row40096 rfl) (cat row40128 row40160 rfl) rfl) rfl) (cat (cat (cat row40192 row40224 rfl) (cat row40256 row40288 rfl) rfl) (cat (cat row40320 row40352 rfl) (cat row40384 row40416 rfl) rfl) rfl) rfl) (cat (cat (cat (cat row40448 row40480 rfl) (cat row40512 row40544 rfl) rfl) (cat (cat row40576 row40608 rfl) (cat row40640 row40672 rfl) rfl) rfl) (cat (cat (cat row40704 row40736 rfl) (cat row40768 row40800 rfl) rfl) (cat (cat row40832 row40864 rfl) (cat row40896 row40928 rfl) rfl) rfl) rfl) rfl)
end SmallCF
