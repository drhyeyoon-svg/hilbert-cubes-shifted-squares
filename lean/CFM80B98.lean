import CFJoin

namespace SmallCF
set_option maxHeartbeats 80000000
set_option maxRecDepth 30000
set_option Elab.async false
private theorem row100352 : Cert 80 100352 32 := ⟨by decide +kernel⟩
private theorem row100384 : Cert 80 100384 32 := ⟨by decide +kernel⟩
private theorem row100416 : Cert 80 100416 32 := ⟨by decide +kernel⟩
private theorem row100448 : Cert 80 100448 32 := ⟨by decide +kernel⟩
private theorem row100480 : Cert 80 100480 32 := ⟨by decide +kernel⟩
private theorem row100512 : Cert 80 100512 32 := ⟨by decide +kernel⟩
private theorem row100544 : Cert 80 100544 32 := ⟨by decide +kernel⟩
private theorem row100576 : Cert 80 100576 32 := ⟨by decide +kernel⟩
private theorem row100608 : Cert 80 100608 32 := ⟨by decide +kernel⟩
private theorem row100640 : Cert 80 100640 32 := ⟨by decide +kernel⟩
private theorem row100672 : Cert 80 100672 32 := ⟨by decide +kernel⟩
private theorem row100704 : Cert 80 100704 32 := ⟨by decide +kernel⟩
private theorem row100736 : Cert 80 100736 32 := ⟨by decide +kernel⟩
private theorem row100768 : Cert 80 100768 32 := ⟨by decide +kernel⟩
private theorem row100800 : Cert 80 100800 32 := ⟨by decide +kernel⟩
private theorem row100832 : Cert 80 100832 32 := ⟨by decide +kernel⟩
private theorem row100864 : Cert 80 100864 32 := ⟨by decide +kernel⟩
private theorem row100896 : Cert 80 100896 32 := ⟨by decide +kernel⟩
private theorem row100928 : Cert 80 100928 32 := ⟨by decide +kernel⟩
private theorem row100960 : Cert 80 100960 32 := ⟨by decide +kernel⟩
private theorem row100992 : Cert 80 100992 32 := ⟨by decide +kernel⟩
private theorem row101024 : Cert 80 101024 32 := ⟨by decide +kernel⟩
private theorem row101056 : Cert 80 101056 32 := ⟨by decide +kernel⟩
private theorem row101088 : Cert 80 101088 32 := ⟨by decide +kernel⟩
private theorem row101120 : Cert 80 101120 32 := ⟨by decide +kernel⟩
private theorem row101152 : Cert 80 101152 32 := ⟨by decide +kernel⟩
private theorem row101184 : Cert 80 101184 32 := ⟨by decide +kernel⟩
private theorem row101216 : Cert 80 101216 32 := ⟨by decide +kernel⟩
private theorem row101248 : Cert 80 101248 32 := ⟨by decide +kernel⟩
private theorem row101280 : Cert 80 101280 32 := ⟨by decide +kernel⟩
private theorem row101312 : Cert 80 101312 32 := ⟨by decide +kernel⟩
private theorem row101344 : Cert 80 101344 32 := ⟨by decide +kernel⟩
theorem blockCFM80B98 : Cert 80 100352 1024 :=
  (cat (cat (cat (cat (cat row100352 row100384 rfl) (cat row100416 row100448 rfl) rfl) (cat (cat row100480 row100512 rfl) (cat row100544 row100576 rfl) rfl) rfl) (cat (cat (cat row100608 row100640 rfl) (cat row100672 row100704 rfl) rfl) (cat (cat row100736 row100768 rfl) (cat row100800 row100832 rfl) rfl) rfl) rfl) (cat (cat (cat (cat row100864 row100896 rfl) (cat row100928 row100960 rfl) rfl) (cat (cat row100992 row101024 rfl) (cat row101056 row101088 rfl) rfl) rfl) (cat (cat (cat row101120 row101152 rfl) (cat row101184 row101216 rfl) rfl) (cat (cat row101248 row101280 rfl) (cat row101312 row101344 rfl) rfl) rfl) rfl) rfl)
end SmallCF
