import CFJoin

namespace SmallCF
set_option maxHeartbeats 80000000
set_option maxRecDepth 30000
set_option Elab.async false
private theorem row62464 : Cert 80 62464 32 := ⟨by decide +kernel⟩
private theorem row62496 : Cert 80 62496 32 := ⟨by decide +kernel⟩
private theorem row62528 : Cert 80 62528 32 := ⟨by decide +kernel⟩
private theorem row62560 : Cert 80 62560 32 := ⟨by decide +kernel⟩
private theorem row62592 : Cert 80 62592 32 := ⟨by decide +kernel⟩
private theorem row62624 : Cert 80 62624 32 := ⟨by decide +kernel⟩
private theorem row62656 : Cert 80 62656 32 := ⟨by decide +kernel⟩
private theorem row62688 : Cert 80 62688 32 := ⟨by decide +kernel⟩
private theorem row62720 : Cert 80 62720 32 := ⟨by decide +kernel⟩
private theorem row62752 : Cert 80 62752 32 := ⟨by decide +kernel⟩
private theorem row62784 : Cert 80 62784 32 := ⟨by decide +kernel⟩
private theorem row62816 : Cert 80 62816 32 := ⟨by decide +kernel⟩
private theorem row62848 : Cert 80 62848 32 := ⟨by decide +kernel⟩
private theorem row62880 : Cert 80 62880 32 := ⟨by decide +kernel⟩
private theorem row62912 : Cert 80 62912 32 := ⟨by decide +kernel⟩
private theorem row62944 : Cert 80 62944 32 := ⟨by decide +kernel⟩
private theorem row62976 : Cert 80 62976 32 := ⟨by decide +kernel⟩
private theorem row63008 : Cert 80 63008 32 := ⟨by decide +kernel⟩
private theorem row63040 : Cert 80 63040 32 := ⟨by decide +kernel⟩
private theorem row63072 : Cert 80 63072 32 := ⟨by decide +kernel⟩
private theorem row63104 : Cert 80 63104 32 := ⟨by decide +kernel⟩
private theorem row63136 : Cert 80 63136 32 := ⟨by decide +kernel⟩
private theorem row63168 : Cert 80 63168 32 := ⟨by decide +kernel⟩
private theorem row63200 : Cert 80 63200 32 := ⟨by decide +kernel⟩
private theorem row63232 : Cert 80 63232 32 := ⟨by decide +kernel⟩
private theorem row63264 : Cert 80 63264 32 := ⟨by decide +kernel⟩
private theorem row63296 : Cert 80 63296 32 := ⟨by decide +kernel⟩
private theorem row63328 : Cert 80 63328 32 := ⟨by decide +kernel⟩
private theorem row63360 : Cert 80 63360 32 := ⟨by decide +kernel⟩
private theorem row63392 : Cert 80 63392 32 := ⟨by decide +kernel⟩
private theorem row63424 : Cert 80 63424 32 := ⟨by decide +kernel⟩
private theorem row63456 : Cert 80 63456 32 := ⟨by decide +kernel⟩
theorem blockCFM80B61 : Cert 80 62464 1024 :=
  (cat (cat (cat (cat (cat row62464 row62496 rfl) (cat row62528 row62560 rfl) rfl) (cat (cat row62592 row62624 rfl) (cat row62656 row62688 rfl) rfl) rfl) (cat (cat (cat row62720 row62752 rfl) (cat row62784 row62816 rfl) rfl) (cat (cat row62848 row62880 rfl) (cat row62912 row62944 rfl) rfl) rfl) rfl) (cat (cat (cat (cat row62976 row63008 rfl) (cat row63040 row63072 rfl) rfl) (cat (cat row63104 row63136 rfl) (cat row63168 row63200 rfl) rfl) rfl) (cat (cat (cat row63232 row63264 rfl) (cat row63296 row63328 rfl) rfl) (cat (cat row63360 row63392 rfl) (cat row63424 row63456 rfl) rfl) rfl) rfl) rfl)
end SmallCF
