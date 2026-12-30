import CFJoin

namespace SmallCF
set_option maxHeartbeats 80000000
set_option maxRecDepth 30000
set_option Elab.async false
private theorem row15360 : Cert 63 15360 32 := ⟨by decide +kernel⟩
private theorem row15392 : Cert 63 15392 32 := ⟨by decide +kernel⟩
private theorem row15424 : Cert 63 15424 32 := ⟨by decide +kernel⟩
private theorem row15456 : Cert 63 15456 32 := ⟨by decide +kernel⟩
private theorem row15488 : Cert 63 15488 32 := ⟨by decide +kernel⟩
private theorem row15520 : Cert 63 15520 32 := ⟨by decide +kernel⟩
private theorem row15552 : Cert 63 15552 32 := ⟨by decide +kernel⟩
private theorem row15584 : Cert 63 15584 32 := ⟨by decide +kernel⟩
private theorem row15616 : Cert 63 15616 32 := ⟨by decide +kernel⟩
private theorem row15648 : Cert 63 15648 32 := ⟨by decide +kernel⟩
private theorem row15680 : Cert 63 15680 32 := ⟨by decide +kernel⟩
private theorem row15712 : Cert 63 15712 32 := ⟨by decide +kernel⟩
private theorem row15744 : Cert 63 15744 32 := ⟨by decide +kernel⟩
private theorem row15776 : Cert 63 15776 32 := ⟨by decide +kernel⟩
private theorem row15808 : Cert 63 15808 32 := ⟨by decide +kernel⟩
private theorem row15840 : Cert 63 15840 32 := ⟨by decide +kernel⟩
private theorem row15872 : Cert 63 15872 32 := ⟨by decide +kernel⟩
private theorem row15904 : Cert 63 15904 32 := ⟨by decide +kernel⟩
private theorem row15936 : Cert 63 15936 32 := ⟨by decide +kernel⟩
private theorem row15968 : Cert 63 15968 32 := ⟨by decide +kernel⟩
private theorem row16000 : Cert 63 16000 32 := ⟨by decide +kernel⟩
private theorem row16032 : Cert 63 16032 32 := ⟨by decide +kernel⟩
theorem blockCFM63B15 : Cert 63 15360 704 :=
  (cat (cat (cat (cat row15360 row15392 rfl) (cat row15424 (cat row15456 row15488 rfl) rfl) rfl) (cat (cat row15520 (cat row15552 row15584 rfl) rfl) (cat row15616 (cat row15648 row15680 rfl) rfl) rfl) rfl) (cat (cat (cat row15712 row15744 rfl) (cat row15776 (cat row15808 row15840 rfl) rfl) rfl) (cat (cat row15872 (cat row15904 row15936 rfl) rfl) (cat row15968 (cat row16000 row16032 rfl) rfl) rfl) rfl) rfl)
end SmallCF
