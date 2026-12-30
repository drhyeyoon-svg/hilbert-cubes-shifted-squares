import CFJoin

namespace SmallCF
set_option maxHeartbeats 80000000
set_option maxRecDepth 30000
set_option Elab.async false
private theorem row73728 : Cert 80 73728 32 := ⟨by decide +kernel⟩
private theorem row73760 : Cert 80 73760 32 := ⟨by decide +kernel⟩
private theorem row73792 : Cert 80 73792 32 := ⟨by decide +kernel⟩
private theorem row73824 : Cert 80 73824 32 := ⟨by decide +kernel⟩
private theorem row73856 : Cert 80 73856 32 := ⟨by decide +kernel⟩
private theorem row73888 : Cert 80 73888 32 := ⟨by decide +kernel⟩
private theorem row73920 : Cert 80 73920 32 := ⟨by decide +kernel⟩
private theorem row73952 : Cert 80 73952 32 := ⟨by decide +kernel⟩
private theorem row73984 : Cert 80 73984 32 := ⟨by decide +kernel⟩
private theorem row74016 : Cert 80 74016 32 := ⟨by decide +kernel⟩
private theorem row74048 : Cert 80 74048 32 := ⟨by decide +kernel⟩
private theorem row74080 : Cert 80 74080 32 := ⟨by decide +kernel⟩
private theorem row74112 : Cert 80 74112 32 := ⟨by decide +kernel⟩
private theorem row74144 : Cert 80 74144 32 := ⟨by decide +kernel⟩
private theorem row74176 : Cert 80 74176 32 := ⟨by decide +kernel⟩
private theorem row74208 : Cert 80 74208 32 := ⟨by decide +kernel⟩
private theorem row74240 : Cert 80 74240 32 := ⟨by decide +kernel⟩
private theorem row74272 : Cert 80 74272 32 := ⟨by decide +kernel⟩
private theorem row74304 : Cert 80 74304 32 := ⟨by decide +kernel⟩
private theorem row74336 : Cert 80 74336 32 := ⟨by decide +kernel⟩
private theorem row74368 : Cert 80 74368 32 := ⟨by decide +kernel⟩
private theorem row74400 : Cert 80 74400 32 := ⟨by decide +kernel⟩
private theorem row74432 : Cert 80 74432 32 := ⟨by decide +kernel⟩
private theorem row74464 : Cert 80 74464 32 := ⟨by decide +kernel⟩
private theorem row74496 : Cert 80 74496 32 := ⟨by decide +kernel⟩
private theorem row74528 : Cert 80 74528 32 := ⟨by decide +kernel⟩
private theorem row74560 : Cert 80 74560 32 := ⟨by decide +kernel⟩
private theorem row74592 : Cert 80 74592 32 := ⟨by decide +kernel⟩
private theorem row74624 : Cert 80 74624 32 := ⟨by decide +kernel⟩
private theorem row74656 : Cert 80 74656 32 := ⟨by decide +kernel⟩
private theorem row74688 : Cert 80 74688 32 := ⟨by decide +kernel⟩
private theorem row74720 : Cert 80 74720 32 := ⟨by decide +kernel⟩
theorem blockCFM80B72 : Cert 80 73728 1024 :=
  (cat (cat (cat (cat (cat row73728 row73760 rfl) (cat row73792 row73824 rfl) rfl) (cat (cat row73856 row73888 rfl) (cat row73920 row73952 rfl) rfl) rfl) (cat (cat (cat row73984 row74016 rfl) (cat row74048 row74080 rfl) rfl) (cat (cat row74112 row74144 rfl) (cat row74176 row74208 rfl) rfl) rfl) rfl) (cat (cat (cat (cat row74240 row74272 rfl) (cat row74304 row74336 rfl) rfl) (cat (cat row74368 row74400 rfl) (cat row74432 row74464 rfl) rfl) rfl) (cat (cat (cat row74496 row74528 rfl) (cat row74560 row74592 rfl) rfl) (cat (cat row74624 row74656 rfl) (cat row74688 row74720 rfl) rfl) rfl) rfl) rfl)
end SmallCF
