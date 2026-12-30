import CFJoin

namespace SmallCF
set_option maxHeartbeats 80000000
set_option maxRecDepth 30000
set_option Elab.async false
private theorem row27648 : Cert 80 27648 32 := ⟨by decide +kernel⟩
private theorem row27680 : Cert 80 27680 32 := ⟨by decide +kernel⟩
private theorem row27712 : Cert 80 27712 32 := ⟨by decide +kernel⟩
private theorem row27744 : Cert 80 27744 32 := ⟨by decide +kernel⟩
private theorem row27776 : Cert 80 27776 32 := ⟨by decide +kernel⟩
private theorem row27808 : Cert 80 27808 32 := ⟨by decide +kernel⟩
private theorem row27840 : Cert 80 27840 32 := ⟨by decide +kernel⟩
private theorem row27872 : Cert 80 27872 32 := ⟨by decide +kernel⟩
private theorem row27904 : Cert 80 27904 32 := ⟨by decide +kernel⟩
private theorem row27936 : Cert 80 27936 32 := ⟨by decide +kernel⟩
private theorem row27968 : Cert 80 27968 32 := ⟨by decide +kernel⟩
private theorem row28000 : Cert 80 28000 32 := ⟨by decide +kernel⟩
private theorem row28032 : Cert 80 28032 32 := ⟨by decide +kernel⟩
private theorem row28064 : Cert 80 28064 32 := ⟨by decide +kernel⟩
private theorem row28096 : Cert 80 28096 32 := ⟨by decide +kernel⟩
private theorem row28128 : Cert 80 28128 32 := ⟨by decide +kernel⟩
private theorem row28160 : Cert 80 28160 32 := ⟨by decide +kernel⟩
private theorem row28192 : Cert 80 28192 32 := ⟨by decide +kernel⟩
private theorem row28224 : Cert 80 28224 32 := ⟨by decide +kernel⟩
private theorem row28256 : Cert 80 28256 32 := ⟨by decide +kernel⟩
private theorem row28288 : Cert 80 28288 32 := ⟨by decide +kernel⟩
private theorem row28320 : Cert 80 28320 32 := ⟨by decide +kernel⟩
private theorem row28352 : Cert 80 28352 32 := ⟨by decide +kernel⟩
private theorem row28384 : Cert 80 28384 32 := ⟨by decide +kernel⟩
private theorem row28416 : Cert 80 28416 32 := ⟨by decide +kernel⟩
private theorem row28448 : Cert 80 28448 32 := ⟨by decide +kernel⟩
private theorem row28480 : Cert 80 28480 32 := ⟨by decide +kernel⟩
private theorem row28512 : Cert 80 28512 32 := ⟨by decide +kernel⟩
private theorem row28544 : Cert 80 28544 32 := ⟨by decide +kernel⟩
private theorem row28576 : Cert 80 28576 32 := ⟨by decide +kernel⟩
private theorem row28608 : Cert 80 28608 32 := ⟨by decide +kernel⟩
private theorem row28640 : Cert 80 28640 32 := ⟨by decide +kernel⟩
theorem blockCFM80B27 : Cert 80 27648 1024 :=
  (cat (cat (cat (cat (cat row27648 row27680 rfl) (cat row27712 row27744 rfl) rfl) (cat (cat row27776 row27808 rfl) (cat row27840 row27872 rfl) rfl) rfl) (cat (cat (cat row27904 row27936 rfl) (cat row27968 row28000 rfl) rfl) (cat (cat row28032 row28064 rfl) (cat row28096 row28128 rfl) rfl) rfl) rfl) (cat (cat (cat (cat row28160 row28192 rfl) (cat row28224 row28256 rfl) rfl) (cat (cat row28288 row28320 rfl) (cat row28352 row28384 rfl) rfl) rfl) (cat (cat (cat row28416 row28448 rfl) (cat row28480 row28512 rfl) rfl) (cat (cat row28544 row28576 rfl) (cat row28608 row28640 rfl) rfl) rfl) rfl) rfl)
end SmallCF
