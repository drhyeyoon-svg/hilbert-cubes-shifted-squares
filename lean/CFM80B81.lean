import CFJoin

namespace SmallCF
set_option maxHeartbeats 80000000
set_option maxRecDepth 30000
set_option Elab.async false
private theorem row82944 : Cert 80 82944 32 := ⟨by decide +kernel⟩
private theorem row82976 : Cert 80 82976 32 := ⟨by decide +kernel⟩
private theorem row83008 : Cert 80 83008 32 := ⟨by decide +kernel⟩
private theorem row83040 : Cert 80 83040 32 := ⟨by decide +kernel⟩
private theorem row83072 : Cert 80 83072 32 := ⟨by decide +kernel⟩
private theorem row83104 : Cert 80 83104 32 := ⟨by decide +kernel⟩
private theorem row83136 : Cert 80 83136 32 := ⟨by decide +kernel⟩
private theorem row83168 : Cert 80 83168 32 := ⟨by decide +kernel⟩
private theorem row83200 : Cert 80 83200 32 := ⟨by decide +kernel⟩
private theorem row83232 : Cert 80 83232 32 := ⟨by decide +kernel⟩
private theorem row83264 : Cert 80 83264 32 := ⟨by decide +kernel⟩
private theorem row83296 : Cert 80 83296 32 := ⟨by decide +kernel⟩
private theorem row83328 : Cert 80 83328 32 := ⟨by decide +kernel⟩
private theorem row83360 : Cert 80 83360 32 := ⟨by decide +kernel⟩
private theorem row83392 : Cert 80 83392 32 := ⟨by decide +kernel⟩
private theorem row83424 : Cert 80 83424 32 := ⟨by decide +kernel⟩
private theorem row83456 : Cert 80 83456 32 := ⟨by decide +kernel⟩
private theorem row83488 : Cert 80 83488 32 := ⟨by decide +kernel⟩
private theorem row83520 : Cert 80 83520 32 := ⟨by decide +kernel⟩
private theorem row83552 : Cert 80 83552 32 := ⟨by decide +kernel⟩
private theorem row83584 : Cert 80 83584 32 := ⟨by decide +kernel⟩
private theorem row83616 : Cert 80 83616 32 := ⟨by decide +kernel⟩
private theorem row83648 : Cert 80 83648 32 := ⟨by decide +kernel⟩
private theorem row83680 : Cert 80 83680 32 := ⟨by decide +kernel⟩
private theorem row83712 : Cert 80 83712 32 := ⟨by decide +kernel⟩
private theorem row83744 : Cert 80 83744 32 := ⟨by decide +kernel⟩
private theorem row83776 : Cert 80 83776 32 := ⟨by decide +kernel⟩
private theorem row83808 : Cert 80 83808 32 := ⟨by decide +kernel⟩
private theorem row83840 : Cert 80 83840 32 := ⟨by decide +kernel⟩
private theorem row83872 : Cert 80 83872 32 := ⟨by decide +kernel⟩
private theorem row83904 : Cert 80 83904 32 := ⟨by decide +kernel⟩
private theorem row83936 : Cert 80 83936 32 := ⟨by decide +kernel⟩
theorem blockCFM80B81 : Cert 80 82944 1024 :=
  (cat (cat (cat (cat (cat row82944 row82976 rfl) (cat row83008 row83040 rfl) rfl) (cat (cat row83072 row83104 rfl) (cat row83136 row83168 rfl) rfl) rfl) (cat (cat (cat row83200 row83232 rfl) (cat row83264 row83296 rfl) rfl) (cat (cat row83328 row83360 rfl) (cat row83392 row83424 rfl) rfl) rfl) rfl) (cat (cat (cat (cat row83456 row83488 rfl) (cat row83520 row83552 rfl) rfl) (cat (cat row83584 row83616 rfl) (cat row83648 row83680 rfl) rfl) rfl) (cat (cat (cat row83712 row83744 rfl) (cat row83776 row83808 rfl) rfl) (cat (cat row83840 row83872 rfl) (cat row83904 row83936 rfl) rfl) rfl) rfl) rfl)
end SmallCF
