import CFJoin

namespace SmallCF
set_option maxHeartbeats 80000000
set_option maxRecDepth 30000
set_option Elab.async false
private theorem row27648 : Cert 48 27648 32 := ⟨by decide +kernel⟩
private theorem row27680 : Cert 48 27680 32 := ⟨by decide +kernel⟩
private theorem row27712 : Cert 48 27712 32 := ⟨by decide +kernel⟩
private theorem row27744 : Cert 48 27744 32 := ⟨by decide +kernel⟩
private theorem row27776 : Cert 48 27776 32 := ⟨by decide +kernel⟩
private theorem row27808 : Cert 48 27808 32 := ⟨by decide +kernel⟩
private theorem row27840 : Cert 48 27840 32 := ⟨by decide +kernel⟩
private theorem row27872 : Cert 48 27872 32 := ⟨by decide +kernel⟩
private theorem row27904 : Cert 48 27904 32 := ⟨by decide +kernel⟩
private theorem row27936 : Cert 48 27936 32 := ⟨by decide +kernel⟩
private theorem row27968 : Cert 48 27968 32 := ⟨by decide +kernel⟩
private theorem row28000 : Cert 48 28000 32 := ⟨by decide +kernel⟩
private theorem row28032 : Cert 48 28032 32 := ⟨by decide +kernel⟩
private theorem row28064 : Cert 48 28064 32 := ⟨by decide +kernel⟩
private theorem row28096 : Cert 48 28096 32 := ⟨by decide +kernel⟩
private theorem row28128 : Cert 48 28128 32 := ⟨by decide +kernel⟩
private theorem row28160 : Cert 48 28160 32 := ⟨by decide +kernel⟩
private theorem row28192 : Cert 48 28192 32 := ⟨by decide +kernel⟩
private theorem row28224 : Cert 48 28224 32 := ⟨by decide +kernel⟩
private theorem row28256 : Cert 48 28256 32 := ⟨by decide +kernel⟩
private theorem row28288 : Cert 48 28288 32 := ⟨by decide +kernel⟩
private theorem row28320 : Cert 48 28320 32 := ⟨by decide +kernel⟩
private theorem row28352 : Cert 48 28352 32 := ⟨by decide +kernel⟩
private theorem row28384 : Cert 48 28384 32 := ⟨by decide +kernel⟩
private theorem row28416 : Cert 48 28416 32 := ⟨by decide +kernel⟩
private theorem row28448 : Cert 48 28448 32 := ⟨by decide +kernel⟩
private theorem row28480 : Cert 48 28480 32 := ⟨by decide +kernel⟩
private theorem row28512 : Cert 48 28512 32 := ⟨by decide +kernel⟩
private theorem row28544 : Cert 48 28544 32 := ⟨by decide +kernel⟩
private theorem row28576 : Cert 48 28576 32 := ⟨by decide +kernel⟩
private theorem row28608 : Cert 48 28608 32 := ⟨by decide +kernel⟩
private theorem row28640 : Cert 48 28640 32 := ⟨by decide +kernel⟩
theorem blockCFM48B27 : Cert 48 27648 1024 :=
  (cat (cat (cat (cat (cat row27648 row27680 rfl) (cat row27712 row27744 rfl) rfl) (cat (cat row27776 row27808 rfl) (cat row27840 row27872 rfl) rfl) rfl) (cat (cat (cat row27904 row27936 rfl) (cat row27968 row28000 rfl) rfl) (cat (cat row28032 row28064 rfl) (cat row28096 row28128 rfl) rfl) rfl) rfl) (cat (cat (cat (cat row28160 row28192 rfl) (cat row28224 row28256 rfl) rfl) (cat (cat row28288 row28320 rfl) (cat row28352 row28384 rfl) rfl) rfl) (cat (cat (cat row28416 row28448 rfl) (cat row28480 row28512 rfl) rfl) (cat (cat row28544 row28576 rfl) (cat row28608 row28640 rfl) rfl) rfl) rfl) rfl)
end SmallCF
