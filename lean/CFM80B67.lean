import CFJoin

namespace SmallCF
set_option maxHeartbeats 80000000
set_option maxRecDepth 30000
set_option Elab.async false
private theorem row68608 : Cert 80 68608 32 := ⟨by decide +kernel⟩
private theorem row68640 : Cert 80 68640 32 := ⟨by decide +kernel⟩
private theorem row68672 : Cert 80 68672 32 := ⟨by decide +kernel⟩
private theorem row68704 : Cert 80 68704 32 := ⟨by decide +kernel⟩
private theorem row68736 : Cert 80 68736 32 := ⟨by decide +kernel⟩
private theorem row68768 : Cert 80 68768 32 := ⟨by decide +kernel⟩
private theorem row68800 : Cert 80 68800 32 := ⟨by decide +kernel⟩
private theorem row68832 : Cert 80 68832 32 := ⟨by decide +kernel⟩
private theorem row68864 : Cert 80 68864 32 := ⟨by decide +kernel⟩
private theorem row68896 : Cert 80 68896 32 := ⟨by decide +kernel⟩
private theorem row68928 : Cert 80 68928 32 := ⟨by decide +kernel⟩
private theorem row68960 : Cert 80 68960 32 := ⟨by decide +kernel⟩
private theorem row68992 : Cert 80 68992 32 := ⟨by decide +kernel⟩
private theorem row69024 : Cert 80 69024 32 := ⟨by decide +kernel⟩
private theorem row69056 : Cert 80 69056 32 := ⟨by decide +kernel⟩
private theorem row69088 : Cert 80 69088 32 := ⟨by decide +kernel⟩
private theorem row69120 : Cert 80 69120 32 := ⟨by decide +kernel⟩
private theorem row69152 : Cert 80 69152 32 := ⟨by decide +kernel⟩
private theorem row69184 : Cert 80 69184 32 := ⟨by decide +kernel⟩
private theorem row69216 : Cert 80 69216 32 := ⟨by decide +kernel⟩
private theorem row69248 : Cert 80 69248 32 := ⟨by decide +kernel⟩
private theorem row69280 : Cert 80 69280 32 := ⟨by decide +kernel⟩
private theorem row69312 : Cert 80 69312 32 := ⟨by decide +kernel⟩
private theorem row69344 : Cert 80 69344 32 := ⟨by decide +kernel⟩
private theorem row69376 : Cert 80 69376 32 := ⟨by decide +kernel⟩
private theorem row69408 : Cert 80 69408 32 := ⟨by decide +kernel⟩
private theorem row69440 : Cert 80 69440 32 := ⟨by decide +kernel⟩
private theorem row69472 : Cert 80 69472 32 := ⟨by decide +kernel⟩
private theorem row69504 : Cert 80 69504 32 := ⟨by decide +kernel⟩
private theorem row69536 : Cert 80 69536 32 := ⟨by decide +kernel⟩
private theorem row69568 : Cert 80 69568 32 := ⟨by decide +kernel⟩
private theorem row69600 : Cert 80 69600 32 := ⟨by decide +kernel⟩
theorem blockCFM80B67 : Cert 80 68608 1024 :=
  (cat (cat (cat (cat (cat row68608 row68640 rfl) (cat row68672 row68704 rfl) rfl) (cat (cat row68736 row68768 rfl) (cat row68800 row68832 rfl) rfl) rfl) (cat (cat (cat row68864 row68896 rfl) (cat row68928 row68960 rfl) rfl) (cat (cat row68992 row69024 rfl) (cat row69056 row69088 rfl) rfl) rfl) rfl) (cat (cat (cat (cat row69120 row69152 rfl) (cat row69184 row69216 rfl) rfl) (cat (cat row69248 row69280 rfl) (cat row69312 row69344 rfl) rfl) rfl) (cat (cat (cat row69376 row69408 rfl) (cat row69440 row69472 rfl) rfl) (cat (cat row69504 row69536 rfl) (cat row69568 row69600 rfl) rfl) rfl) rfl) rfl)
end SmallCF
