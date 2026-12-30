import CFJoin

namespace SmallCF
set_option maxHeartbeats 80000000
set_option maxRecDepth 30000
set_option Elab.async false
private theorem row11264 : Cert 48 11264 32 := ⟨by decide +kernel⟩
private theorem row11296 : Cert 48 11296 32 := ⟨by decide +kernel⟩
private theorem row11328 : Cert 48 11328 32 := ⟨by decide +kernel⟩
private theorem row11360 : Cert 48 11360 32 := ⟨by decide +kernel⟩
private theorem row11392 : Cert 48 11392 32 := ⟨by decide +kernel⟩
private theorem row11424 : Cert 48 11424 32 := ⟨by decide +kernel⟩
private theorem row11456 : Cert 48 11456 32 := ⟨by decide +kernel⟩
private theorem row11488 : Cert 48 11488 32 := ⟨by decide +kernel⟩
private theorem row11520 : Cert 48 11520 32 := ⟨by decide +kernel⟩
private theorem row11552 : Cert 48 11552 32 := ⟨by decide +kernel⟩
private theorem row11584 : Cert 48 11584 32 := ⟨by decide +kernel⟩
private theorem row11616 : Cert 48 11616 32 := ⟨by decide +kernel⟩
private theorem row11648 : Cert 48 11648 32 := ⟨by decide +kernel⟩
private theorem row11680 : Cert 48 11680 32 := ⟨by decide +kernel⟩
private theorem row11712 : Cert 48 11712 32 := ⟨by decide +kernel⟩
private theorem row11744 : Cert 48 11744 32 := ⟨by decide +kernel⟩
private theorem row11776 : Cert 48 11776 32 := ⟨by decide +kernel⟩
private theorem row11808 : Cert 48 11808 32 := ⟨by decide +kernel⟩
private theorem row11840 : Cert 48 11840 32 := ⟨by decide +kernel⟩
private theorem row11872 : Cert 48 11872 32 := ⟨by decide +kernel⟩
private theorem row11904 : Cert 48 11904 32 := ⟨by decide +kernel⟩
private theorem row11936 : Cert 48 11936 32 := ⟨by decide +kernel⟩
private theorem row11968 : Cert 48 11968 32 := ⟨by decide +kernel⟩
private theorem row12000 : Cert 48 12000 32 := ⟨by decide +kernel⟩
private theorem row12032 : Cert 48 12032 32 := ⟨by decide +kernel⟩
private theorem row12064 : Cert 48 12064 32 := ⟨by decide +kernel⟩
private theorem row12096 : Cert 48 12096 32 := ⟨by decide +kernel⟩
private theorem row12128 : Cert 48 12128 32 := ⟨by decide +kernel⟩
private theorem row12160 : Cert 48 12160 32 := ⟨by decide +kernel⟩
private theorem row12192 : Cert 48 12192 32 := ⟨by decide +kernel⟩
private theorem row12224 : Cert 48 12224 32 := ⟨by decide +kernel⟩
private theorem row12256 : Cert 48 12256 32 := ⟨by decide +kernel⟩
theorem blockCFM48B11 : Cert 48 11264 1024 :=
  (cat (cat (cat (cat (cat row11264 row11296 rfl) (cat row11328 row11360 rfl) rfl) (cat (cat row11392 row11424 rfl) (cat row11456 row11488 rfl) rfl) rfl) (cat (cat (cat row11520 row11552 rfl) (cat row11584 row11616 rfl) rfl) (cat (cat row11648 row11680 rfl) (cat row11712 row11744 rfl) rfl) rfl) rfl) (cat (cat (cat (cat row11776 row11808 rfl) (cat row11840 row11872 rfl) rfl) (cat (cat row11904 row11936 rfl) (cat row11968 row12000 rfl) rfl) rfl) (cat (cat (cat row12032 row12064 rfl) (cat row12096 row12128 rfl) rfl) (cat (cat row12160 row12192 rfl) (cat row12224 row12256 rfl) rfl) rfl) rfl) rfl)
end SmallCF
