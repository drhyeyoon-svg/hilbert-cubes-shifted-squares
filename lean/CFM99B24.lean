import CFJoin

namespace SmallCF
set_option maxHeartbeats 80000000
set_option maxRecDepth 30000
set_option Elab.async false
private theorem row24576 : Cert 99 24576 32 := ⟨by decide +kernel⟩
private theorem row24608 : Cert 99 24608 32 := ⟨by decide +kernel⟩
private theorem row24640 : Cert 99 24640 32 := ⟨by decide +kernel⟩
private theorem row24672 : Cert 99 24672 32 := ⟨by decide +kernel⟩
private theorem row24704 : Cert 99 24704 32 := ⟨by decide +kernel⟩
private theorem row24736 : Cert 99 24736 32 := ⟨by decide +kernel⟩
private theorem row24768 : Cert 99 24768 32 := ⟨by decide +kernel⟩
private theorem row24800 : Cert 99 24800 32 := ⟨by decide +kernel⟩
private theorem row24832 : Cert 99 24832 32 := ⟨by decide +kernel⟩
private theorem row24864 : Cert 99 24864 32 := ⟨by decide +kernel⟩
private theorem row24896 : Cert 99 24896 32 := ⟨by decide +kernel⟩
private theorem row24928 : Cert 99 24928 32 := ⟨by decide +kernel⟩
private theorem row24960 : Cert 99 24960 32 := ⟨by decide +kernel⟩
private theorem row24992 : Cert 99 24992 32 := ⟨by decide +kernel⟩
private theorem row25024 : Cert 99 25024 32 := ⟨by decide +kernel⟩
private theorem row25056 : Cert 99 25056 32 := ⟨by decide +kernel⟩
private theorem row25088 : Cert 99 25088 32 := ⟨by decide +kernel⟩
private theorem row25120 : Cert 99 25120 32 := ⟨by decide +kernel⟩
private theorem row25152 : Cert 99 25152 32 := ⟨by decide +kernel⟩
private theorem row25184 : Cert 99 25184 32 := ⟨by decide +kernel⟩
private theorem row25216 : Cert 99 25216 32 := ⟨by decide +kernel⟩
private theorem row25248 : Cert 99 25248 32 := ⟨by decide +kernel⟩
private theorem row25280 : Cert 99 25280 32 := ⟨by decide +kernel⟩
private theorem row25312 : Cert 99 25312 32 := ⟨by decide +kernel⟩
private theorem row25344 : Cert 99 25344 32 := ⟨by decide +kernel⟩
private theorem row25376 : Cert 99 25376 32 := ⟨by decide +kernel⟩
private theorem row25408 : Cert 99 25408 32 := ⟨by decide +kernel⟩
private theorem row25440 : Cert 99 25440 32 := ⟨by decide +kernel⟩
private theorem row25472 : Cert 99 25472 32 := ⟨by decide +kernel⟩
private theorem row25504 : Cert 99 25504 32 := ⟨by decide +kernel⟩
private theorem row25536 : Cert 99 25536 32 := ⟨by decide +kernel⟩
private theorem row25568 : Cert 99 25568 32 := ⟨by decide +kernel⟩
theorem blockCFM99B24 : Cert 99 24576 1024 :=
  (cat (cat (cat (cat (cat row24576 row24608 rfl) (cat row24640 row24672 rfl) rfl) (cat (cat row24704 row24736 rfl) (cat row24768 row24800 rfl) rfl) rfl) (cat (cat (cat row24832 row24864 rfl) (cat row24896 row24928 rfl) rfl) (cat (cat row24960 row24992 rfl) (cat row25024 row25056 rfl) rfl) rfl) rfl) (cat (cat (cat (cat row25088 row25120 rfl) (cat row25152 row25184 rfl) rfl) (cat (cat row25216 row25248 rfl) (cat row25280 row25312 rfl) rfl) rfl) (cat (cat (cat row25344 row25376 rfl) (cat row25408 row25440 rfl) rfl) (cat (cat row25472 row25504 rfl) (cat row25536 row25568 rfl) rfl) rfl) rfl) rfl)
end SmallCF
