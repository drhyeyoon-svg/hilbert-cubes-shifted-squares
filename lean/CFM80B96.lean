import CFJoin

namespace SmallCF
set_option maxHeartbeats 80000000
set_option maxRecDepth 30000
set_option Elab.async false
private theorem row98304 : Cert 80 98304 32 := ⟨by decide +kernel⟩
private theorem row98336 : Cert 80 98336 32 := ⟨by decide +kernel⟩
private theorem row98368 : Cert 80 98368 32 := ⟨by decide +kernel⟩
private theorem row98400 : Cert 80 98400 32 := ⟨by decide +kernel⟩
private theorem row98432 : Cert 80 98432 32 := ⟨by decide +kernel⟩
private theorem row98464 : Cert 80 98464 32 := ⟨by decide +kernel⟩
private theorem row98496 : Cert 80 98496 32 := ⟨by decide +kernel⟩
private theorem row98528 : Cert 80 98528 32 := ⟨by decide +kernel⟩
private theorem row98560 : Cert 80 98560 32 := ⟨by decide +kernel⟩
private theorem row98592 : Cert 80 98592 32 := ⟨by decide +kernel⟩
private theorem row98624 : Cert 80 98624 32 := ⟨by decide +kernel⟩
private theorem row98656 : Cert 80 98656 32 := ⟨by decide +kernel⟩
private theorem row98688 : Cert 80 98688 32 := ⟨by decide +kernel⟩
private theorem row98720 : Cert 80 98720 32 := ⟨by decide +kernel⟩
private theorem row98752 : Cert 80 98752 32 := ⟨by decide +kernel⟩
private theorem row98784 : Cert 80 98784 32 := ⟨by decide +kernel⟩
private theorem row98816 : Cert 80 98816 32 := ⟨by decide +kernel⟩
private theorem row98848 : Cert 80 98848 32 := ⟨by decide +kernel⟩
private theorem row98880 : Cert 80 98880 32 := ⟨by decide +kernel⟩
private theorem row98912 : Cert 80 98912 32 := ⟨by decide +kernel⟩
private theorem row98944 : Cert 80 98944 32 := ⟨by decide +kernel⟩
private theorem row98976 : Cert 80 98976 32 := ⟨by decide +kernel⟩
private theorem row99008 : Cert 80 99008 32 := ⟨by decide +kernel⟩
private theorem row99040 : Cert 80 99040 32 := ⟨by decide +kernel⟩
private theorem row99072 : Cert 80 99072 32 := ⟨by decide +kernel⟩
private theorem row99104 : Cert 80 99104 32 := ⟨by decide +kernel⟩
private theorem row99136 : Cert 80 99136 32 := ⟨by decide +kernel⟩
private theorem row99168 : Cert 80 99168 32 := ⟨by decide +kernel⟩
private theorem row99200 : Cert 80 99200 32 := ⟨by decide +kernel⟩
private theorem row99232 : Cert 80 99232 32 := ⟨by decide +kernel⟩
private theorem row99264 : Cert 80 99264 32 := ⟨by decide +kernel⟩
private theorem row99296 : Cert 80 99296 32 := ⟨by decide +kernel⟩
theorem blockCFM80B96 : Cert 80 98304 1024 :=
  (cat (cat (cat (cat (cat row98304 row98336 rfl) (cat row98368 row98400 rfl) rfl) (cat (cat row98432 row98464 rfl) (cat row98496 row98528 rfl) rfl) rfl) (cat (cat (cat row98560 row98592 rfl) (cat row98624 row98656 rfl) rfl) (cat (cat row98688 row98720 rfl) (cat row98752 row98784 rfl) rfl) rfl) rfl) (cat (cat (cat (cat row98816 row98848 rfl) (cat row98880 row98912 rfl) rfl) (cat (cat row98944 row98976 rfl) (cat row99008 row99040 rfl) rfl) rfl) (cat (cat (cat row99072 row99104 rfl) (cat row99136 row99168 rfl) rfl) (cat (cat row99200 row99232 rfl) (cat row99264 row99296 rfl) rfl) rfl) rfl) rfl)
end SmallCF
