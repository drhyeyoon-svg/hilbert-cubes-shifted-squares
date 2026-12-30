import CFJoin

namespace SmallCF
set_option maxHeartbeats 80000000
set_option maxRecDepth 30000
set_option Elab.async false
private theorem row84992 : Cert 80 84992 32 := ⟨by decide +kernel⟩
private theorem row85024 : Cert 80 85024 32 := ⟨by decide +kernel⟩
private theorem row85056 : Cert 80 85056 32 := ⟨by decide +kernel⟩
private theorem row85088 : Cert 80 85088 32 := ⟨by decide +kernel⟩
private theorem row85120 : Cert 80 85120 32 := ⟨by decide +kernel⟩
private theorem row85152 : Cert 80 85152 32 := ⟨by decide +kernel⟩
private theorem row85184 : Cert 80 85184 32 := ⟨by decide +kernel⟩
private theorem row85216 : Cert 80 85216 32 := ⟨by decide +kernel⟩
private theorem row85248 : Cert 80 85248 32 := ⟨by decide +kernel⟩
private theorem row85280 : Cert 80 85280 32 := ⟨by decide +kernel⟩
private theorem row85312 : Cert 80 85312 32 := ⟨by decide +kernel⟩
private theorem row85344 : Cert 80 85344 32 := ⟨by decide +kernel⟩
private theorem row85376 : Cert 80 85376 32 := ⟨by decide +kernel⟩
private theorem row85408 : Cert 80 85408 32 := ⟨by decide +kernel⟩
private theorem row85440 : Cert 80 85440 32 := ⟨by decide +kernel⟩
private theorem row85472 : Cert 80 85472 32 := ⟨by decide +kernel⟩
private theorem row85504 : Cert 80 85504 32 := ⟨by decide +kernel⟩
private theorem row85536 : Cert 80 85536 32 := ⟨by decide +kernel⟩
private theorem row85568 : Cert 80 85568 32 := ⟨by decide +kernel⟩
private theorem row85600 : Cert 80 85600 32 := ⟨by decide +kernel⟩
private theorem row85632 : Cert 80 85632 32 := ⟨by decide +kernel⟩
private theorem row85664 : Cert 80 85664 32 := ⟨by decide +kernel⟩
private theorem row85696 : Cert 80 85696 32 := ⟨by decide +kernel⟩
private theorem row85728 : Cert 80 85728 32 := ⟨by decide +kernel⟩
private theorem row85760 : Cert 80 85760 32 := ⟨by decide +kernel⟩
private theorem row85792 : Cert 80 85792 32 := ⟨by decide +kernel⟩
private theorem row85824 : Cert 80 85824 32 := ⟨by decide +kernel⟩
private theorem row85856 : Cert 80 85856 32 := ⟨by decide +kernel⟩
private theorem row85888 : Cert 80 85888 32 := ⟨by decide +kernel⟩
private theorem row85920 : Cert 80 85920 32 := ⟨by decide +kernel⟩
private theorem row85952 : Cert 80 85952 32 := ⟨by decide +kernel⟩
private theorem row85984 : Cert 80 85984 32 := ⟨by decide +kernel⟩
theorem blockCFM80B83 : Cert 80 84992 1024 :=
  (cat (cat (cat (cat (cat row84992 row85024 rfl) (cat row85056 row85088 rfl) rfl) (cat (cat row85120 row85152 rfl) (cat row85184 row85216 rfl) rfl) rfl) (cat (cat (cat row85248 row85280 rfl) (cat row85312 row85344 rfl) rfl) (cat (cat row85376 row85408 rfl) (cat row85440 row85472 rfl) rfl) rfl) rfl) (cat (cat (cat (cat row85504 row85536 rfl) (cat row85568 row85600 rfl) rfl) (cat (cat row85632 row85664 rfl) (cat row85696 row85728 rfl) rfl) rfl) (cat (cat (cat row85760 row85792 rfl) (cat row85824 row85856 rfl) rfl) (cat (cat row85888 row85920 rfl) (cat row85952 row85984 rfl) rfl) rfl) rfl) rfl)
end SmallCF
