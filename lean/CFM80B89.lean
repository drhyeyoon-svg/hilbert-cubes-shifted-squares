import CFJoin

namespace SmallCF
set_option maxHeartbeats 80000000
set_option maxRecDepth 30000
set_option Elab.async false
private theorem row91136 : Cert 80 91136 32 := ⟨by decide +kernel⟩
private theorem row91168 : Cert 80 91168 32 := ⟨by decide +kernel⟩
private theorem row91200 : Cert 80 91200 32 := ⟨by decide +kernel⟩
private theorem row91232 : Cert 80 91232 32 := ⟨by decide +kernel⟩
private theorem row91264 : Cert 80 91264 32 := ⟨by decide +kernel⟩
private theorem row91296 : Cert 80 91296 32 := ⟨by decide +kernel⟩
private theorem row91328 : Cert 80 91328 32 := ⟨by decide +kernel⟩
private theorem row91360 : Cert 80 91360 32 := ⟨by decide +kernel⟩
private theorem row91392 : Cert 80 91392 32 := ⟨by decide +kernel⟩
private theorem row91424 : Cert 80 91424 32 := ⟨by decide +kernel⟩
private theorem row91456 : Cert 80 91456 32 := ⟨by decide +kernel⟩
private theorem row91488 : Cert 80 91488 32 := ⟨by decide +kernel⟩
private theorem row91520 : Cert 80 91520 32 := ⟨by decide +kernel⟩
private theorem row91552 : Cert 80 91552 32 := ⟨by decide +kernel⟩
private theorem row91584 : Cert 80 91584 32 := ⟨by decide +kernel⟩
private theorem row91616 : Cert 80 91616 32 := ⟨by decide +kernel⟩
private theorem row91648 : Cert 80 91648 32 := ⟨by decide +kernel⟩
private theorem row91680 : Cert 80 91680 32 := ⟨by decide +kernel⟩
private theorem row91712 : Cert 80 91712 32 := ⟨by decide +kernel⟩
private theorem row91744 : Cert 80 91744 32 := ⟨by decide +kernel⟩
private theorem row91776 : Cert 80 91776 32 := ⟨by decide +kernel⟩
private theorem row91808 : Cert 80 91808 32 := ⟨by decide +kernel⟩
private theorem row91840 : Cert 80 91840 32 := ⟨by decide +kernel⟩
private theorem row91872 : Cert 80 91872 32 := ⟨by decide +kernel⟩
private theorem row91904 : Cert 80 91904 32 := ⟨by decide +kernel⟩
private theorem row91936 : Cert 80 91936 32 := ⟨by decide +kernel⟩
private theorem row91968 : Cert 80 91968 32 := ⟨by decide +kernel⟩
private theorem row92000 : Cert 80 92000 32 := ⟨by decide +kernel⟩
private theorem row92032 : Cert 80 92032 32 := ⟨by decide +kernel⟩
private theorem row92064 : Cert 80 92064 32 := ⟨by decide +kernel⟩
private theorem row92096 : Cert 80 92096 32 := ⟨by decide +kernel⟩
private theorem row92128 : Cert 80 92128 32 := ⟨by decide +kernel⟩
theorem blockCFM80B89 : Cert 80 91136 1024 :=
  (cat (cat (cat (cat (cat row91136 row91168 rfl) (cat row91200 row91232 rfl) rfl) (cat (cat row91264 row91296 rfl) (cat row91328 row91360 rfl) rfl) rfl) (cat (cat (cat row91392 row91424 rfl) (cat row91456 row91488 rfl) rfl) (cat (cat row91520 row91552 rfl) (cat row91584 row91616 rfl) rfl) rfl) rfl) (cat (cat (cat (cat row91648 row91680 rfl) (cat row91712 row91744 rfl) rfl) (cat (cat row91776 row91808 rfl) (cat row91840 row91872 rfl) rfl) rfl) (cat (cat (cat row91904 row91936 rfl) (cat row91968 row92000 rfl) rfl) (cat (cat row92032 row92064 rfl) (cat row92096 row92128 rfl) rfl) rfl) rfl) rfl)
end SmallCF
