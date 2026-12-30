import CFJoin

namespace SmallCF
set_option maxHeartbeats 80000000
set_option maxRecDepth 30000
set_option Elab.async false
private theorem row71680 : Cert 80 71680 32 := ⟨by decide +kernel⟩
private theorem row71712 : Cert 80 71712 32 := ⟨by decide +kernel⟩
private theorem row71744 : Cert 80 71744 32 := ⟨by decide +kernel⟩
private theorem row71776 : Cert 80 71776 32 := ⟨by decide +kernel⟩
private theorem row71808 : Cert 80 71808 32 := ⟨by decide +kernel⟩
private theorem row71840 : Cert 80 71840 32 := ⟨by decide +kernel⟩
private theorem row71872 : Cert 80 71872 32 := ⟨by decide +kernel⟩
private theorem row71904 : Cert 80 71904 32 := ⟨by decide +kernel⟩
private theorem row71936 : Cert 80 71936 32 := ⟨by decide +kernel⟩
private theorem row71968 : Cert 80 71968 32 := ⟨by decide +kernel⟩
private theorem row72000 : Cert 80 72000 32 := ⟨by decide +kernel⟩
private theorem row72032 : Cert 80 72032 32 := ⟨by decide +kernel⟩
private theorem row72064 : Cert 80 72064 32 := ⟨by decide +kernel⟩
private theorem row72096 : Cert 80 72096 32 := ⟨by decide +kernel⟩
private theorem row72128 : Cert 80 72128 32 := ⟨by decide +kernel⟩
private theorem row72160 : Cert 80 72160 32 := ⟨by decide +kernel⟩
private theorem row72192 : Cert 80 72192 32 := ⟨by decide +kernel⟩
private theorem row72224 : Cert 80 72224 32 := ⟨by decide +kernel⟩
private theorem row72256 : Cert 80 72256 32 := ⟨by decide +kernel⟩
private theorem row72288 : Cert 80 72288 32 := ⟨by decide +kernel⟩
private theorem row72320 : Cert 80 72320 32 := ⟨by decide +kernel⟩
private theorem row72352 : Cert 80 72352 32 := ⟨by decide +kernel⟩
private theorem row72384 : Cert 80 72384 32 := ⟨by decide +kernel⟩
private theorem row72416 : Cert 80 72416 32 := ⟨by decide +kernel⟩
private theorem row72448 : Cert 80 72448 32 := ⟨by decide +kernel⟩
private theorem row72480 : Cert 80 72480 32 := ⟨by decide +kernel⟩
private theorem row72512 : Cert 80 72512 32 := ⟨by decide +kernel⟩
private theorem row72544 : Cert 80 72544 32 := ⟨by decide +kernel⟩
private theorem row72576 : Cert 80 72576 32 := ⟨by decide +kernel⟩
private theorem row72608 : Cert 80 72608 32 := ⟨by decide +kernel⟩
private theorem row72640 : Cert 80 72640 32 := ⟨by decide +kernel⟩
private theorem row72672 : Cert 80 72672 32 := ⟨by decide +kernel⟩
theorem blockCFM80B70 : Cert 80 71680 1024 :=
  (cat (cat (cat (cat (cat row71680 row71712 rfl) (cat row71744 row71776 rfl) rfl) (cat (cat row71808 row71840 rfl) (cat row71872 row71904 rfl) rfl) rfl) (cat (cat (cat row71936 row71968 rfl) (cat row72000 row72032 rfl) rfl) (cat (cat row72064 row72096 rfl) (cat row72128 row72160 rfl) rfl) rfl) rfl) (cat (cat (cat (cat row72192 row72224 rfl) (cat row72256 row72288 rfl) rfl) (cat (cat row72320 row72352 rfl) (cat row72384 row72416 rfl) rfl) rfl) (cat (cat (cat row72448 row72480 rfl) (cat row72512 row72544 rfl) rfl) (cat (cat row72576 row72608 rfl) (cat row72640 row72672 rfl) rfl) rfl) rfl) rfl)
end SmallCF
