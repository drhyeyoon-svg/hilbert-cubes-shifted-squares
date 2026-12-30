import CFJoin

namespace SmallCF
set_option maxHeartbeats 80000000
set_option maxRecDepth 30000
set_option Elab.async false
private theorem row43008 : Cert 80 43008 32 := ⟨by decide +kernel⟩
private theorem row43040 : Cert 80 43040 32 := ⟨by decide +kernel⟩
private theorem row43072 : Cert 80 43072 32 := ⟨by decide +kernel⟩
private theorem row43104 : Cert 80 43104 32 := ⟨by decide +kernel⟩
private theorem row43136 : Cert 80 43136 32 := ⟨by decide +kernel⟩
private theorem row43168 : Cert 80 43168 32 := ⟨by decide +kernel⟩
private theorem row43200 : Cert 80 43200 32 := ⟨by decide +kernel⟩
private theorem row43232 : Cert 80 43232 32 := ⟨by decide +kernel⟩
private theorem row43264 : Cert 80 43264 32 := ⟨by decide +kernel⟩
private theorem row43296 : Cert 80 43296 32 := ⟨by decide +kernel⟩
private theorem row43328 : Cert 80 43328 32 := ⟨by decide +kernel⟩
private theorem row43360 : Cert 80 43360 32 := ⟨by decide +kernel⟩
private theorem row43392 : Cert 80 43392 32 := ⟨by decide +kernel⟩
private theorem row43424 : Cert 80 43424 32 := ⟨by decide +kernel⟩
private theorem row43456 : Cert 80 43456 32 := ⟨by decide +kernel⟩
private theorem row43488 : Cert 80 43488 32 := ⟨by decide +kernel⟩
private theorem row43520 : Cert 80 43520 32 := ⟨by decide +kernel⟩
private theorem row43552 : Cert 80 43552 32 := ⟨by decide +kernel⟩
private theorem row43584 : Cert 80 43584 32 := ⟨by decide +kernel⟩
private theorem row43616 : Cert 80 43616 32 := ⟨by decide +kernel⟩
private theorem row43648 : Cert 80 43648 32 := ⟨by decide +kernel⟩
private theorem row43680 : Cert 80 43680 32 := ⟨by decide +kernel⟩
private theorem row43712 : Cert 80 43712 32 := ⟨by decide +kernel⟩
private theorem row43744 : Cert 80 43744 32 := ⟨by decide +kernel⟩
private theorem row43776 : Cert 80 43776 32 := ⟨by decide +kernel⟩
private theorem row43808 : Cert 80 43808 32 := ⟨by decide +kernel⟩
private theorem row43840 : Cert 80 43840 32 := ⟨by decide +kernel⟩
private theorem row43872 : Cert 80 43872 32 := ⟨by decide +kernel⟩
private theorem row43904 : Cert 80 43904 32 := ⟨by decide +kernel⟩
private theorem row43936 : Cert 80 43936 32 := ⟨by decide +kernel⟩
private theorem row43968 : Cert 80 43968 32 := ⟨by decide +kernel⟩
private theorem row44000 : Cert 80 44000 32 := ⟨by decide +kernel⟩
theorem blockCFM80B42 : Cert 80 43008 1024 :=
  (cat (cat (cat (cat (cat row43008 row43040 rfl) (cat row43072 row43104 rfl) rfl) (cat (cat row43136 row43168 rfl) (cat row43200 row43232 rfl) rfl) rfl) (cat (cat (cat row43264 row43296 rfl) (cat row43328 row43360 rfl) rfl) (cat (cat row43392 row43424 rfl) (cat row43456 row43488 rfl) rfl) rfl) rfl) (cat (cat (cat (cat row43520 row43552 rfl) (cat row43584 row43616 rfl) rfl) (cat (cat row43648 row43680 rfl) (cat row43712 row43744 rfl) rfl) rfl) (cat (cat (cat row43776 row43808 rfl) (cat row43840 row43872 rfl) rfl) (cat (cat row43904 row43936 rfl) (cat row43968 row44000 rfl) rfl) rfl) rfl) rfl)
end SmallCF
