import CFJoin

namespace SmallCF
set_option maxHeartbeats 80000000
set_option maxRecDepth 30000
set_option Elab.async false
private theorem row96256 : Cert 80 96256 32 := ⟨by decide +kernel⟩
private theorem row96288 : Cert 80 96288 32 := ⟨by decide +kernel⟩
private theorem row96320 : Cert 80 96320 32 := ⟨by decide +kernel⟩
private theorem row96352 : Cert 80 96352 32 := ⟨by decide +kernel⟩
private theorem row96384 : Cert 80 96384 32 := ⟨by decide +kernel⟩
private theorem row96416 : Cert 80 96416 32 := ⟨by decide +kernel⟩
private theorem row96448 : Cert 80 96448 32 := ⟨by decide +kernel⟩
private theorem row96480 : Cert 80 96480 32 := ⟨by decide +kernel⟩
private theorem row96512 : Cert 80 96512 32 := ⟨by decide +kernel⟩
private theorem row96544 : Cert 80 96544 32 := ⟨by decide +kernel⟩
private theorem row96576 : Cert 80 96576 32 := ⟨by decide +kernel⟩
private theorem row96608 : Cert 80 96608 32 := ⟨by decide +kernel⟩
private theorem row96640 : Cert 80 96640 32 := ⟨by decide +kernel⟩
private theorem row96672 : Cert 80 96672 32 := ⟨by decide +kernel⟩
private theorem row96704 : Cert 80 96704 32 := ⟨by decide +kernel⟩
private theorem row96736 : Cert 80 96736 32 := ⟨by decide +kernel⟩
private theorem row96768 : Cert 80 96768 32 := ⟨by decide +kernel⟩
private theorem row96800 : Cert 80 96800 32 := ⟨by decide +kernel⟩
private theorem row96832 : Cert 80 96832 32 := ⟨by decide +kernel⟩
private theorem row96864 : Cert 80 96864 32 := ⟨by decide +kernel⟩
private theorem row96896 : Cert 80 96896 32 := ⟨by decide +kernel⟩
private theorem row96928 : Cert 80 96928 32 := ⟨by decide +kernel⟩
private theorem row96960 : Cert 80 96960 32 := ⟨by decide +kernel⟩
private theorem row96992 : Cert 80 96992 32 := ⟨by decide +kernel⟩
private theorem row97024 : Cert 80 97024 32 := ⟨by decide +kernel⟩
private theorem row97056 : Cert 80 97056 32 := ⟨by decide +kernel⟩
private theorem row97088 : Cert 80 97088 32 := ⟨by decide +kernel⟩
private theorem row97120 : Cert 80 97120 32 := ⟨by decide +kernel⟩
private theorem row97152 : Cert 80 97152 32 := ⟨by decide +kernel⟩
private theorem row97184 : Cert 80 97184 32 := ⟨by decide +kernel⟩
private theorem row97216 : Cert 80 97216 32 := ⟨by decide +kernel⟩
private theorem row97248 : Cert 80 97248 32 := ⟨by decide +kernel⟩
theorem blockCFM80B94 : Cert 80 96256 1024 :=
  (cat (cat (cat (cat (cat row96256 row96288 rfl) (cat row96320 row96352 rfl) rfl) (cat (cat row96384 row96416 rfl) (cat row96448 row96480 rfl) rfl) rfl) (cat (cat (cat row96512 row96544 rfl) (cat row96576 row96608 rfl) rfl) (cat (cat row96640 row96672 rfl) (cat row96704 row96736 rfl) rfl) rfl) rfl) (cat (cat (cat (cat row96768 row96800 rfl) (cat row96832 row96864 rfl) rfl) (cat (cat row96896 row96928 rfl) (cat row96960 row96992 rfl) rfl) rfl) (cat (cat (cat row97024 row97056 rfl) (cat row97088 row97120 rfl) rfl) (cat (cat row97152 row97184 rfl) (cat row97216 row97248 rfl) rfl) rfl) rfl) rfl)
end SmallCF
