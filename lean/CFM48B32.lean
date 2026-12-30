import CFJoin

namespace SmallCF
set_option maxHeartbeats 80000000
set_option maxRecDepth 30000
set_option Elab.async false
private theorem row32768 : Cert 48 32768 32 := ⟨by decide +kernel⟩
private theorem row32800 : Cert 48 32800 32 := ⟨by decide +kernel⟩
private theorem row32832 : Cert 48 32832 32 := ⟨by decide +kernel⟩
private theorem row32864 : Cert 48 32864 32 := ⟨by decide +kernel⟩
private theorem row32896 : Cert 48 32896 32 := ⟨by decide +kernel⟩
private theorem row32928 : Cert 48 32928 32 := ⟨by decide +kernel⟩
private theorem row32960 : Cert 48 32960 32 := ⟨by decide +kernel⟩
private theorem row32992 : Cert 48 32992 32 := ⟨by decide +kernel⟩
private theorem row33024 : Cert 48 33024 32 := ⟨by decide +kernel⟩
private theorem row33056 : Cert 48 33056 32 := ⟨by decide +kernel⟩
private theorem row33088 : Cert 48 33088 32 := ⟨by decide +kernel⟩
private theorem row33120 : Cert 48 33120 32 := ⟨by decide +kernel⟩
private theorem row33152 : Cert 48 33152 32 := ⟨by decide +kernel⟩
private theorem row33184 : Cert 48 33184 32 := ⟨by decide +kernel⟩
private theorem row33216 : Cert 48 33216 32 := ⟨by decide +kernel⟩
private theorem row33248 : Cert 48 33248 32 := ⟨by decide +kernel⟩
private theorem row33280 : Cert 48 33280 32 := ⟨by decide +kernel⟩
private theorem row33312 : Cert 48 33312 32 := ⟨by decide +kernel⟩
private theorem row33344 : Cert 48 33344 32 := ⟨by decide +kernel⟩
private theorem row33376 : Cert 48 33376 32 := ⟨by decide +kernel⟩
private theorem row33408 : Cert 48 33408 32 := ⟨by decide +kernel⟩
private theorem row33440 : Cert 48 33440 32 := ⟨by decide +kernel⟩
private theorem row33472 : Cert 48 33472 32 := ⟨by decide +kernel⟩
private theorem row33504 : Cert 48 33504 32 := ⟨by decide +kernel⟩
private theorem row33536 : Cert 48 33536 32 := ⟨by decide +kernel⟩
private theorem row33568 : Cert 48 33568 32 := ⟨by decide +kernel⟩
private theorem row33600 : Cert 48 33600 32 := ⟨by decide +kernel⟩
private theorem row33632 : Cert 48 33632 32 := ⟨by decide +kernel⟩
private theorem row33664 : Cert 48 33664 32 := ⟨by decide +kernel⟩
private theorem row33696 : Cert 48 33696 32 := ⟨by decide +kernel⟩
private theorem row33728 : Cert 48 33728 32 := ⟨by decide +kernel⟩
private theorem row33760 : Cert 48 33760 32 := ⟨by decide +kernel⟩
theorem blockCFM48B32 : Cert 48 32768 1024 :=
  (cat (cat (cat (cat (cat row32768 row32800 rfl) (cat row32832 row32864 rfl) rfl) (cat (cat row32896 row32928 rfl) (cat row32960 row32992 rfl) rfl) rfl) (cat (cat (cat row33024 row33056 rfl) (cat row33088 row33120 rfl) rfl) (cat (cat row33152 row33184 rfl) (cat row33216 row33248 rfl) rfl) rfl) rfl) (cat (cat (cat (cat row33280 row33312 rfl) (cat row33344 row33376 rfl) rfl) (cat (cat row33408 row33440 rfl) (cat row33472 row33504 rfl) rfl) rfl) (cat (cat (cat row33536 row33568 rfl) (cat row33600 row33632 rfl) rfl) (cat (cat row33664 row33696 rfl) (cat row33728 row33760 rfl) rfl) rfl) rfl) rfl)
end SmallCF
