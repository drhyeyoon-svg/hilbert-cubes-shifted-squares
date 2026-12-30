import CFJoin

namespace SmallCF
set_option maxHeartbeats 80000000
set_option maxRecDepth 30000
set_option Elab.async false
private theorem row59392 : Cert 80 59392 32 := ⟨by decide +kernel⟩
private theorem row59424 : Cert 80 59424 32 := ⟨by decide +kernel⟩
private theorem row59456 : Cert 80 59456 32 := ⟨by decide +kernel⟩
private theorem row59488 : Cert 80 59488 32 := ⟨by decide +kernel⟩
private theorem row59520 : Cert 80 59520 32 := ⟨by decide +kernel⟩
private theorem row59552 : Cert 80 59552 32 := ⟨by decide +kernel⟩
private theorem row59584 : Cert 80 59584 32 := ⟨by decide +kernel⟩
private theorem row59616 : Cert 80 59616 32 := ⟨by decide +kernel⟩
private theorem row59648 : Cert 80 59648 32 := ⟨by decide +kernel⟩
private theorem row59680 : Cert 80 59680 32 := ⟨by decide +kernel⟩
private theorem row59712 : Cert 80 59712 32 := ⟨by decide +kernel⟩
private theorem row59744 : Cert 80 59744 32 := ⟨by decide +kernel⟩
private theorem row59776 : Cert 80 59776 32 := ⟨by decide +kernel⟩
private theorem row59808 : Cert 80 59808 32 := ⟨by decide +kernel⟩
private theorem row59840 : Cert 80 59840 32 := ⟨by decide +kernel⟩
private theorem row59872 : Cert 80 59872 32 := ⟨by decide +kernel⟩
private theorem row59904 : Cert 80 59904 32 := ⟨by decide +kernel⟩
private theorem row59936 : Cert 80 59936 32 := ⟨by decide +kernel⟩
private theorem row59968 : Cert 80 59968 32 := ⟨by decide +kernel⟩
private theorem row60000 : Cert 80 60000 32 := ⟨by decide +kernel⟩
private theorem row60032 : Cert 80 60032 32 := ⟨by decide +kernel⟩
private theorem row60064 : Cert 80 60064 32 := ⟨by decide +kernel⟩
private theorem row60096 : Cert 80 60096 32 := ⟨by decide +kernel⟩
private theorem row60128 : Cert 80 60128 32 := ⟨by decide +kernel⟩
private theorem row60160 : Cert 80 60160 32 := ⟨by decide +kernel⟩
private theorem row60192 : Cert 80 60192 32 := ⟨by decide +kernel⟩
private theorem row60224 : Cert 80 60224 32 := ⟨by decide +kernel⟩
private theorem row60256 : Cert 80 60256 32 := ⟨by decide +kernel⟩
private theorem row60288 : Cert 80 60288 32 := ⟨by decide +kernel⟩
private theorem row60320 : Cert 80 60320 32 := ⟨by decide +kernel⟩
private theorem row60352 : Cert 80 60352 32 := ⟨by decide +kernel⟩
private theorem row60384 : Cert 80 60384 32 := ⟨by decide +kernel⟩
theorem blockCFM80B58 : Cert 80 59392 1024 :=
  (cat (cat (cat (cat (cat row59392 row59424 rfl) (cat row59456 row59488 rfl) rfl) (cat (cat row59520 row59552 rfl) (cat row59584 row59616 rfl) rfl) rfl) (cat (cat (cat row59648 row59680 rfl) (cat row59712 row59744 rfl) rfl) (cat (cat row59776 row59808 rfl) (cat row59840 row59872 rfl) rfl) rfl) rfl) (cat (cat (cat (cat row59904 row59936 rfl) (cat row59968 row60000 rfl) rfl) (cat (cat row60032 row60064 rfl) (cat row60096 row60128 rfl) rfl) rfl) (cat (cat (cat row60160 row60192 rfl) (cat row60224 row60256 rfl) rfl) (cat (cat row60288 row60320 rfl) (cat row60352 row60384 rfl) rfl) rfl) rfl) rfl)
end SmallCF
