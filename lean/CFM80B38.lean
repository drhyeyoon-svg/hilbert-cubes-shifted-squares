import CFJoin

namespace SmallCF
set_option maxHeartbeats 80000000
set_option maxRecDepth 30000
set_option Elab.async false
private theorem row38912 : Cert 80 38912 32 := ⟨by decide +kernel⟩
private theorem row38944 : Cert 80 38944 32 := ⟨by decide +kernel⟩
private theorem row38976 : Cert 80 38976 32 := ⟨by decide +kernel⟩
private theorem row39008 : Cert 80 39008 32 := ⟨by decide +kernel⟩
private theorem row39040 : Cert 80 39040 32 := ⟨by decide +kernel⟩
private theorem row39072 : Cert 80 39072 32 := ⟨by decide +kernel⟩
private theorem row39104 : Cert 80 39104 32 := ⟨by decide +kernel⟩
private theorem row39136 : Cert 80 39136 32 := ⟨by decide +kernel⟩
private theorem row39168 : Cert 80 39168 32 := ⟨by decide +kernel⟩
private theorem row39200 : Cert 80 39200 32 := ⟨by decide +kernel⟩
private theorem row39232 : Cert 80 39232 32 := ⟨by decide +kernel⟩
private theorem row39264 : Cert 80 39264 32 := ⟨by decide +kernel⟩
private theorem row39296 : Cert 80 39296 32 := ⟨by decide +kernel⟩
private theorem row39328 : Cert 80 39328 32 := ⟨by decide +kernel⟩
private theorem row39360 : Cert 80 39360 32 := ⟨by decide +kernel⟩
private theorem row39392 : Cert 80 39392 32 := ⟨by decide +kernel⟩
private theorem row39424 : Cert 80 39424 32 := ⟨by decide +kernel⟩
private theorem row39456 : Cert 80 39456 32 := ⟨by decide +kernel⟩
private theorem row39488 : Cert 80 39488 32 := ⟨by decide +kernel⟩
private theorem row39520 : Cert 80 39520 32 := ⟨by decide +kernel⟩
private theorem row39552 : Cert 80 39552 32 := ⟨by decide +kernel⟩
private theorem row39584 : Cert 80 39584 32 := ⟨by decide +kernel⟩
private theorem row39616 : Cert 80 39616 32 := ⟨by decide +kernel⟩
private theorem row39648 : Cert 80 39648 32 := ⟨by decide +kernel⟩
private theorem row39680 : Cert 80 39680 32 := ⟨by decide +kernel⟩
private theorem row39712 : Cert 80 39712 32 := ⟨by decide +kernel⟩
private theorem row39744 : Cert 80 39744 32 := ⟨by decide +kernel⟩
private theorem row39776 : Cert 80 39776 32 := ⟨by decide +kernel⟩
private theorem row39808 : Cert 80 39808 32 := ⟨by decide +kernel⟩
private theorem row39840 : Cert 80 39840 32 := ⟨by decide +kernel⟩
private theorem row39872 : Cert 80 39872 32 := ⟨by decide +kernel⟩
private theorem row39904 : Cert 80 39904 32 := ⟨by decide +kernel⟩
theorem blockCFM80B38 : Cert 80 38912 1024 :=
  (cat (cat (cat (cat (cat row38912 row38944 rfl) (cat row38976 row39008 rfl) rfl) (cat (cat row39040 row39072 rfl) (cat row39104 row39136 rfl) rfl) rfl) (cat (cat (cat row39168 row39200 rfl) (cat row39232 row39264 rfl) rfl) (cat (cat row39296 row39328 rfl) (cat row39360 row39392 rfl) rfl) rfl) rfl) (cat (cat (cat (cat row39424 row39456 rfl) (cat row39488 row39520 rfl) rfl) (cat (cat row39552 row39584 rfl) (cat row39616 row39648 rfl) rfl) rfl) (cat (cat (cat row39680 row39712 rfl) (cat row39744 row39776 rfl) rfl) (cat (cat row39808 row39840 rfl) (cat row39872 row39904 rfl) rfl) rfl) rfl) rfl)
end SmallCF
