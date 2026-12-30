import CFJoin

namespace SmallCF
set_option maxHeartbeats 80000000
set_option maxRecDepth 30000
set_option Elab.async false
private theorem row64512 : Cert 80 64512 32 := ⟨by decide +kernel⟩
private theorem row64544 : Cert 80 64544 32 := ⟨by decide +kernel⟩
private theorem row64576 : Cert 80 64576 32 := ⟨by decide +kernel⟩
private theorem row64608 : Cert 80 64608 32 := ⟨by decide +kernel⟩
private theorem row64640 : Cert 80 64640 32 := ⟨by decide +kernel⟩
private theorem row64672 : Cert 80 64672 32 := ⟨by decide +kernel⟩
private theorem row64704 : Cert 80 64704 32 := ⟨by decide +kernel⟩
private theorem row64736 : Cert 80 64736 32 := ⟨by decide +kernel⟩
private theorem row64768 : Cert 80 64768 32 := ⟨by decide +kernel⟩
private theorem row64800 : Cert 80 64800 32 := ⟨by decide +kernel⟩
private theorem row64832 : Cert 80 64832 32 := ⟨by decide +kernel⟩
private theorem row64864 : Cert 80 64864 32 := ⟨by decide +kernel⟩
private theorem row64896 : Cert 80 64896 32 := ⟨by decide +kernel⟩
private theorem row64928 : Cert 80 64928 32 := ⟨by decide +kernel⟩
private theorem row64960 : Cert 80 64960 32 := ⟨by decide +kernel⟩
private theorem row64992 : Cert 80 64992 32 := ⟨by decide +kernel⟩
private theorem row65024 : Cert 80 65024 32 := ⟨by decide +kernel⟩
private theorem row65056 : Cert 80 65056 32 := ⟨by decide +kernel⟩
private theorem row65088 : Cert 80 65088 32 := ⟨by decide +kernel⟩
private theorem row65120 : Cert 80 65120 32 := ⟨by decide +kernel⟩
private theorem row65152 : Cert 80 65152 32 := ⟨by decide +kernel⟩
private theorem row65184 : Cert 80 65184 32 := ⟨by decide +kernel⟩
private theorem row65216 : Cert 80 65216 32 := ⟨by decide +kernel⟩
private theorem row65248 : Cert 80 65248 32 := ⟨by decide +kernel⟩
private theorem row65280 : Cert 80 65280 32 := ⟨by decide +kernel⟩
private theorem row65312 : Cert 80 65312 32 := ⟨by decide +kernel⟩
private theorem row65344 : Cert 80 65344 32 := ⟨by decide +kernel⟩
private theorem row65376 : Cert 80 65376 32 := ⟨by decide +kernel⟩
private theorem row65408 : Cert 80 65408 32 := ⟨by decide +kernel⟩
private theorem row65440 : Cert 80 65440 32 := ⟨by decide +kernel⟩
private theorem row65472 : Cert 80 65472 32 := ⟨by decide +kernel⟩
private theorem row65504 : Cert 80 65504 32 := ⟨by decide +kernel⟩
theorem blockCFM80B63 : Cert 80 64512 1024 :=
  (cat (cat (cat (cat (cat row64512 row64544 rfl) (cat row64576 row64608 rfl) rfl) (cat (cat row64640 row64672 rfl) (cat row64704 row64736 rfl) rfl) rfl) (cat (cat (cat row64768 row64800 rfl) (cat row64832 row64864 rfl) rfl) (cat (cat row64896 row64928 rfl) (cat row64960 row64992 rfl) rfl) rfl) rfl) (cat (cat (cat (cat row65024 row65056 rfl) (cat row65088 row65120 rfl) rfl) (cat (cat row65152 row65184 rfl) (cat row65216 row65248 rfl) rfl) rfl) (cat (cat (cat row65280 row65312 rfl) (cat row65344 row65376 rfl) rfl) (cat (cat row65408 row65440 rfl) (cat row65472 row65504 rfl) rfl) rfl) rfl) rfl)
end SmallCF
