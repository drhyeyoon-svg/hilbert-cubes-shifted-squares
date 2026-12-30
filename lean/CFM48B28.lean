import CFJoin

namespace SmallCF
set_option maxHeartbeats 80000000
set_option maxRecDepth 30000
set_option Elab.async false
private theorem row28672 : Cert 48 28672 32 := ⟨by decide +kernel⟩
private theorem row28704 : Cert 48 28704 32 := ⟨by decide +kernel⟩
private theorem row28736 : Cert 48 28736 32 := ⟨by decide +kernel⟩
private theorem row28768 : Cert 48 28768 32 := ⟨by decide +kernel⟩
private theorem row28800 : Cert 48 28800 32 := ⟨by decide +kernel⟩
private theorem row28832 : Cert 48 28832 32 := ⟨by decide +kernel⟩
private theorem row28864 : Cert 48 28864 32 := ⟨by decide +kernel⟩
private theorem row28896 : Cert 48 28896 32 := ⟨by decide +kernel⟩
private theorem row28928 : Cert 48 28928 32 := ⟨by decide +kernel⟩
private theorem row28960 : Cert 48 28960 32 := ⟨by decide +kernel⟩
private theorem row28992 : Cert 48 28992 32 := ⟨by decide +kernel⟩
private theorem row29024 : Cert 48 29024 32 := ⟨by decide +kernel⟩
private theorem row29056 : Cert 48 29056 32 := ⟨by decide +kernel⟩
private theorem row29088 : Cert 48 29088 32 := ⟨by decide +kernel⟩
private theorem row29120 : Cert 48 29120 32 := ⟨by decide +kernel⟩
private theorem row29152 : Cert 48 29152 32 := ⟨by decide +kernel⟩
private theorem row29184 : Cert 48 29184 32 := ⟨by decide +kernel⟩
private theorem row29216 : Cert 48 29216 32 := ⟨by decide +kernel⟩
private theorem row29248 : Cert 48 29248 32 := ⟨by decide +kernel⟩
private theorem row29280 : Cert 48 29280 32 := ⟨by decide +kernel⟩
private theorem row29312 : Cert 48 29312 32 := ⟨by decide +kernel⟩
private theorem row29344 : Cert 48 29344 32 := ⟨by decide +kernel⟩
private theorem row29376 : Cert 48 29376 32 := ⟨by decide +kernel⟩
private theorem row29408 : Cert 48 29408 32 := ⟨by decide +kernel⟩
private theorem row29440 : Cert 48 29440 32 := ⟨by decide +kernel⟩
private theorem row29472 : Cert 48 29472 32 := ⟨by decide +kernel⟩
private theorem row29504 : Cert 48 29504 32 := ⟨by decide +kernel⟩
private theorem row29536 : Cert 48 29536 32 := ⟨by decide +kernel⟩
private theorem row29568 : Cert 48 29568 32 := ⟨by decide +kernel⟩
private theorem row29600 : Cert 48 29600 32 := ⟨by decide +kernel⟩
private theorem row29632 : Cert 48 29632 32 := ⟨by decide +kernel⟩
private theorem row29664 : Cert 48 29664 32 := ⟨by decide +kernel⟩
theorem blockCFM48B28 : Cert 48 28672 1024 :=
  (cat (cat (cat (cat (cat row28672 row28704 rfl) (cat row28736 row28768 rfl) rfl) (cat (cat row28800 row28832 rfl) (cat row28864 row28896 rfl) rfl) rfl) (cat (cat (cat row28928 row28960 rfl) (cat row28992 row29024 rfl) rfl) (cat (cat row29056 row29088 rfl) (cat row29120 row29152 rfl) rfl) rfl) rfl) (cat (cat (cat (cat row29184 row29216 rfl) (cat row29248 row29280 rfl) rfl) (cat (cat row29312 row29344 rfl) (cat row29376 row29408 rfl) rfl) rfl) (cat (cat (cat row29440 row29472 rfl) (cat row29504 row29536 rfl) rfl) (cat (cat row29568 row29600 rfl) (cat row29632 row29664 rfl) rfl) rfl) rfl) rfl)
end SmallCF
