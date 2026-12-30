import CFJoin

namespace SmallCF
set_option maxHeartbeats 80000000
set_option maxRecDepth 30000
set_option Elab.async false
private theorem row28672 : Cert 80 28672 32 := ⟨by decide +kernel⟩
private theorem row28704 : Cert 80 28704 32 := ⟨by decide +kernel⟩
private theorem row28736 : Cert 80 28736 32 := ⟨by decide +kernel⟩
private theorem row28768 : Cert 80 28768 32 := ⟨by decide +kernel⟩
private theorem row28800 : Cert 80 28800 32 := ⟨by decide +kernel⟩
private theorem row28832 : Cert 80 28832 32 := ⟨by decide +kernel⟩
private theorem row28864 : Cert 80 28864 32 := ⟨by decide +kernel⟩
private theorem row28896 : Cert 80 28896 32 := ⟨by decide +kernel⟩
private theorem row28928 : Cert 80 28928 32 := ⟨by decide +kernel⟩
private theorem row28960 : Cert 80 28960 32 := ⟨by decide +kernel⟩
private theorem row28992 : Cert 80 28992 32 := ⟨by decide +kernel⟩
private theorem row29024 : Cert 80 29024 32 := ⟨by decide +kernel⟩
private theorem row29056 : Cert 80 29056 32 := ⟨by decide +kernel⟩
private theorem row29088 : Cert 80 29088 32 := ⟨by decide +kernel⟩
private theorem row29120 : Cert 80 29120 32 := ⟨by decide +kernel⟩
private theorem row29152 : Cert 80 29152 32 := ⟨by decide +kernel⟩
private theorem row29184 : Cert 80 29184 32 := ⟨by decide +kernel⟩
private theorem row29216 : Cert 80 29216 32 := ⟨by decide +kernel⟩
private theorem row29248 : Cert 80 29248 32 := ⟨by decide +kernel⟩
private theorem row29280 : Cert 80 29280 32 := ⟨by decide +kernel⟩
private theorem row29312 : Cert 80 29312 32 := ⟨by decide +kernel⟩
private theorem row29344 : Cert 80 29344 32 := ⟨by decide +kernel⟩
private theorem row29376 : Cert 80 29376 32 := ⟨by decide +kernel⟩
private theorem row29408 : Cert 80 29408 32 := ⟨by decide +kernel⟩
private theorem row29440 : Cert 80 29440 32 := ⟨by decide +kernel⟩
private theorem row29472 : Cert 80 29472 32 := ⟨by decide +kernel⟩
private theorem row29504 : Cert 80 29504 32 := ⟨by decide +kernel⟩
private theorem row29536 : Cert 80 29536 32 := ⟨by decide +kernel⟩
private theorem row29568 : Cert 80 29568 32 := ⟨by decide +kernel⟩
private theorem row29600 : Cert 80 29600 32 := ⟨by decide +kernel⟩
private theorem row29632 : Cert 80 29632 32 := ⟨by decide +kernel⟩
private theorem row29664 : Cert 80 29664 32 := ⟨by decide +kernel⟩
theorem blockCFM80B28 : Cert 80 28672 1024 :=
  (cat (cat (cat (cat (cat row28672 row28704 rfl) (cat row28736 row28768 rfl) rfl) (cat (cat row28800 row28832 rfl) (cat row28864 row28896 rfl) rfl) rfl) (cat (cat (cat row28928 row28960 rfl) (cat row28992 row29024 rfl) rfl) (cat (cat row29056 row29088 rfl) (cat row29120 row29152 rfl) rfl) rfl) rfl) (cat (cat (cat (cat row29184 row29216 rfl) (cat row29248 row29280 rfl) rfl) (cat (cat row29312 row29344 rfl) (cat row29376 row29408 rfl) rfl) rfl) (cat (cat (cat row29440 row29472 rfl) (cat row29504 row29536 rfl) rfl) (cat (cat row29568 row29600 rfl) (cat row29632 row29664 rfl) rfl) rfl) rfl) rfl)
end SmallCF
