import CFJoin

namespace SmallCF
set_option maxHeartbeats 80000000
set_option maxRecDepth 30000
set_option Elab.async false
private theorem row22528 : Cert 99 22528 32 := ⟨by decide +kernel⟩
private theorem row22560 : Cert 99 22560 32 := ⟨by decide +kernel⟩
private theorem row22592 : Cert 99 22592 32 := ⟨by decide +kernel⟩
private theorem row22624 : Cert 99 22624 32 := ⟨by decide +kernel⟩
private theorem row22656 : Cert 99 22656 32 := ⟨by decide +kernel⟩
private theorem row22688 : Cert 99 22688 32 := ⟨by decide +kernel⟩
private theorem row22720 : Cert 99 22720 32 := ⟨by decide +kernel⟩
private theorem row22752 : Cert 99 22752 32 := ⟨by decide +kernel⟩
private theorem row22784 : Cert 99 22784 32 := ⟨by decide +kernel⟩
private theorem row22816 : Cert 99 22816 32 := ⟨by decide +kernel⟩
private theorem row22848 : Cert 99 22848 32 := ⟨by decide +kernel⟩
private theorem row22880 : Cert 99 22880 32 := ⟨by decide +kernel⟩
private theorem row22912 : Cert 99 22912 32 := ⟨by decide +kernel⟩
private theorem row22944 : Cert 99 22944 32 := ⟨by decide +kernel⟩
private theorem row22976 : Cert 99 22976 32 := ⟨by decide +kernel⟩
private theorem row23008 : Cert 99 23008 32 := ⟨by decide +kernel⟩
private theorem row23040 : Cert 99 23040 32 := ⟨by decide +kernel⟩
private theorem row23072 : Cert 99 23072 32 := ⟨by decide +kernel⟩
private theorem row23104 : Cert 99 23104 32 := ⟨by decide +kernel⟩
private theorem row23136 : Cert 99 23136 32 := ⟨by decide +kernel⟩
private theorem row23168 : Cert 99 23168 32 := ⟨by decide +kernel⟩
private theorem row23200 : Cert 99 23200 32 := ⟨by decide +kernel⟩
private theorem row23232 : Cert 99 23232 32 := ⟨by decide +kernel⟩
private theorem row23264 : Cert 99 23264 32 := ⟨by decide +kernel⟩
private theorem row23296 : Cert 99 23296 32 := ⟨by decide +kernel⟩
private theorem row23328 : Cert 99 23328 32 := ⟨by decide +kernel⟩
private theorem row23360 : Cert 99 23360 32 := ⟨by decide +kernel⟩
private theorem row23392 : Cert 99 23392 32 := ⟨by decide +kernel⟩
private theorem row23424 : Cert 99 23424 32 := ⟨by decide +kernel⟩
private theorem row23456 : Cert 99 23456 32 := ⟨by decide +kernel⟩
private theorem row23488 : Cert 99 23488 32 := ⟨by decide +kernel⟩
private theorem row23520 : Cert 99 23520 32 := ⟨by decide +kernel⟩
theorem blockCFM99B22 : Cert 99 22528 1024 :=
  (cat (cat (cat (cat (cat row22528 row22560 rfl) (cat row22592 row22624 rfl) rfl) (cat (cat row22656 row22688 rfl) (cat row22720 row22752 rfl) rfl) rfl) (cat (cat (cat row22784 row22816 rfl) (cat row22848 row22880 rfl) rfl) (cat (cat row22912 row22944 rfl) (cat row22976 row23008 rfl) rfl) rfl) rfl) (cat (cat (cat (cat row23040 row23072 rfl) (cat row23104 row23136 rfl) rfl) (cat (cat row23168 row23200 rfl) (cat row23232 row23264 rfl) rfl) rfl) (cat (cat (cat row23296 row23328 rfl) (cat row23360 row23392 rfl) rfl) (cat (cat row23424 row23456 rfl) (cat row23488 row23520 rfl) rfl) rfl) rfl) rfl)
end SmallCF
