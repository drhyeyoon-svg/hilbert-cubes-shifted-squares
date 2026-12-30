import CFJoin

namespace SmallCF
set_option maxHeartbeats 80000000
set_option maxRecDepth 30000
set_option Elab.async false
private theorem row3072 : Cert 35 3072 32 := ⟨by decide +kernel⟩
private theorem row3104 : Cert 35 3104 32 := ⟨by decide +kernel⟩
private theorem row3136 : Cert 35 3136 32 := ⟨by decide +kernel⟩
private theorem row3168 : Cert 35 3168 32 := ⟨by decide +kernel⟩
private theorem row3200 : Cert 35 3200 32 := ⟨by decide +kernel⟩
private theorem row3232 : Cert 35 3232 32 := ⟨by decide +kernel⟩
private theorem row3264 : Cert 35 3264 32 := ⟨by decide +kernel⟩
private theorem row3296 : Cert 35 3296 32 := ⟨by decide +kernel⟩
private theorem row3328 : Cert 35 3328 32 := ⟨by decide +kernel⟩
private theorem row3360 : Cert 35 3360 32 := ⟨by decide +kernel⟩
private theorem row3392 : Cert 35 3392 32 := ⟨by decide +kernel⟩
private theorem row3424 : Cert 35 3424 32 := ⟨by decide +kernel⟩
private theorem row3456 : Cert 35 3456 32 := ⟨by decide +kernel⟩
private theorem row3488 : Cert 35 3488 32 := ⟨by decide +kernel⟩
private theorem row3520 : Cert 35 3520 32 := ⟨by decide +kernel⟩
private theorem row3552 : Cert 35 3552 32 := ⟨by decide +kernel⟩
private theorem row3584 : Cert 35 3584 32 := ⟨by decide +kernel⟩
private theorem row3616 : Cert 35 3616 32 := ⟨by decide +kernel⟩
private theorem row3648 : Cert 35 3648 32 := ⟨by decide +kernel⟩
private theorem row3680 : Cert 35 3680 32 := ⟨by decide +kernel⟩
private theorem row3712 : Cert 35 3712 32 := ⟨by decide +kernel⟩
private theorem row3744 : Cert 35 3744 32 := ⟨by decide +kernel⟩
private theorem row3776 : Cert 35 3776 32 := ⟨by decide +kernel⟩
private theorem row3808 : Cert 35 3808 32 := ⟨by decide +kernel⟩
private theorem row3840 : Cert 35 3840 32 := ⟨by decide +kernel⟩
private theorem row3872 : Cert 35 3872 32 := ⟨by decide +kernel⟩
private theorem row3904 : Cert 35 3904 32 := ⟨by decide +kernel⟩
private theorem row3936 : Cert 35 3936 32 := ⟨by decide +kernel⟩
private theorem row3968 : Cert 35 3968 32 := ⟨by decide +kernel⟩
private theorem row4000 : Cert 35 4000 32 := ⟨by decide +kernel⟩
private theorem row4032 : Cert 35 4032 32 := ⟨by decide +kernel⟩
private theorem row4064 : Cert 35 4064 32 := ⟨by decide +kernel⟩
theorem blockCFM35B3 : Cert 35 3072 1024 :=
  (cat (cat (cat (cat (cat row3072 row3104 rfl) (cat row3136 row3168 rfl) rfl) (cat (cat row3200 row3232 rfl) (cat row3264 row3296 rfl) rfl) rfl) (cat (cat (cat row3328 row3360 rfl) (cat row3392 row3424 rfl) rfl) (cat (cat row3456 row3488 rfl) (cat row3520 row3552 rfl) rfl) rfl) rfl) (cat (cat (cat (cat row3584 row3616 rfl) (cat row3648 row3680 rfl) rfl) (cat (cat row3712 row3744 rfl) (cat row3776 row3808 rfl) rfl) rfl) (cat (cat (cat row3840 row3872 rfl) (cat row3904 row3936 rfl) rfl) (cat (cat row3968 row4000 rfl) (cat row4032 row4064 rfl) rfl) rfl) rfl) rfl)
end SmallCF
