import CFJoin

namespace SmallCF
set_option maxHeartbeats 80000000
set_option maxRecDepth 30000
set_option Elab.async false
private theorem row11264 : Cert 80 11264 32 := ⟨by decide +kernel⟩
private theorem row11296 : Cert 80 11296 32 := ⟨by decide +kernel⟩
private theorem row11328 : Cert 80 11328 32 := ⟨by decide +kernel⟩
private theorem row11360 : Cert 80 11360 32 := ⟨by decide +kernel⟩
private theorem row11392 : Cert 80 11392 32 := ⟨by decide +kernel⟩
private theorem row11424 : Cert 80 11424 32 := ⟨by decide +kernel⟩
private theorem row11456 : Cert 80 11456 32 := ⟨by decide +kernel⟩
private theorem row11488 : Cert 80 11488 32 := ⟨by decide +kernel⟩
private theorem row11520 : Cert 80 11520 32 := ⟨by decide +kernel⟩
private theorem row11552 : Cert 80 11552 32 := ⟨by decide +kernel⟩
private theorem row11584 : Cert 80 11584 32 := ⟨by decide +kernel⟩
private theorem row11616 : Cert 80 11616 32 := ⟨by decide +kernel⟩
private theorem row11648 : Cert 80 11648 32 := ⟨by decide +kernel⟩
private theorem row11680 : Cert 80 11680 32 := ⟨by decide +kernel⟩
private theorem row11712 : Cert 80 11712 32 := ⟨by decide +kernel⟩
private theorem row11744 : Cert 80 11744 32 := ⟨by decide +kernel⟩
private theorem row11776 : Cert 80 11776 32 := ⟨by decide +kernel⟩
private theorem row11808 : Cert 80 11808 32 := ⟨by decide +kernel⟩
private theorem row11840 : Cert 80 11840 32 := ⟨by decide +kernel⟩
private theorem row11872 : Cert 80 11872 32 := ⟨by decide +kernel⟩
private theorem row11904 : Cert 80 11904 32 := ⟨by decide +kernel⟩
private theorem row11936 : Cert 80 11936 32 := ⟨by decide +kernel⟩
private theorem row11968 : Cert 80 11968 32 := ⟨by decide +kernel⟩
private theorem row12000 : Cert 80 12000 32 := ⟨by decide +kernel⟩
private theorem row12032 : Cert 80 12032 32 := ⟨by decide +kernel⟩
private theorem row12064 : Cert 80 12064 32 := ⟨by decide +kernel⟩
private theorem row12096 : Cert 80 12096 32 := ⟨by decide +kernel⟩
private theorem row12128 : Cert 80 12128 32 := ⟨by decide +kernel⟩
private theorem row12160 : Cert 80 12160 32 := ⟨by decide +kernel⟩
private theorem row12192 : Cert 80 12192 32 := ⟨by decide +kernel⟩
private theorem row12224 : Cert 80 12224 32 := ⟨by decide +kernel⟩
private theorem row12256 : Cert 80 12256 32 := ⟨by decide +kernel⟩
theorem blockCFM80B11 : Cert 80 11264 1024 :=
  (cat (cat (cat (cat (cat row11264 row11296 rfl) (cat row11328 row11360 rfl) rfl) (cat (cat row11392 row11424 rfl) (cat row11456 row11488 rfl) rfl) rfl) (cat (cat (cat row11520 row11552 rfl) (cat row11584 row11616 rfl) rfl) (cat (cat row11648 row11680 rfl) (cat row11712 row11744 rfl) rfl) rfl) rfl) (cat (cat (cat (cat row11776 row11808 rfl) (cat row11840 row11872 rfl) rfl) (cat (cat row11904 row11936 rfl) (cat row11968 row12000 rfl) rfl) rfl) (cat (cat (cat row12032 row12064 rfl) (cat row12096 row12128 rfl) rfl) (cat (cat row12160 row12192 rfl) (cat row12224 row12256 rfl) rfl) rfl) rfl) rfl)
end SmallCF
