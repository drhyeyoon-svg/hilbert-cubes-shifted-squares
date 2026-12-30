import CFJoin

namespace SmallCF
set_option maxHeartbeats 80000000
set_option maxRecDepth 30000
set_option Elab.async false
private theorem row16384 : Cert 48 16384 32 := ⟨by decide +kernel⟩
private theorem row16416 : Cert 48 16416 32 := ⟨by decide +kernel⟩
private theorem row16448 : Cert 48 16448 32 := ⟨by decide +kernel⟩
private theorem row16480 : Cert 48 16480 32 := ⟨by decide +kernel⟩
private theorem row16512 : Cert 48 16512 32 := ⟨by decide +kernel⟩
private theorem row16544 : Cert 48 16544 32 := ⟨by decide +kernel⟩
private theorem row16576 : Cert 48 16576 32 := ⟨by decide +kernel⟩
private theorem row16608 : Cert 48 16608 32 := ⟨by decide +kernel⟩
private theorem row16640 : Cert 48 16640 32 := ⟨by decide +kernel⟩
private theorem row16672 : Cert 48 16672 32 := ⟨by decide +kernel⟩
private theorem row16704 : Cert 48 16704 32 := ⟨by decide +kernel⟩
private theorem row16736 : Cert 48 16736 32 := ⟨by decide +kernel⟩
private theorem row16768 : Cert 48 16768 32 := ⟨by decide +kernel⟩
private theorem row16800 : Cert 48 16800 32 := ⟨by decide +kernel⟩
private theorem row16832 : Cert 48 16832 32 := ⟨by decide +kernel⟩
private theorem row16864 : Cert 48 16864 32 := ⟨by decide +kernel⟩
private theorem row16896 : Cert 48 16896 32 := ⟨by decide +kernel⟩
private theorem row16928 : Cert 48 16928 32 := ⟨by decide +kernel⟩
private theorem row16960 : Cert 48 16960 32 := ⟨by decide +kernel⟩
private theorem row16992 : Cert 48 16992 32 := ⟨by decide +kernel⟩
private theorem row17024 : Cert 48 17024 32 := ⟨by decide +kernel⟩
private theorem row17056 : Cert 48 17056 32 := ⟨by decide +kernel⟩
private theorem row17088 : Cert 48 17088 32 := ⟨by decide +kernel⟩
private theorem row17120 : Cert 48 17120 32 := ⟨by decide +kernel⟩
private theorem row17152 : Cert 48 17152 32 := ⟨by decide +kernel⟩
private theorem row17184 : Cert 48 17184 32 := ⟨by decide +kernel⟩
private theorem row17216 : Cert 48 17216 32 := ⟨by decide +kernel⟩
private theorem row17248 : Cert 48 17248 32 := ⟨by decide +kernel⟩
private theorem row17280 : Cert 48 17280 32 := ⟨by decide +kernel⟩
private theorem row17312 : Cert 48 17312 32 := ⟨by decide +kernel⟩
private theorem row17344 : Cert 48 17344 32 := ⟨by decide +kernel⟩
private theorem row17376 : Cert 48 17376 32 := ⟨by decide +kernel⟩
theorem blockCFM48B16 : Cert 48 16384 1024 :=
  (cat (cat (cat (cat (cat row16384 row16416 rfl) (cat row16448 row16480 rfl) rfl) (cat (cat row16512 row16544 rfl) (cat row16576 row16608 rfl) rfl) rfl) (cat (cat (cat row16640 row16672 rfl) (cat row16704 row16736 rfl) rfl) (cat (cat row16768 row16800 rfl) (cat row16832 row16864 rfl) rfl) rfl) rfl) (cat (cat (cat (cat row16896 row16928 rfl) (cat row16960 row16992 rfl) rfl) (cat (cat row17024 row17056 rfl) (cat row17088 row17120 rfl) rfl) rfl) (cat (cat (cat row17152 row17184 rfl) (cat row17216 row17248 rfl) rfl) (cat (cat row17280 row17312 rfl) (cat row17344 row17376 rfl) rfl) rfl) rfl) rfl)
end SmallCF
