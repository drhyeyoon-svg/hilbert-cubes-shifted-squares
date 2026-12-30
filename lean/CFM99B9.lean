import CFJoin

namespace SmallCF
set_option maxHeartbeats 80000000
set_option maxRecDepth 30000
set_option Elab.async false
private theorem row9216 : Cert 99 9216 32 := ⟨by decide +kernel⟩
private theorem row9248 : Cert 99 9248 32 := ⟨by decide +kernel⟩
private theorem row9280 : Cert 99 9280 32 := ⟨by decide +kernel⟩
private theorem row9312 : Cert 99 9312 32 := ⟨by decide +kernel⟩
private theorem row9344 : Cert 99 9344 32 := ⟨by decide +kernel⟩
private theorem row9376 : Cert 99 9376 32 := ⟨by decide +kernel⟩
private theorem row9408 : Cert 99 9408 32 := ⟨by decide +kernel⟩
private theorem row9440 : Cert 99 9440 32 := ⟨by decide +kernel⟩
private theorem row9472 : Cert 99 9472 32 := ⟨by decide +kernel⟩
private theorem row9504 : Cert 99 9504 32 := ⟨by decide +kernel⟩
private theorem row9536 : Cert 99 9536 32 := ⟨by decide +kernel⟩
private theorem row9568 : Cert 99 9568 32 := ⟨by decide +kernel⟩
private theorem row9600 : Cert 99 9600 32 := ⟨by decide +kernel⟩
private theorem row9632 : Cert 99 9632 32 := ⟨by decide +kernel⟩
private theorem row9664 : Cert 99 9664 32 := ⟨by decide +kernel⟩
private theorem row9696 : Cert 99 9696 32 := ⟨by decide +kernel⟩
private theorem row9728 : Cert 99 9728 32 := ⟨by decide +kernel⟩
private theorem row9760 : Cert 99 9760 32 := ⟨by decide +kernel⟩
private theorem row9792 : Cert 99 9792 32 := ⟨by decide +kernel⟩
private theorem row9824 : Cert 99 9824 32 := ⟨by decide +kernel⟩
private theorem row9856 : Cert 99 9856 32 := ⟨by decide +kernel⟩
private theorem row9888 : Cert 99 9888 32 := ⟨by decide +kernel⟩
private theorem row9920 : Cert 99 9920 32 := ⟨by decide +kernel⟩
private theorem row9952 : Cert 99 9952 32 := ⟨by decide +kernel⟩
private theorem row9984 : Cert 99 9984 32 := ⟨by decide +kernel⟩
private theorem row10016 : Cert 99 10016 32 := ⟨by decide +kernel⟩
private theorem row10048 : Cert 99 10048 32 := ⟨by decide +kernel⟩
private theorem row10080 : Cert 99 10080 32 := ⟨by decide +kernel⟩
private theorem row10112 : Cert 99 10112 32 := ⟨by decide +kernel⟩
private theorem row10144 : Cert 99 10144 32 := ⟨by decide +kernel⟩
private theorem row10176 : Cert 99 10176 32 := ⟨by decide +kernel⟩
private theorem row10208 : Cert 99 10208 32 := ⟨by decide +kernel⟩
theorem blockCFM99B9 : Cert 99 9216 1024 :=
  (cat (cat (cat (cat (cat row9216 row9248 rfl) (cat row9280 row9312 rfl) rfl) (cat (cat row9344 row9376 rfl) (cat row9408 row9440 rfl) rfl) rfl) (cat (cat (cat row9472 row9504 rfl) (cat row9536 row9568 rfl) rfl) (cat (cat row9600 row9632 rfl) (cat row9664 row9696 rfl) rfl) rfl) rfl) (cat (cat (cat (cat row9728 row9760 rfl) (cat row9792 row9824 rfl) rfl) (cat (cat row9856 row9888 rfl) (cat row9920 row9952 rfl) rfl) rfl) (cat (cat (cat row9984 row10016 rfl) (cat row10048 row10080 rfl) rfl) (cat (cat row10112 row10144 rfl) (cat row10176 row10208 rfl) rfl) rfl) rfl) rfl)
end SmallCF
