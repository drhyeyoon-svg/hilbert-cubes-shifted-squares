import CFJoin

namespace SmallCF
set_option maxHeartbeats 80000000
set_option maxRecDepth 30000
set_option Elab.async false
private theorem row40960 : Cert 80 40960 32 := ⟨by decide +kernel⟩
private theorem row40992 : Cert 80 40992 32 := ⟨by decide +kernel⟩
private theorem row41024 : Cert 80 41024 32 := ⟨by decide +kernel⟩
private theorem row41056 : Cert 80 41056 32 := ⟨by decide +kernel⟩
private theorem row41088 : Cert 80 41088 32 := ⟨by decide +kernel⟩
private theorem row41120 : Cert 80 41120 32 := ⟨by decide +kernel⟩
private theorem row41152 : Cert 80 41152 32 := ⟨by decide +kernel⟩
private theorem row41184 : Cert 80 41184 32 := ⟨by decide +kernel⟩
private theorem row41216 : Cert 80 41216 32 := ⟨by decide +kernel⟩
private theorem row41248 : Cert 80 41248 32 := ⟨by decide +kernel⟩
private theorem row41280 : Cert 80 41280 32 := ⟨by decide +kernel⟩
private theorem row41312 : Cert 80 41312 32 := ⟨by decide +kernel⟩
private theorem row41344 : Cert 80 41344 32 := ⟨by decide +kernel⟩
private theorem row41376 : Cert 80 41376 32 := ⟨by decide +kernel⟩
private theorem row41408 : Cert 80 41408 32 := ⟨by decide +kernel⟩
private theorem row41440 : Cert 80 41440 32 := ⟨by decide +kernel⟩
private theorem row41472 : Cert 80 41472 32 := ⟨by decide +kernel⟩
private theorem row41504 : Cert 80 41504 32 := ⟨by decide +kernel⟩
private theorem row41536 : Cert 80 41536 32 := ⟨by decide +kernel⟩
private theorem row41568 : Cert 80 41568 32 := ⟨by decide +kernel⟩
private theorem row41600 : Cert 80 41600 32 := ⟨by decide +kernel⟩
private theorem row41632 : Cert 80 41632 32 := ⟨by decide +kernel⟩
private theorem row41664 : Cert 80 41664 32 := ⟨by decide +kernel⟩
private theorem row41696 : Cert 80 41696 32 := ⟨by decide +kernel⟩
private theorem row41728 : Cert 80 41728 32 := ⟨by decide +kernel⟩
private theorem row41760 : Cert 80 41760 32 := ⟨by decide +kernel⟩
private theorem row41792 : Cert 80 41792 32 := ⟨by decide +kernel⟩
private theorem row41824 : Cert 80 41824 32 := ⟨by decide +kernel⟩
private theorem row41856 : Cert 80 41856 32 := ⟨by decide +kernel⟩
private theorem row41888 : Cert 80 41888 32 := ⟨by decide +kernel⟩
private theorem row41920 : Cert 80 41920 32 := ⟨by decide +kernel⟩
private theorem row41952 : Cert 80 41952 32 := ⟨by decide +kernel⟩
theorem blockCFM80B40 : Cert 80 40960 1024 :=
  (cat (cat (cat (cat (cat row40960 row40992 rfl) (cat row41024 row41056 rfl) rfl) (cat (cat row41088 row41120 rfl) (cat row41152 row41184 rfl) rfl) rfl) (cat (cat (cat row41216 row41248 rfl) (cat row41280 row41312 rfl) rfl) (cat (cat row41344 row41376 rfl) (cat row41408 row41440 rfl) rfl) rfl) rfl) (cat (cat (cat (cat row41472 row41504 rfl) (cat row41536 row41568 rfl) rfl) (cat (cat row41600 row41632 rfl) (cat row41664 row41696 rfl) rfl) rfl) (cat (cat (cat row41728 row41760 rfl) (cat row41792 row41824 rfl) rfl) (cat (cat row41856 row41888 rfl) (cat row41920 row41952 rfl) rfl) rfl) rfl) rfl)
end SmallCF
