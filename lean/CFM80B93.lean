import CFJoin

namespace SmallCF
set_option maxHeartbeats 80000000
set_option maxRecDepth 30000
set_option Elab.async false
private theorem row95232 : Cert 80 95232 32 := ⟨by decide +kernel⟩
private theorem row95264 : Cert 80 95264 32 := ⟨by decide +kernel⟩
private theorem row95296 : Cert 80 95296 32 := ⟨by decide +kernel⟩
private theorem row95328 : Cert 80 95328 32 := ⟨by decide +kernel⟩
private theorem row95360 : Cert 80 95360 32 := ⟨by decide +kernel⟩
private theorem row95392 : Cert 80 95392 32 := ⟨by decide +kernel⟩
private theorem row95424 : Cert 80 95424 32 := ⟨by decide +kernel⟩
private theorem row95456 : Cert 80 95456 32 := ⟨by decide +kernel⟩
private theorem row95488 : Cert 80 95488 32 := ⟨by decide +kernel⟩
private theorem row95520 : Cert 80 95520 32 := ⟨by decide +kernel⟩
private theorem row95552 : Cert 80 95552 32 := ⟨by decide +kernel⟩
private theorem row95584 : Cert 80 95584 32 := ⟨by decide +kernel⟩
private theorem row95616 : Cert 80 95616 32 := ⟨by decide +kernel⟩
private theorem row95648 : Cert 80 95648 32 := ⟨by decide +kernel⟩
private theorem row95680 : Cert 80 95680 32 := ⟨by decide +kernel⟩
private theorem row95712 : Cert 80 95712 32 := ⟨by decide +kernel⟩
private theorem row95744 : Cert 80 95744 32 := ⟨by decide +kernel⟩
private theorem row95776 : Cert 80 95776 32 := ⟨by decide +kernel⟩
private theorem row95808 : Cert 80 95808 32 := ⟨by decide +kernel⟩
private theorem row95840 : Cert 80 95840 32 := ⟨by decide +kernel⟩
private theorem row95872 : Cert 80 95872 32 := ⟨by decide +kernel⟩
private theorem row95904 : Cert 80 95904 32 := ⟨by decide +kernel⟩
private theorem row95936 : Cert 80 95936 32 := ⟨by decide +kernel⟩
private theorem row95968 : Cert 80 95968 32 := ⟨by decide +kernel⟩
private theorem row96000 : Cert 80 96000 32 := ⟨by decide +kernel⟩
private theorem row96032 : Cert 80 96032 32 := ⟨by decide +kernel⟩
private theorem row96064 : Cert 80 96064 32 := ⟨by decide +kernel⟩
private theorem row96096 : Cert 80 96096 32 := ⟨by decide +kernel⟩
private theorem row96128 : Cert 80 96128 32 := ⟨by decide +kernel⟩
private theorem row96160 : Cert 80 96160 32 := ⟨by decide +kernel⟩
private theorem row96192 : Cert 80 96192 32 := ⟨by decide +kernel⟩
private theorem row96224 : Cert 80 96224 32 := ⟨by decide +kernel⟩
theorem blockCFM80B93 : Cert 80 95232 1024 :=
  (cat (cat (cat (cat (cat row95232 row95264 rfl) (cat row95296 row95328 rfl) rfl) (cat (cat row95360 row95392 rfl) (cat row95424 row95456 rfl) rfl) rfl) (cat (cat (cat row95488 row95520 rfl) (cat row95552 row95584 rfl) rfl) (cat (cat row95616 row95648 rfl) (cat row95680 row95712 rfl) rfl) rfl) rfl) (cat (cat (cat (cat row95744 row95776 rfl) (cat row95808 row95840 rfl) rfl) (cat (cat row95872 row95904 rfl) (cat row95936 row95968 rfl) rfl) rfl) (cat (cat (cat row96000 row96032 rfl) (cat row96064 row96096 rfl) rfl) (cat (cat row96128 row96160 rfl) (cat row96192 row96224 rfl) rfl) rfl) rfl) rfl)
end SmallCF
