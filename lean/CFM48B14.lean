import CFJoin

namespace SmallCF
set_option maxHeartbeats 80000000
set_option maxRecDepth 30000
set_option Elab.async false
private theorem row14336 : Cert 48 14336 32 := ⟨by decide +kernel⟩
private theorem row14368 : Cert 48 14368 32 := ⟨by decide +kernel⟩
private theorem row14400 : Cert 48 14400 32 := ⟨by decide +kernel⟩
private theorem row14432 : Cert 48 14432 32 := ⟨by decide +kernel⟩
private theorem row14464 : Cert 48 14464 32 := ⟨by decide +kernel⟩
private theorem row14496 : Cert 48 14496 32 := ⟨by decide +kernel⟩
private theorem row14528 : Cert 48 14528 32 := ⟨by decide +kernel⟩
private theorem row14560 : Cert 48 14560 32 := ⟨by decide +kernel⟩
private theorem row14592 : Cert 48 14592 32 := ⟨by decide +kernel⟩
private theorem row14624 : Cert 48 14624 32 := ⟨by decide +kernel⟩
private theorem row14656 : Cert 48 14656 32 := ⟨by decide +kernel⟩
private theorem row14688 : Cert 48 14688 32 := ⟨by decide +kernel⟩
private theorem row14720 : Cert 48 14720 32 := ⟨by decide +kernel⟩
private theorem row14752 : Cert 48 14752 32 := ⟨by decide +kernel⟩
private theorem row14784 : Cert 48 14784 32 := ⟨by decide +kernel⟩
private theorem row14816 : Cert 48 14816 32 := ⟨by decide +kernel⟩
private theorem row14848 : Cert 48 14848 32 := ⟨by decide +kernel⟩
private theorem row14880 : Cert 48 14880 32 := ⟨by decide +kernel⟩
private theorem row14912 : Cert 48 14912 32 := ⟨by decide +kernel⟩
private theorem row14944 : Cert 48 14944 32 := ⟨by decide +kernel⟩
private theorem row14976 : Cert 48 14976 32 := ⟨by decide +kernel⟩
private theorem row15008 : Cert 48 15008 32 := ⟨by decide +kernel⟩
private theorem row15040 : Cert 48 15040 32 := ⟨by decide +kernel⟩
private theorem row15072 : Cert 48 15072 32 := ⟨by decide +kernel⟩
private theorem row15104 : Cert 48 15104 32 := ⟨by decide +kernel⟩
private theorem row15136 : Cert 48 15136 32 := ⟨by decide +kernel⟩
private theorem row15168 : Cert 48 15168 32 := ⟨by decide +kernel⟩
private theorem row15200 : Cert 48 15200 32 := ⟨by decide +kernel⟩
private theorem row15232 : Cert 48 15232 32 := ⟨by decide +kernel⟩
private theorem row15264 : Cert 48 15264 32 := ⟨by decide +kernel⟩
private theorem row15296 : Cert 48 15296 32 := ⟨by decide +kernel⟩
private theorem row15328 : Cert 48 15328 32 := ⟨by decide +kernel⟩
theorem blockCFM48B14 : Cert 48 14336 1024 :=
  (cat (cat (cat (cat (cat row14336 row14368 rfl) (cat row14400 row14432 rfl) rfl) (cat (cat row14464 row14496 rfl) (cat row14528 row14560 rfl) rfl) rfl) (cat (cat (cat row14592 row14624 rfl) (cat row14656 row14688 rfl) rfl) (cat (cat row14720 row14752 rfl) (cat row14784 row14816 rfl) rfl) rfl) rfl) (cat (cat (cat (cat row14848 row14880 rfl) (cat row14912 row14944 rfl) rfl) (cat (cat row14976 row15008 rfl) (cat row15040 row15072 rfl) rfl) rfl) (cat (cat (cat row15104 row15136 rfl) (cat row15168 row15200 rfl) rfl) (cat (cat row15232 row15264 rfl) (cat row15296 row15328 rfl) rfl) rfl) rfl) rfl)
end SmallCF
