import CFJoin

namespace SmallCF
set_option maxHeartbeats 80000000
set_option maxRecDepth 30000
set_option Elab.async false
private theorem row15360 : Cert 48 15360 32 := ⟨by decide +kernel⟩
private theorem row15392 : Cert 48 15392 32 := ⟨by decide +kernel⟩
private theorem row15424 : Cert 48 15424 32 := ⟨by decide +kernel⟩
private theorem row15456 : Cert 48 15456 32 := ⟨by decide +kernel⟩
private theorem row15488 : Cert 48 15488 32 := ⟨by decide +kernel⟩
private theorem row15520 : Cert 48 15520 32 := ⟨by decide +kernel⟩
private theorem row15552 : Cert 48 15552 32 := ⟨by decide +kernel⟩
private theorem row15584 : Cert 48 15584 32 := ⟨by decide +kernel⟩
private theorem row15616 : Cert 48 15616 32 := ⟨by decide +kernel⟩
private theorem row15648 : Cert 48 15648 32 := ⟨by decide +kernel⟩
private theorem row15680 : Cert 48 15680 32 := ⟨by decide +kernel⟩
private theorem row15712 : Cert 48 15712 32 := ⟨by decide +kernel⟩
private theorem row15744 : Cert 48 15744 32 := ⟨by decide +kernel⟩
private theorem row15776 : Cert 48 15776 32 := ⟨by decide +kernel⟩
private theorem row15808 : Cert 48 15808 32 := ⟨by decide +kernel⟩
private theorem row15840 : Cert 48 15840 32 := ⟨by decide +kernel⟩
private theorem row15872 : Cert 48 15872 32 := ⟨by decide +kernel⟩
private theorem row15904 : Cert 48 15904 32 := ⟨by decide +kernel⟩
private theorem row15936 : Cert 48 15936 32 := ⟨by decide +kernel⟩
private theorem row15968 : Cert 48 15968 32 := ⟨by decide +kernel⟩
private theorem row16000 : Cert 48 16000 32 := ⟨by decide +kernel⟩
private theorem row16032 : Cert 48 16032 32 := ⟨by decide +kernel⟩
private theorem row16064 : Cert 48 16064 32 := ⟨by decide +kernel⟩
private theorem row16096 : Cert 48 16096 32 := ⟨by decide +kernel⟩
private theorem row16128 : Cert 48 16128 32 := ⟨by decide +kernel⟩
private theorem row16160 : Cert 48 16160 32 := ⟨by decide +kernel⟩
private theorem row16192 : Cert 48 16192 32 := ⟨by decide +kernel⟩
private theorem row16224 : Cert 48 16224 32 := ⟨by decide +kernel⟩
private theorem row16256 : Cert 48 16256 32 := ⟨by decide +kernel⟩
private theorem row16288 : Cert 48 16288 32 := ⟨by decide +kernel⟩
private theorem row16320 : Cert 48 16320 32 := ⟨by decide +kernel⟩
private theorem row16352 : Cert 48 16352 32 := ⟨by decide +kernel⟩
theorem blockCFM48B15 : Cert 48 15360 1024 :=
  (cat (cat (cat (cat (cat row15360 row15392 rfl) (cat row15424 row15456 rfl) rfl) (cat (cat row15488 row15520 rfl) (cat row15552 row15584 rfl) rfl) rfl) (cat (cat (cat row15616 row15648 rfl) (cat row15680 row15712 rfl) rfl) (cat (cat row15744 row15776 rfl) (cat row15808 row15840 rfl) rfl) rfl) rfl) (cat (cat (cat (cat row15872 row15904 rfl) (cat row15936 row15968 rfl) rfl) (cat (cat row16000 row16032 rfl) (cat row16064 row16096 rfl) rfl) rfl) (cat (cat (cat row16128 row16160 rfl) (cat row16192 row16224 rfl) rfl) (cat (cat row16256 row16288 rfl) (cat row16320 row16352 rfl) rfl) rfl) rfl) rfl)
end SmallCF
