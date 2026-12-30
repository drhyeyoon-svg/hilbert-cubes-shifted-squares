import CFJoin

namespace SmallCF
set_option maxHeartbeats 80000000
set_option maxRecDepth 30000
set_option Elab.async false
private theorem row76800 : Cert 80 76800 32 := ⟨by decide +kernel⟩
private theorem row76832 : Cert 80 76832 32 := ⟨by decide +kernel⟩
private theorem row76864 : Cert 80 76864 32 := ⟨by decide +kernel⟩
private theorem row76896 : Cert 80 76896 32 := ⟨by decide +kernel⟩
private theorem row76928 : Cert 80 76928 32 := ⟨by decide +kernel⟩
private theorem row76960 : Cert 80 76960 32 := ⟨by decide +kernel⟩
private theorem row76992 : Cert 80 76992 32 := ⟨by decide +kernel⟩
private theorem row77024 : Cert 80 77024 32 := ⟨by decide +kernel⟩
private theorem row77056 : Cert 80 77056 32 := ⟨by decide +kernel⟩
private theorem row77088 : Cert 80 77088 32 := ⟨by decide +kernel⟩
private theorem row77120 : Cert 80 77120 32 := ⟨by decide +kernel⟩
private theorem row77152 : Cert 80 77152 32 := ⟨by decide +kernel⟩
private theorem row77184 : Cert 80 77184 32 := ⟨by decide +kernel⟩
private theorem row77216 : Cert 80 77216 32 := ⟨by decide +kernel⟩
private theorem row77248 : Cert 80 77248 32 := ⟨by decide +kernel⟩
private theorem row77280 : Cert 80 77280 32 := ⟨by decide +kernel⟩
private theorem row77312 : Cert 80 77312 32 := ⟨by decide +kernel⟩
private theorem row77344 : Cert 80 77344 32 := ⟨by decide +kernel⟩
private theorem row77376 : Cert 80 77376 32 := ⟨by decide +kernel⟩
private theorem row77408 : Cert 80 77408 32 := ⟨by decide +kernel⟩
private theorem row77440 : Cert 80 77440 32 := ⟨by decide +kernel⟩
private theorem row77472 : Cert 80 77472 32 := ⟨by decide +kernel⟩
private theorem row77504 : Cert 80 77504 32 := ⟨by decide +kernel⟩
private theorem row77536 : Cert 80 77536 32 := ⟨by decide +kernel⟩
private theorem row77568 : Cert 80 77568 32 := ⟨by decide +kernel⟩
private theorem row77600 : Cert 80 77600 32 := ⟨by decide +kernel⟩
private theorem row77632 : Cert 80 77632 32 := ⟨by decide +kernel⟩
private theorem row77664 : Cert 80 77664 32 := ⟨by decide +kernel⟩
private theorem row77696 : Cert 80 77696 32 := ⟨by decide +kernel⟩
private theorem row77728 : Cert 80 77728 32 := ⟨by decide +kernel⟩
private theorem row77760 : Cert 80 77760 32 := ⟨by decide +kernel⟩
private theorem row77792 : Cert 80 77792 32 := ⟨by decide +kernel⟩
theorem blockCFM80B75 : Cert 80 76800 1024 :=
  (cat (cat (cat (cat (cat row76800 row76832 rfl) (cat row76864 row76896 rfl) rfl) (cat (cat row76928 row76960 rfl) (cat row76992 row77024 rfl) rfl) rfl) (cat (cat (cat row77056 row77088 rfl) (cat row77120 row77152 rfl) rfl) (cat (cat row77184 row77216 rfl) (cat row77248 row77280 rfl) rfl) rfl) rfl) (cat (cat (cat (cat row77312 row77344 rfl) (cat row77376 row77408 rfl) rfl) (cat (cat row77440 row77472 rfl) (cat row77504 row77536 rfl) rfl) rfl) (cat (cat (cat row77568 row77600 rfl) (cat row77632 row77664 rfl) rfl) (cat (cat row77696 row77728 rfl) (cat row77760 row77792 rfl) rfl) rfl) rfl) rfl)
end SmallCF
