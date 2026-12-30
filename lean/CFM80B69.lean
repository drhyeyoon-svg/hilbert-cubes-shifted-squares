import CFJoin

namespace SmallCF
set_option maxHeartbeats 80000000
set_option maxRecDepth 30000
set_option Elab.async false
private theorem row70656 : Cert 80 70656 32 := ⟨by decide +kernel⟩
private theorem row70688 : Cert 80 70688 32 := ⟨by decide +kernel⟩
private theorem row70720 : Cert 80 70720 32 := ⟨by decide +kernel⟩
private theorem row70752 : Cert 80 70752 32 := ⟨by decide +kernel⟩
private theorem row70784 : Cert 80 70784 32 := ⟨by decide +kernel⟩
private theorem row70816 : Cert 80 70816 32 := ⟨by decide +kernel⟩
private theorem row70848 : Cert 80 70848 32 := ⟨by decide +kernel⟩
private theorem row70880 : Cert 80 70880 32 := ⟨by decide +kernel⟩
private theorem row70912 : Cert 80 70912 32 := ⟨by decide +kernel⟩
private theorem row70944 : Cert 80 70944 32 := ⟨by decide +kernel⟩
private theorem row70976 : Cert 80 70976 32 := ⟨by decide +kernel⟩
private theorem row71008 : Cert 80 71008 32 := ⟨by decide +kernel⟩
private theorem row71040 : Cert 80 71040 32 := ⟨by decide +kernel⟩
private theorem row71072 : Cert 80 71072 32 := ⟨by decide +kernel⟩
private theorem row71104 : Cert 80 71104 32 := ⟨by decide +kernel⟩
private theorem row71136 : Cert 80 71136 32 := ⟨by decide +kernel⟩
private theorem row71168 : Cert 80 71168 32 := ⟨by decide +kernel⟩
private theorem row71200 : Cert 80 71200 32 := ⟨by decide +kernel⟩
private theorem row71232 : Cert 80 71232 32 := ⟨by decide +kernel⟩
private theorem row71264 : Cert 80 71264 32 := ⟨by decide +kernel⟩
private theorem row71296 : Cert 80 71296 32 := ⟨by decide +kernel⟩
private theorem row71328 : Cert 80 71328 32 := ⟨by decide +kernel⟩
private theorem row71360 : Cert 80 71360 32 := ⟨by decide +kernel⟩
private theorem row71392 : Cert 80 71392 32 := ⟨by decide +kernel⟩
private theorem row71424 : Cert 80 71424 32 := ⟨by decide +kernel⟩
private theorem row71456 : Cert 80 71456 32 := ⟨by decide +kernel⟩
private theorem row71488 : Cert 80 71488 32 := ⟨by decide +kernel⟩
private theorem row71520 : Cert 80 71520 32 := ⟨by decide +kernel⟩
private theorem row71552 : Cert 80 71552 32 := ⟨by decide +kernel⟩
private theorem row71584 : Cert 80 71584 32 := ⟨by decide +kernel⟩
private theorem row71616 : Cert 80 71616 32 := ⟨by decide +kernel⟩
private theorem row71648 : Cert 80 71648 32 := ⟨by decide +kernel⟩
theorem blockCFM80B69 : Cert 80 70656 1024 :=
  (cat (cat (cat (cat (cat row70656 row70688 rfl) (cat row70720 row70752 rfl) rfl) (cat (cat row70784 row70816 rfl) (cat row70848 row70880 rfl) rfl) rfl) (cat (cat (cat row70912 row70944 rfl) (cat row70976 row71008 rfl) rfl) (cat (cat row71040 row71072 rfl) (cat row71104 row71136 rfl) rfl) rfl) rfl) (cat (cat (cat (cat row71168 row71200 rfl) (cat row71232 row71264 rfl) rfl) (cat (cat row71296 row71328 rfl) (cat row71360 row71392 rfl) rfl) rfl) (cat (cat (cat row71424 row71456 rfl) (cat row71488 row71520 rfl) rfl) (cat (cat row71552 row71584 rfl) (cat row71616 row71648 rfl) rfl) rfl) rfl) rfl)
end SmallCF
