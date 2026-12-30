import CFJoin

namespace SmallCF
set_option maxHeartbeats 80000000
set_option maxRecDepth 30000
set_option Elab.async false
private theorem row7168 : Cert 63 7168 32 := ⟨by decide +kernel⟩
private theorem row7200 : Cert 63 7200 32 := ⟨by decide +kernel⟩
private theorem row7232 : Cert 63 7232 32 := ⟨by decide +kernel⟩
private theorem row7264 : Cert 63 7264 32 := ⟨by decide +kernel⟩
private theorem row7296 : Cert 63 7296 32 := ⟨by decide +kernel⟩
private theorem row7328 : Cert 63 7328 32 := ⟨by decide +kernel⟩
private theorem row7360 : Cert 63 7360 32 := ⟨by decide +kernel⟩
private theorem row7392 : Cert 63 7392 32 := ⟨by decide +kernel⟩
private theorem row7424 : Cert 63 7424 32 := ⟨by decide +kernel⟩
private theorem row7456 : Cert 63 7456 32 := ⟨by decide +kernel⟩
private theorem row7488 : Cert 63 7488 32 := ⟨by decide +kernel⟩
private theorem row7520 : Cert 63 7520 32 := ⟨by decide +kernel⟩
private theorem row7552 : Cert 63 7552 32 := ⟨by decide +kernel⟩
private theorem row7584 : Cert 63 7584 32 := ⟨by decide +kernel⟩
private theorem row7616 : Cert 63 7616 32 := ⟨by decide +kernel⟩
private theorem row7648 : Cert 63 7648 32 := ⟨by decide +kernel⟩
private theorem row7680 : Cert 63 7680 32 := ⟨by decide +kernel⟩
private theorem row7712 : Cert 63 7712 32 := ⟨by decide +kernel⟩
private theorem row7744 : Cert 63 7744 32 := ⟨by decide +kernel⟩
private theorem row7776 : Cert 63 7776 32 := ⟨by decide +kernel⟩
private theorem row7808 : Cert 63 7808 32 := ⟨by decide +kernel⟩
private theorem row7840 : Cert 63 7840 32 := ⟨by decide +kernel⟩
private theorem row7872 : Cert 63 7872 32 := ⟨by decide +kernel⟩
private theorem row7904 : Cert 63 7904 32 := ⟨by decide +kernel⟩
private theorem row7936 : Cert 63 7936 32 := ⟨by decide +kernel⟩
private theorem row7968 : Cert 63 7968 32 := ⟨by decide +kernel⟩
private theorem row8000 : Cert 63 8000 32 := ⟨by decide +kernel⟩
private theorem row8032 : Cert 63 8032 32 := ⟨by decide +kernel⟩
private theorem row8064 : Cert 63 8064 32 := ⟨by decide +kernel⟩
private theorem row8096 : Cert 63 8096 32 := ⟨by decide +kernel⟩
private theorem row8128 : Cert 63 8128 32 := ⟨by decide +kernel⟩
private theorem row8160 : Cert 63 8160 32 := ⟨by decide +kernel⟩
theorem blockCFM63B7 : Cert 63 7168 1024 :=
  (cat (cat (cat (cat (cat row7168 row7200 rfl) (cat row7232 row7264 rfl) rfl) (cat (cat row7296 row7328 rfl) (cat row7360 row7392 rfl) rfl) rfl) (cat (cat (cat row7424 row7456 rfl) (cat row7488 row7520 rfl) rfl) (cat (cat row7552 row7584 rfl) (cat row7616 row7648 rfl) rfl) rfl) rfl) (cat (cat (cat (cat row7680 row7712 rfl) (cat row7744 row7776 rfl) rfl) (cat (cat row7808 row7840 rfl) (cat row7872 row7904 rfl) rfl) rfl) (cat (cat (cat row7936 row7968 rfl) (cat row8000 row8032 rfl) rfl) (cat (cat row8064 row8096 rfl) (cat row8128 row8160 rfl) rfl) rfl) rfl) rfl)
end SmallCF
