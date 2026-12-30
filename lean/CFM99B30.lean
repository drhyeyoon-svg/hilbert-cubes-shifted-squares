import CFJoin

namespace SmallCF
set_option maxHeartbeats 80000000
set_option maxRecDepth 30000
set_option Elab.async false
private theorem row30720 : Cert 99 30720 32 := ⟨by decide +kernel⟩
private theorem row30752 : Cert 99 30752 32 := ⟨by decide +kernel⟩
private theorem row30784 : Cert 99 30784 32 := ⟨by decide +kernel⟩
private theorem row30816 : Cert 99 30816 32 := ⟨by decide +kernel⟩
private theorem row30848 : Cert 99 30848 32 := ⟨by decide +kernel⟩
private theorem row30880 : Cert 99 30880 32 := ⟨by decide +kernel⟩
private theorem row30912 : Cert 99 30912 32 := ⟨by decide +kernel⟩
private theorem row30944 : Cert 99 30944 32 := ⟨by decide +kernel⟩
private theorem row30976 : Cert 99 30976 32 := ⟨by decide +kernel⟩
private theorem row31008 : Cert 99 31008 32 := ⟨by decide +kernel⟩
private theorem row31040 : Cert 99 31040 32 := ⟨by decide +kernel⟩
private theorem row31072 : Cert 99 31072 32 := ⟨by decide +kernel⟩
private theorem row31104 : Cert 99 31104 32 := ⟨by decide +kernel⟩
private theorem row31136 : Cert 99 31136 32 := ⟨by decide +kernel⟩
private theorem row31168 : Cert 99 31168 32 := ⟨by decide +kernel⟩
private theorem row31200 : Cert 99 31200 32 := ⟨by decide +kernel⟩
private theorem row31232 : Cert 99 31232 32 := ⟨by decide +kernel⟩
private theorem row31264 : Cert 99 31264 32 := ⟨by decide +kernel⟩
private theorem row31296 : Cert 99 31296 32 := ⟨by decide +kernel⟩
private theorem row31328 : Cert 99 31328 32 := ⟨by decide +kernel⟩
private theorem row31360 : Cert 99 31360 32 := ⟨by decide +kernel⟩
private theorem row31392 : Cert 99 31392 32 := ⟨by decide +kernel⟩
private theorem row31424 : Cert 99 31424 32 := ⟨by decide +kernel⟩
private theorem row31456 : Cert 99 31456 32 := ⟨by decide +kernel⟩
private theorem row31488 : Cert 99 31488 32 := ⟨by decide +kernel⟩
private theorem row31520 : Cert 99 31520 32 := ⟨by decide +kernel⟩
private theorem row31552 : Cert 99 31552 32 := ⟨by decide +kernel⟩
private theorem row31584 : Cert 99 31584 32 := ⟨by decide +kernel⟩
private theorem row31616 : Cert 99 31616 32 := ⟨by decide +kernel⟩
private theorem row31648 : Cert 99 31648 32 := ⟨by decide +kernel⟩
private theorem row31680 : Cert 99 31680 32 := ⟨by decide +kernel⟩
private theorem row31712 : Cert 99 31712 32 := ⟨by decide +kernel⟩
theorem blockCFM99B30 : Cert 99 30720 1024 :=
  (cat (cat (cat (cat (cat row30720 row30752 rfl) (cat row30784 row30816 rfl) rfl) (cat (cat row30848 row30880 rfl) (cat row30912 row30944 rfl) rfl) rfl) (cat (cat (cat row30976 row31008 rfl) (cat row31040 row31072 rfl) rfl) (cat (cat row31104 row31136 rfl) (cat row31168 row31200 rfl) rfl) rfl) rfl) (cat (cat (cat (cat row31232 row31264 rfl) (cat row31296 row31328 rfl) rfl) (cat (cat row31360 row31392 rfl) (cat row31424 row31456 rfl) rfl) rfl) (cat (cat (cat row31488 row31520 rfl) (cat row31552 row31584 rfl) rfl) (cat (cat row31616 row31648 rfl) (cat row31680 row31712 rfl) rfl) rfl) rfl) rfl)
end SmallCF
