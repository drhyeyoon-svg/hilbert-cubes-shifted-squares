import CFJoin

namespace SmallCF
set_option maxHeartbeats 80000000
set_option maxRecDepth 30000
set_option Elab.async false
private theorem row47104 : Cert 80 47104 32 := ⟨by decide +kernel⟩
private theorem row47136 : Cert 80 47136 32 := ⟨by decide +kernel⟩
private theorem row47168 : Cert 80 47168 32 := ⟨by decide +kernel⟩
private theorem row47200 : Cert 80 47200 32 := ⟨by decide +kernel⟩
private theorem row47232 : Cert 80 47232 32 := ⟨by decide +kernel⟩
private theorem row47264 : Cert 80 47264 32 := ⟨by decide +kernel⟩
private theorem row47296 : Cert 80 47296 32 := ⟨by decide +kernel⟩
private theorem row47328 : Cert 80 47328 32 := ⟨by decide +kernel⟩
private theorem row47360 : Cert 80 47360 32 := ⟨by decide +kernel⟩
private theorem row47392 : Cert 80 47392 32 := ⟨by decide +kernel⟩
private theorem row47424 : Cert 80 47424 32 := ⟨by decide +kernel⟩
private theorem row47456 : Cert 80 47456 32 := ⟨by decide +kernel⟩
private theorem row47488 : Cert 80 47488 32 := ⟨by decide +kernel⟩
private theorem row47520 : Cert 80 47520 32 := ⟨by decide +kernel⟩
private theorem row47552 : Cert 80 47552 32 := ⟨by decide +kernel⟩
private theorem row47584 : Cert 80 47584 32 := ⟨by decide +kernel⟩
private theorem row47616 : Cert 80 47616 32 := ⟨by decide +kernel⟩
private theorem row47648 : Cert 80 47648 32 := ⟨by decide +kernel⟩
private theorem row47680 : Cert 80 47680 32 := ⟨by decide +kernel⟩
private theorem row47712 : Cert 80 47712 32 := ⟨by decide +kernel⟩
private theorem row47744 : Cert 80 47744 32 := ⟨by decide +kernel⟩
private theorem row47776 : Cert 80 47776 32 := ⟨by decide +kernel⟩
private theorem row47808 : Cert 80 47808 32 := ⟨by decide +kernel⟩
private theorem row47840 : Cert 80 47840 32 := ⟨by decide +kernel⟩
private theorem row47872 : Cert 80 47872 32 := ⟨by decide +kernel⟩
private theorem row47904 : Cert 80 47904 32 := ⟨by decide +kernel⟩
private theorem row47936 : Cert 80 47936 32 := ⟨by decide +kernel⟩
private theorem row47968 : Cert 80 47968 32 := ⟨by decide +kernel⟩
private theorem row48000 : Cert 80 48000 32 := ⟨by decide +kernel⟩
private theorem row48032 : Cert 80 48032 32 := ⟨by decide +kernel⟩
private theorem row48064 : Cert 80 48064 32 := ⟨by decide +kernel⟩
private theorem row48096 : Cert 80 48096 32 := ⟨by decide +kernel⟩
theorem blockCFM80B46 : Cert 80 47104 1024 :=
  (cat (cat (cat (cat (cat row47104 row47136 rfl) (cat row47168 row47200 rfl) rfl) (cat (cat row47232 row47264 rfl) (cat row47296 row47328 rfl) rfl) rfl) (cat (cat (cat row47360 row47392 rfl) (cat row47424 row47456 rfl) rfl) (cat (cat row47488 row47520 rfl) (cat row47552 row47584 rfl) rfl) rfl) rfl) (cat (cat (cat (cat row47616 row47648 rfl) (cat row47680 row47712 rfl) rfl) (cat (cat row47744 row47776 rfl) (cat row47808 row47840 rfl) rfl) rfl) (cat (cat (cat row47872 row47904 rfl) (cat row47936 row47968 rfl) rfl) (cat (cat row48000 row48032 rfl) (cat row48064 row48096 rfl) rfl) rfl) rfl) rfl)
end SmallCF
