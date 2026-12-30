import CFJoin

namespace SmallCF
set_option maxHeartbeats 80000000
set_option maxRecDepth 30000
set_option Elab.async false
private theorem row61440 : Cert 80 61440 32 := ⟨by decide +kernel⟩
private theorem row61472 : Cert 80 61472 32 := ⟨by decide +kernel⟩
private theorem row61504 : Cert 80 61504 32 := ⟨by decide +kernel⟩
private theorem row61536 : Cert 80 61536 32 := ⟨by decide +kernel⟩
private theorem row61568 : Cert 80 61568 32 := ⟨by decide +kernel⟩
private theorem row61600 : Cert 80 61600 32 := ⟨by decide +kernel⟩
private theorem row61632 : Cert 80 61632 32 := ⟨by decide +kernel⟩
private theorem row61664 : Cert 80 61664 32 := ⟨by decide +kernel⟩
private theorem row61696 : Cert 80 61696 32 := ⟨by decide +kernel⟩
private theorem row61728 : Cert 80 61728 32 := ⟨by decide +kernel⟩
private theorem row61760 : Cert 80 61760 32 := ⟨by decide +kernel⟩
private theorem row61792 : Cert 80 61792 32 := ⟨by decide +kernel⟩
private theorem row61824 : Cert 80 61824 32 := ⟨by decide +kernel⟩
private theorem row61856 : Cert 80 61856 32 := ⟨by decide +kernel⟩
private theorem row61888 : Cert 80 61888 32 := ⟨by decide +kernel⟩
private theorem row61920 : Cert 80 61920 32 := ⟨by decide +kernel⟩
private theorem row61952 : Cert 80 61952 32 := ⟨by decide +kernel⟩
private theorem row61984 : Cert 80 61984 32 := ⟨by decide +kernel⟩
private theorem row62016 : Cert 80 62016 32 := ⟨by decide +kernel⟩
private theorem row62048 : Cert 80 62048 32 := ⟨by decide +kernel⟩
private theorem row62080 : Cert 80 62080 32 := ⟨by decide +kernel⟩
private theorem row62112 : Cert 80 62112 32 := ⟨by decide +kernel⟩
private theorem row62144 : Cert 80 62144 32 := ⟨by decide +kernel⟩
private theorem row62176 : Cert 80 62176 32 := ⟨by decide +kernel⟩
private theorem row62208 : Cert 80 62208 32 := ⟨by decide +kernel⟩
private theorem row62240 : Cert 80 62240 32 := ⟨by decide +kernel⟩
private theorem row62272 : Cert 80 62272 32 := ⟨by decide +kernel⟩
private theorem row62304 : Cert 80 62304 32 := ⟨by decide +kernel⟩
private theorem row62336 : Cert 80 62336 32 := ⟨by decide +kernel⟩
private theorem row62368 : Cert 80 62368 32 := ⟨by decide +kernel⟩
private theorem row62400 : Cert 80 62400 32 := ⟨by decide +kernel⟩
private theorem row62432 : Cert 80 62432 32 := ⟨by decide +kernel⟩
theorem blockCFM80B60 : Cert 80 61440 1024 :=
  (cat (cat (cat (cat (cat row61440 row61472 rfl) (cat row61504 row61536 rfl) rfl) (cat (cat row61568 row61600 rfl) (cat row61632 row61664 rfl) rfl) rfl) (cat (cat (cat row61696 row61728 rfl) (cat row61760 row61792 rfl) rfl) (cat (cat row61824 row61856 rfl) (cat row61888 row61920 rfl) rfl) rfl) rfl) (cat (cat (cat (cat row61952 row61984 rfl) (cat row62016 row62048 rfl) rfl) (cat (cat row62080 row62112 rfl) (cat row62144 row62176 rfl) rfl) rfl) (cat (cat (cat row62208 row62240 rfl) (cat row62272 row62304 rfl) rfl) (cat (cat row62336 row62368 rfl) (cat row62400 row62432 rfl) rfl) rfl) rfl) rfl)
end SmallCF
