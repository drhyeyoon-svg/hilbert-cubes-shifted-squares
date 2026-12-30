import CFJoin

namespace SmallCF
set_option maxHeartbeats 80000000
set_option maxRecDepth 30000
set_option Elab.async false
private theorem row63488 : Cert 80 63488 32 := ⟨by decide +kernel⟩
private theorem row63520 : Cert 80 63520 32 := ⟨by decide +kernel⟩
private theorem row63552 : Cert 80 63552 32 := ⟨by decide +kernel⟩
private theorem row63584 : Cert 80 63584 32 := ⟨by decide +kernel⟩
private theorem row63616 : Cert 80 63616 32 := ⟨by decide +kernel⟩
private theorem row63648 : Cert 80 63648 32 := ⟨by decide +kernel⟩
private theorem row63680 : Cert 80 63680 32 := ⟨by decide +kernel⟩
private theorem row63712 : Cert 80 63712 32 := ⟨by decide +kernel⟩
private theorem row63744 : Cert 80 63744 32 := ⟨by decide +kernel⟩
private theorem row63776 : Cert 80 63776 32 := ⟨by decide +kernel⟩
private theorem row63808 : Cert 80 63808 32 := ⟨by decide +kernel⟩
private theorem row63840 : Cert 80 63840 32 := ⟨by decide +kernel⟩
private theorem row63872 : Cert 80 63872 32 := ⟨by decide +kernel⟩
private theorem row63904 : Cert 80 63904 32 := ⟨by decide +kernel⟩
private theorem row63936 : Cert 80 63936 32 := ⟨by decide +kernel⟩
private theorem row63968 : Cert 80 63968 32 := ⟨by decide +kernel⟩
private theorem row64000 : Cert 80 64000 32 := ⟨by decide +kernel⟩
private theorem row64032 : Cert 80 64032 32 := ⟨by decide +kernel⟩
private theorem row64064 : Cert 80 64064 32 := ⟨by decide +kernel⟩
private theorem row64096 : Cert 80 64096 32 := ⟨by decide +kernel⟩
private theorem row64128 : Cert 80 64128 32 := ⟨by decide +kernel⟩
private theorem row64160 : Cert 80 64160 32 := ⟨by decide +kernel⟩
private theorem row64192 : Cert 80 64192 32 := ⟨by decide +kernel⟩
private theorem row64224 : Cert 80 64224 32 := ⟨by decide +kernel⟩
private theorem row64256 : Cert 80 64256 32 := ⟨by decide +kernel⟩
private theorem row64288 : Cert 80 64288 32 := ⟨by decide +kernel⟩
private theorem row64320 : Cert 80 64320 32 := ⟨by decide +kernel⟩
private theorem row64352 : Cert 80 64352 32 := ⟨by decide +kernel⟩
private theorem row64384 : Cert 80 64384 32 := ⟨by decide +kernel⟩
private theorem row64416 : Cert 80 64416 32 := ⟨by decide +kernel⟩
private theorem row64448 : Cert 80 64448 32 := ⟨by decide +kernel⟩
private theorem row64480 : Cert 80 64480 32 := ⟨by decide +kernel⟩
theorem blockCFM80B62 : Cert 80 63488 1024 :=
  (cat (cat (cat (cat (cat row63488 row63520 rfl) (cat row63552 row63584 rfl) rfl) (cat (cat row63616 row63648 rfl) (cat row63680 row63712 rfl) rfl) rfl) (cat (cat (cat row63744 row63776 rfl) (cat row63808 row63840 rfl) rfl) (cat (cat row63872 row63904 rfl) (cat row63936 row63968 rfl) rfl) rfl) rfl) (cat (cat (cat (cat row64000 row64032 rfl) (cat row64064 row64096 rfl) rfl) (cat (cat row64128 row64160 rfl) (cat row64192 row64224 rfl) rfl) rfl) (cat (cat (cat row64256 row64288 rfl) (cat row64320 row64352 rfl) rfl) (cat (cat row64384 row64416 rfl) (cat row64448 row64480 rfl) rfl) rfl) rfl) rfl)
end SmallCF
