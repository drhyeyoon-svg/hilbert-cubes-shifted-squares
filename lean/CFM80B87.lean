import CFJoin

namespace SmallCF
set_option maxHeartbeats 80000000
set_option maxRecDepth 30000
set_option Elab.async false
private theorem row89088 : Cert 80 89088 32 := ⟨by decide +kernel⟩
private theorem row89120 : Cert 80 89120 32 := ⟨by decide +kernel⟩
private theorem row89152 : Cert 80 89152 32 := ⟨by decide +kernel⟩
private theorem row89184 : Cert 80 89184 32 := ⟨by decide +kernel⟩
private theorem row89216 : Cert 80 89216 32 := ⟨by decide +kernel⟩
private theorem row89248 : Cert 80 89248 32 := ⟨by decide +kernel⟩
private theorem row89280 : Cert 80 89280 32 := ⟨by decide +kernel⟩
private theorem row89312 : Cert 80 89312 32 := ⟨by decide +kernel⟩
private theorem row89344 : Cert 80 89344 32 := ⟨by decide +kernel⟩
private theorem row89376 : Cert 80 89376 32 := ⟨by decide +kernel⟩
private theorem row89408 : Cert 80 89408 32 := ⟨by decide +kernel⟩
private theorem row89440 : Cert 80 89440 32 := ⟨by decide +kernel⟩
private theorem row89472 : Cert 80 89472 32 := ⟨by decide +kernel⟩
private theorem row89504 : Cert 80 89504 32 := ⟨by decide +kernel⟩
private theorem row89536 : Cert 80 89536 32 := ⟨by decide +kernel⟩
private theorem row89568 : Cert 80 89568 32 := ⟨by decide +kernel⟩
private theorem row89600 : Cert 80 89600 32 := ⟨by decide +kernel⟩
private theorem row89632 : Cert 80 89632 32 := ⟨by decide +kernel⟩
private theorem row89664 : Cert 80 89664 32 := ⟨by decide +kernel⟩
private theorem row89696 : Cert 80 89696 32 := ⟨by decide +kernel⟩
private theorem row89728 : Cert 80 89728 32 := ⟨by decide +kernel⟩
private theorem row89760 : Cert 80 89760 32 := ⟨by decide +kernel⟩
private theorem row89792 : Cert 80 89792 32 := ⟨by decide +kernel⟩
private theorem row89824 : Cert 80 89824 32 := ⟨by decide +kernel⟩
private theorem row89856 : Cert 80 89856 32 := ⟨by decide +kernel⟩
private theorem row89888 : Cert 80 89888 32 := ⟨by decide +kernel⟩
private theorem row89920 : Cert 80 89920 32 := ⟨by decide +kernel⟩
private theorem row89952 : Cert 80 89952 32 := ⟨by decide +kernel⟩
private theorem row89984 : Cert 80 89984 32 := ⟨by decide +kernel⟩
private theorem row90016 : Cert 80 90016 32 := ⟨by decide +kernel⟩
private theorem row90048 : Cert 80 90048 32 := ⟨by decide +kernel⟩
private theorem row90080 : Cert 80 90080 32 := ⟨by decide +kernel⟩
theorem blockCFM80B87 : Cert 80 89088 1024 :=
  (cat (cat (cat (cat (cat row89088 row89120 rfl) (cat row89152 row89184 rfl) rfl) (cat (cat row89216 row89248 rfl) (cat row89280 row89312 rfl) rfl) rfl) (cat (cat (cat row89344 row89376 rfl) (cat row89408 row89440 rfl) rfl) (cat (cat row89472 row89504 rfl) (cat row89536 row89568 rfl) rfl) rfl) rfl) (cat (cat (cat (cat row89600 row89632 rfl) (cat row89664 row89696 rfl) rfl) (cat (cat row89728 row89760 rfl) (cat row89792 row89824 rfl) rfl) rfl) (cat (cat (cat row89856 row89888 rfl) (cat row89920 row89952 rfl) rfl) (cat (cat row89984 row90016 rfl) (cat row90048 row90080 rfl) rfl) rfl) rfl) rfl)
end SmallCF
