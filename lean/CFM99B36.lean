import CFJoin

namespace SmallCF
set_option maxHeartbeats 80000000
set_option maxRecDepth 30000
set_option Elab.async false
private theorem row36864 : Cert 99 36864 32 := ⟨by decide +kernel⟩
private theorem row36896 : Cert 99 36896 32 := ⟨by decide +kernel⟩
private theorem row36928 : Cert 99 36928 32 := ⟨by decide +kernel⟩
private theorem row36960 : Cert 99 36960 32 := ⟨by decide +kernel⟩
private theorem row36992 : Cert 99 36992 32 := ⟨by decide +kernel⟩
private theorem row37024 : Cert 99 37024 32 := ⟨by decide +kernel⟩
private theorem row37056 : Cert 99 37056 32 := ⟨by decide +kernel⟩
private theorem row37088 : Cert 99 37088 32 := ⟨by decide +kernel⟩
private theorem row37120 : Cert 99 37120 32 := ⟨by decide +kernel⟩
private theorem row37152 : Cert 99 37152 32 := ⟨by decide +kernel⟩
private theorem row37184 : Cert 99 37184 32 := ⟨by decide +kernel⟩
private theorem row37216 : Cert 99 37216 32 := ⟨by decide +kernel⟩
private theorem row37248 : Cert 99 37248 32 := ⟨by decide +kernel⟩
private theorem row37280 : Cert 99 37280 32 := ⟨by decide +kernel⟩
private theorem row37312 : Cert 99 37312 32 := ⟨by decide +kernel⟩
private theorem row37344 : Cert 99 37344 32 := ⟨by decide +kernel⟩
private theorem row37376 : Cert 99 37376 32 := ⟨by decide +kernel⟩
private theorem row37408 : Cert 99 37408 32 := ⟨by decide +kernel⟩
private theorem row37440 : Cert 99 37440 32 := ⟨by decide +kernel⟩
private theorem row37472 : Cert 99 37472 32 := ⟨by decide +kernel⟩
private theorem row37504 : Cert 99 37504 32 := ⟨by decide +kernel⟩
private theorem row37536 : Cert 99 37536 32 := ⟨by decide +kernel⟩
private theorem row37568 : Cert 99 37568 32 := ⟨by decide +kernel⟩
private theorem row37600 : Cert 99 37600 32 := ⟨by decide +kernel⟩
private theorem row37632 : Cert 99 37632 32 := ⟨by decide +kernel⟩
private theorem row37664 : Cert 99 37664 32 := ⟨by decide +kernel⟩
private theorem row37696 : Cert 99 37696 32 := ⟨by decide +kernel⟩
private theorem row37728 : Cert 99 37728 32 := ⟨by decide +kernel⟩
private theorem row37760 : Cert 99 37760 32 := ⟨by decide +kernel⟩
private theorem row37792 : Cert 99 37792 32 := ⟨by decide +kernel⟩
private theorem row37824 : Cert 99 37824 32 := ⟨by decide +kernel⟩
private theorem row37856 : Cert 99 37856 32 := ⟨by decide +kernel⟩
theorem blockCFM99B36 : Cert 99 36864 1024 :=
  (cat (cat (cat (cat (cat row36864 row36896 rfl) (cat row36928 row36960 rfl) rfl) (cat (cat row36992 row37024 rfl) (cat row37056 row37088 rfl) rfl) rfl) (cat (cat (cat row37120 row37152 rfl) (cat row37184 row37216 rfl) rfl) (cat (cat row37248 row37280 rfl) (cat row37312 row37344 rfl) rfl) rfl) rfl) (cat (cat (cat (cat row37376 row37408 rfl) (cat row37440 row37472 rfl) rfl) (cat (cat row37504 row37536 rfl) (cat row37568 row37600 rfl) rfl) rfl) (cat (cat (cat row37632 row37664 rfl) (cat row37696 row37728 rfl) rfl) (cat (cat row37760 row37792 rfl) (cat row37824 row37856 rfl) rfl) rfl) rfl) rfl)
end SmallCF
