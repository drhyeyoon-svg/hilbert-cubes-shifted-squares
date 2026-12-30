import CFJoin

namespace SmallCF
set_option maxHeartbeats 80000000
set_option maxRecDepth 30000
set_option Elab.async false
private theorem row19456 : Cert 99 19456 32 := ⟨by decide +kernel⟩
private theorem row19488 : Cert 99 19488 32 := ⟨by decide +kernel⟩
private theorem row19520 : Cert 99 19520 32 := ⟨by decide +kernel⟩
private theorem row19552 : Cert 99 19552 32 := ⟨by decide +kernel⟩
private theorem row19584 : Cert 99 19584 32 := ⟨by decide +kernel⟩
private theorem row19616 : Cert 99 19616 32 := ⟨by decide +kernel⟩
private theorem row19648 : Cert 99 19648 32 := ⟨by decide +kernel⟩
private theorem row19680 : Cert 99 19680 32 := ⟨by decide +kernel⟩
private theorem row19712 : Cert 99 19712 32 := ⟨by decide +kernel⟩
private theorem row19744 : Cert 99 19744 32 := ⟨by decide +kernel⟩
private theorem row19776 : Cert 99 19776 32 := ⟨by decide +kernel⟩
private theorem row19808 : Cert 99 19808 32 := ⟨by decide +kernel⟩
private theorem row19840 : Cert 99 19840 32 := ⟨by decide +kernel⟩
private theorem row19872 : Cert 99 19872 32 := ⟨by decide +kernel⟩
private theorem row19904 : Cert 99 19904 32 := ⟨by decide +kernel⟩
private theorem row19936 : Cert 99 19936 32 := ⟨by decide +kernel⟩
private theorem row19968 : Cert 99 19968 32 := ⟨by decide +kernel⟩
private theorem row20000 : Cert 99 20000 32 := ⟨by decide +kernel⟩
private theorem row20032 : Cert 99 20032 32 := ⟨by decide +kernel⟩
private theorem row20064 : Cert 99 20064 32 := ⟨by decide +kernel⟩
private theorem row20096 : Cert 99 20096 32 := ⟨by decide +kernel⟩
private theorem row20128 : Cert 99 20128 32 := ⟨by decide +kernel⟩
private theorem row20160 : Cert 99 20160 32 := ⟨by decide +kernel⟩
private theorem row20192 : Cert 99 20192 32 := ⟨by decide +kernel⟩
private theorem row20224 : Cert 99 20224 32 := ⟨by decide +kernel⟩
private theorem row20256 : Cert 99 20256 32 := ⟨by decide +kernel⟩
private theorem row20288 : Cert 99 20288 32 := ⟨by decide +kernel⟩
private theorem row20320 : Cert 99 20320 32 := ⟨by decide +kernel⟩
private theorem row20352 : Cert 99 20352 32 := ⟨by decide +kernel⟩
private theorem row20384 : Cert 99 20384 32 := ⟨by decide +kernel⟩
private theorem row20416 : Cert 99 20416 32 := ⟨by decide +kernel⟩
private theorem row20448 : Cert 99 20448 32 := ⟨by decide +kernel⟩
theorem blockCFM99B19 : Cert 99 19456 1024 :=
  (cat (cat (cat (cat (cat row19456 row19488 rfl) (cat row19520 row19552 rfl) rfl) (cat (cat row19584 row19616 rfl) (cat row19648 row19680 rfl) rfl) rfl) (cat (cat (cat row19712 row19744 rfl) (cat row19776 row19808 rfl) rfl) (cat (cat row19840 row19872 rfl) (cat row19904 row19936 rfl) rfl) rfl) rfl) (cat (cat (cat (cat row19968 row20000 rfl) (cat row20032 row20064 rfl) rfl) (cat (cat row20096 row20128 rfl) (cat row20160 row20192 rfl) rfl) rfl) (cat (cat (cat row20224 row20256 rfl) (cat row20288 row20320 rfl) rfl) (cat (cat row20352 row20384 rfl) (cat row20416 row20448 rfl) rfl) rfl) rfl) rfl)
end SmallCF
