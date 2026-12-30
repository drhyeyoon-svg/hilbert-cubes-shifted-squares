import CFJoin

namespace SmallCF
set_option maxHeartbeats 80000000
set_option maxRecDepth 30000
set_option Elab.async false
private theorem row36864 : Cert 48 36864 32 := ⟨by decide +kernel⟩
private theorem row36896 : Cert 48 36896 32 := ⟨by decide +kernel⟩
private theorem row36928 : Cert 48 36928 32 := ⟨by decide +kernel⟩
private theorem row36960 : Cert 48 36960 32 := ⟨by decide +kernel⟩
private theorem row36992 : Cert 48 36992 32 := ⟨by decide +kernel⟩
private theorem row37024 : Cert 48 37024 32 := ⟨by decide +kernel⟩
private theorem row37056 : Cert 48 37056 32 := ⟨by decide +kernel⟩
private theorem row37088 : Cert 48 37088 32 := ⟨by decide +kernel⟩
private theorem row37120 : Cert 48 37120 32 := ⟨by decide +kernel⟩
private theorem row37152 : Cert 48 37152 32 := ⟨by decide +kernel⟩
private theorem row37184 : Cert 48 37184 32 := ⟨by decide +kernel⟩
private theorem row37216 : Cert 48 37216 32 := ⟨by decide +kernel⟩
private theorem row37248 : Cert 48 37248 32 := ⟨by decide +kernel⟩
private theorem row37280 : Cert 48 37280 32 := ⟨by decide +kernel⟩
private theorem row37312 : Cert 48 37312 32 := ⟨by decide +kernel⟩
private theorem row37344 : Cert 48 37344 32 := ⟨by decide +kernel⟩
private theorem row37376 : Cert 48 37376 32 := ⟨by decide +kernel⟩
private theorem row37408 : Cert 48 37408 31 := ⟨by decide +kernel⟩
theorem blockCFM48B36 : Cert 48 36864 575 :=
  (cat (cat (cat (cat row36864 row36896 rfl) (cat row36928 row36960 rfl) rfl) (cat (cat row36992 row37024 rfl) (cat row37056 (cat row37088 row37120 rfl) rfl) rfl) rfl) (cat (cat (cat row37152 row37184 rfl) (cat row37216 row37248 rfl) rfl) (cat (cat row37280 row37312 rfl) (cat row37344 (cat row37376 row37408 rfl) rfl) rfl) rfl) rfl)
end SmallCF
