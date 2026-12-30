import CFJoin

namespace SmallCF
set_option maxHeartbeats 80000000
set_option maxRecDepth 30000
set_option Elab.async false
private theorem row38912 : Cert 99 38912 32 := ⟨by decide +kernel⟩
private theorem row38944 : Cert 99 38944 32 := ⟨by decide +kernel⟩
private theorem row38976 : Cert 99 38976 32 := ⟨by decide +kernel⟩
private theorem row39008 : Cert 99 39008 32 := ⟨by decide +kernel⟩
private theorem row39040 : Cert 99 39040 32 := ⟨by decide +kernel⟩
private theorem row39072 : Cert 99 39072 32 := ⟨by decide +kernel⟩
private theorem row39104 : Cert 99 39104 32 := ⟨by decide +kernel⟩
private theorem row39136 : Cert 99 39136 32 := ⟨by decide +kernel⟩
private theorem row39168 : Cert 99 39168 32 := ⟨by decide +kernel⟩
private theorem row39200 : Cert 99 39200 32 := ⟨by decide +kernel⟩
private theorem row39232 : Cert 99 39232 32 := ⟨by decide +kernel⟩
private theorem row39264 : Cert 99 39264 32 := ⟨by decide +kernel⟩
private theorem row39296 : Cert 99 39296 32 := ⟨by decide +kernel⟩
private theorem row39328 : Cert 99 39328 32 := ⟨by decide +kernel⟩
private theorem row39360 : Cert 99 39360 32 := ⟨by decide +kernel⟩
private theorem row39392 : Cert 99 39392 32 := ⟨by decide +kernel⟩
private theorem row39424 : Cert 99 39424 32 := ⟨by decide +kernel⟩
private theorem row39456 : Cert 99 39456 32 := ⟨by decide +kernel⟩
private theorem row39488 : Cert 99 39488 12 := ⟨by decide +kernel⟩
theorem blockCFM99B38 : Cert 99 38912 588 :=
  (cat (cat (cat (cat row38912 row38944 rfl) (cat row38976 row39008 rfl) rfl) (cat (cat row39040 row39072 rfl) (cat row39104 (cat row39136 row39168 rfl) rfl) rfl) rfl) (cat (cat (cat row39200 row39232 rfl) (cat row39264 (cat row39296 row39328 rfl) rfl) rfl) (cat (cat row39360 row39392 rfl) (cat row39424 (cat row39456 row39488 rfl) rfl) rfl) rfl) rfl)
end SmallCF
