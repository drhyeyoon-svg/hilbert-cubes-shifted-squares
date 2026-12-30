import CFJoin

namespace SmallCF
set_option maxHeartbeats 80000000
set_option maxRecDepth 30000
set_option Elab.async false
private theorem row87040 : Cert 80 87040 32 := ⟨by decide +kernel⟩
private theorem row87072 : Cert 80 87072 32 := ⟨by decide +kernel⟩
private theorem row87104 : Cert 80 87104 32 := ⟨by decide +kernel⟩
private theorem row87136 : Cert 80 87136 32 := ⟨by decide +kernel⟩
private theorem row87168 : Cert 80 87168 32 := ⟨by decide +kernel⟩
private theorem row87200 : Cert 80 87200 32 := ⟨by decide +kernel⟩
private theorem row87232 : Cert 80 87232 32 := ⟨by decide +kernel⟩
private theorem row87264 : Cert 80 87264 32 := ⟨by decide +kernel⟩
private theorem row87296 : Cert 80 87296 32 := ⟨by decide +kernel⟩
private theorem row87328 : Cert 80 87328 32 := ⟨by decide +kernel⟩
private theorem row87360 : Cert 80 87360 32 := ⟨by decide +kernel⟩
private theorem row87392 : Cert 80 87392 32 := ⟨by decide +kernel⟩
private theorem row87424 : Cert 80 87424 32 := ⟨by decide +kernel⟩
private theorem row87456 : Cert 80 87456 32 := ⟨by decide +kernel⟩
private theorem row87488 : Cert 80 87488 32 := ⟨by decide +kernel⟩
private theorem row87520 : Cert 80 87520 32 := ⟨by decide +kernel⟩
private theorem row87552 : Cert 80 87552 32 := ⟨by decide +kernel⟩
private theorem row87584 : Cert 80 87584 32 := ⟨by decide +kernel⟩
private theorem row87616 : Cert 80 87616 32 := ⟨by decide +kernel⟩
private theorem row87648 : Cert 80 87648 32 := ⟨by decide +kernel⟩
private theorem row87680 : Cert 80 87680 32 := ⟨by decide +kernel⟩
private theorem row87712 : Cert 80 87712 32 := ⟨by decide +kernel⟩
private theorem row87744 : Cert 80 87744 32 := ⟨by decide +kernel⟩
private theorem row87776 : Cert 80 87776 32 := ⟨by decide +kernel⟩
private theorem row87808 : Cert 80 87808 32 := ⟨by decide +kernel⟩
private theorem row87840 : Cert 80 87840 32 := ⟨by decide +kernel⟩
private theorem row87872 : Cert 80 87872 32 := ⟨by decide +kernel⟩
private theorem row87904 : Cert 80 87904 32 := ⟨by decide +kernel⟩
private theorem row87936 : Cert 80 87936 32 := ⟨by decide +kernel⟩
private theorem row87968 : Cert 80 87968 32 := ⟨by decide +kernel⟩
private theorem row88000 : Cert 80 88000 32 := ⟨by decide +kernel⟩
private theorem row88032 : Cert 80 88032 32 := ⟨by decide +kernel⟩
theorem blockCFM80B85 : Cert 80 87040 1024 :=
  (cat (cat (cat (cat (cat row87040 row87072 rfl) (cat row87104 row87136 rfl) rfl) (cat (cat row87168 row87200 rfl) (cat row87232 row87264 rfl) rfl) rfl) (cat (cat (cat row87296 row87328 rfl) (cat row87360 row87392 rfl) rfl) (cat (cat row87424 row87456 rfl) (cat row87488 row87520 rfl) rfl) rfl) rfl) (cat (cat (cat (cat row87552 row87584 rfl) (cat row87616 row87648 rfl) rfl) (cat (cat row87680 row87712 rfl) (cat row87744 row87776 rfl) rfl) rfl) (cat (cat (cat row87808 row87840 rfl) (cat row87872 row87904 rfl) rfl) (cat (cat row87936 row87968 rfl) (cat row88000 row88032 rfl) rfl) rfl) rfl) rfl)
end SmallCF
