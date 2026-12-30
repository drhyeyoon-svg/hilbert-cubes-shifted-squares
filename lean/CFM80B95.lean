import CFJoin

namespace SmallCF
set_option maxHeartbeats 80000000
set_option maxRecDepth 30000
set_option Elab.async false
private theorem row97280 : Cert 80 97280 32 := ⟨by decide +kernel⟩
private theorem row97312 : Cert 80 97312 32 := ⟨by decide +kernel⟩
private theorem row97344 : Cert 80 97344 32 := ⟨by decide +kernel⟩
private theorem row97376 : Cert 80 97376 32 := ⟨by decide +kernel⟩
private theorem row97408 : Cert 80 97408 32 := ⟨by decide +kernel⟩
private theorem row97440 : Cert 80 97440 32 := ⟨by decide +kernel⟩
private theorem row97472 : Cert 80 97472 32 := ⟨by decide +kernel⟩
private theorem row97504 : Cert 80 97504 32 := ⟨by decide +kernel⟩
private theorem row97536 : Cert 80 97536 32 := ⟨by decide +kernel⟩
private theorem row97568 : Cert 80 97568 32 := ⟨by decide +kernel⟩
private theorem row97600 : Cert 80 97600 32 := ⟨by decide +kernel⟩
private theorem row97632 : Cert 80 97632 32 := ⟨by decide +kernel⟩
private theorem row97664 : Cert 80 97664 32 := ⟨by decide +kernel⟩
private theorem row97696 : Cert 80 97696 32 := ⟨by decide +kernel⟩
private theorem row97728 : Cert 80 97728 32 := ⟨by decide +kernel⟩
private theorem row97760 : Cert 80 97760 32 := ⟨by decide +kernel⟩
private theorem row97792 : Cert 80 97792 32 := ⟨by decide +kernel⟩
private theorem row97824 : Cert 80 97824 32 := ⟨by decide +kernel⟩
private theorem row97856 : Cert 80 97856 32 := ⟨by decide +kernel⟩
private theorem row97888 : Cert 80 97888 32 := ⟨by decide +kernel⟩
private theorem row97920 : Cert 80 97920 32 := ⟨by decide +kernel⟩
private theorem row97952 : Cert 80 97952 32 := ⟨by decide +kernel⟩
private theorem row97984 : Cert 80 97984 32 := ⟨by decide +kernel⟩
private theorem row98016 : Cert 80 98016 32 := ⟨by decide +kernel⟩
private theorem row98048 : Cert 80 98048 32 := ⟨by decide +kernel⟩
private theorem row98080 : Cert 80 98080 32 := ⟨by decide +kernel⟩
private theorem row98112 : Cert 80 98112 32 := ⟨by decide +kernel⟩
private theorem row98144 : Cert 80 98144 32 := ⟨by decide +kernel⟩
private theorem row98176 : Cert 80 98176 32 := ⟨by decide +kernel⟩
private theorem row98208 : Cert 80 98208 32 := ⟨by decide +kernel⟩
private theorem row98240 : Cert 80 98240 32 := ⟨by decide +kernel⟩
private theorem row98272 : Cert 80 98272 32 := ⟨by decide +kernel⟩
theorem blockCFM80B95 : Cert 80 97280 1024 :=
  (cat (cat (cat (cat (cat row97280 row97312 rfl) (cat row97344 row97376 rfl) rfl) (cat (cat row97408 row97440 rfl) (cat row97472 row97504 rfl) rfl) rfl) (cat (cat (cat row97536 row97568 rfl) (cat row97600 row97632 rfl) rfl) (cat (cat row97664 row97696 rfl) (cat row97728 row97760 rfl) rfl) rfl) rfl) (cat (cat (cat (cat row97792 row97824 rfl) (cat row97856 row97888 rfl) rfl) (cat (cat row97920 row97952 rfl) (cat row97984 row98016 rfl) rfl) rfl) (cat (cat (cat row98048 row98080 rfl) (cat row98112 row98144 rfl) rfl) (cat (cat row98176 row98208 rfl) (cat row98240 row98272 rfl) rfl) rfl) rfl) rfl)
end SmallCF
