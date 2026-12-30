import CFJoin

namespace SmallCF
set_option maxHeartbeats 80000000
set_option maxRecDepth 30000
set_option Elab.async false
private theorem row19456 : Cert 48 19456 32 := ⟨by decide +kernel⟩
private theorem row19488 : Cert 48 19488 32 := ⟨by decide +kernel⟩
private theorem row19520 : Cert 48 19520 32 := ⟨by decide +kernel⟩
private theorem row19552 : Cert 48 19552 32 := ⟨by decide +kernel⟩
private theorem row19584 : Cert 48 19584 32 := ⟨by decide +kernel⟩
private theorem row19616 : Cert 48 19616 32 := ⟨by decide +kernel⟩
private theorem row19648 : Cert 48 19648 32 := ⟨by decide +kernel⟩
private theorem row19680 : Cert 48 19680 32 := ⟨by decide +kernel⟩
private theorem row19712 : Cert 48 19712 32 := ⟨by decide +kernel⟩
private theorem row19744 : Cert 48 19744 32 := ⟨by decide +kernel⟩
private theorem row19776 : Cert 48 19776 32 := ⟨by decide +kernel⟩
private theorem row19808 : Cert 48 19808 32 := ⟨by decide +kernel⟩
private theorem row19840 : Cert 48 19840 32 := ⟨by decide +kernel⟩
private theorem row19872 : Cert 48 19872 32 := ⟨by decide +kernel⟩
private theorem row19904 : Cert 48 19904 32 := ⟨by decide +kernel⟩
private theorem row19936 : Cert 48 19936 32 := ⟨by decide +kernel⟩
private theorem row19968 : Cert 48 19968 32 := ⟨by decide +kernel⟩
private theorem row20000 : Cert 48 20000 32 := ⟨by decide +kernel⟩
private theorem row20032 : Cert 48 20032 32 := ⟨by decide +kernel⟩
private theorem row20064 : Cert 48 20064 32 := ⟨by decide +kernel⟩
private theorem row20096 : Cert 48 20096 32 := ⟨by decide +kernel⟩
private theorem row20128 : Cert 48 20128 32 := ⟨by decide +kernel⟩
private theorem row20160 : Cert 48 20160 32 := ⟨by decide +kernel⟩
private theorem row20192 : Cert 48 20192 32 := ⟨by decide +kernel⟩
private theorem row20224 : Cert 48 20224 32 := ⟨by decide +kernel⟩
private theorem row20256 : Cert 48 20256 32 := ⟨by decide +kernel⟩
private theorem row20288 : Cert 48 20288 32 := ⟨by decide +kernel⟩
private theorem row20320 : Cert 48 20320 32 := ⟨by decide +kernel⟩
private theorem row20352 : Cert 48 20352 32 := ⟨by decide +kernel⟩
private theorem row20384 : Cert 48 20384 32 := ⟨by decide +kernel⟩
private theorem row20416 : Cert 48 20416 32 := ⟨by decide +kernel⟩
private theorem row20448 : Cert 48 20448 32 := ⟨by decide +kernel⟩
theorem blockCFM48B19 : Cert 48 19456 1024 :=
  (cat (cat (cat (cat (cat row19456 row19488 rfl) (cat row19520 row19552 rfl) rfl) (cat (cat row19584 row19616 rfl) (cat row19648 row19680 rfl) rfl) rfl) (cat (cat (cat row19712 row19744 rfl) (cat row19776 row19808 rfl) rfl) (cat (cat row19840 row19872 rfl) (cat row19904 row19936 rfl) rfl) rfl) rfl) (cat (cat (cat (cat row19968 row20000 rfl) (cat row20032 row20064 rfl) rfl) (cat (cat row20096 row20128 rfl) (cat row20160 row20192 rfl) rfl) rfl) (cat (cat (cat row20224 row20256 rfl) (cat row20288 row20320 rfl) rfl) (cat (cat row20352 row20384 rfl) (cat row20416 row20448 rfl) rfl) rfl) rfl) rfl)
end SmallCF
