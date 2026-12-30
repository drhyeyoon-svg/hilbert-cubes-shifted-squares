import CFJoin

namespace SmallCF
set_option maxHeartbeats 80000000
set_option maxRecDepth 30000
set_option Elab.async false
private theorem row45056 : Cert 80 45056 32 := ⟨by decide +kernel⟩
private theorem row45088 : Cert 80 45088 32 := ⟨by decide +kernel⟩
private theorem row45120 : Cert 80 45120 32 := ⟨by decide +kernel⟩
private theorem row45152 : Cert 80 45152 32 := ⟨by decide +kernel⟩
private theorem row45184 : Cert 80 45184 32 := ⟨by decide +kernel⟩
private theorem row45216 : Cert 80 45216 32 := ⟨by decide +kernel⟩
private theorem row45248 : Cert 80 45248 32 := ⟨by decide +kernel⟩
private theorem row45280 : Cert 80 45280 32 := ⟨by decide +kernel⟩
private theorem row45312 : Cert 80 45312 32 := ⟨by decide +kernel⟩
private theorem row45344 : Cert 80 45344 32 := ⟨by decide +kernel⟩
private theorem row45376 : Cert 80 45376 32 := ⟨by decide +kernel⟩
private theorem row45408 : Cert 80 45408 32 := ⟨by decide +kernel⟩
private theorem row45440 : Cert 80 45440 32 := ⟨by decide +kernel⟩
private theorem row45472 : Cert 80 45472 32 := ⟨by decide +kernel⟩
private theorem row45504 : Cert 80 45504 32 := ⟨by decide +kernel⟩
private theorem row45536 : Cert 80 45536 32 := ⟨by decide +kernel⟩
private theorem row45568 : Cert 80 45568 32 := ⟨by decide +kernel⟩
private theorem row45600 : Cert 80 45600 32 := ⟨by decide +kernel⟩
private theorem row45632 : Cert 80 45632 32 := ⟨by decide +kernel⟩
private theorem row45664 : Cert 80 45664 32 := ⟨by decide +kernel⟩
private theorem row45696 : Cert 80 45696 32 := ⟨by decide +kernel⟩
private theorem row45728 : Cert 80 45728 32 := ⟨by decide +kernel⟩
private theorem row45760 : Cert 80 45760 32 := ⟨by decide +kernel⟩
private theorem row45792 : Cert 80 45792 32 := ⟨by decide +kernel⟩
private theorem row45824 : Cert 80 45824 32 := ⟨by decide +kernel⟩
private theorem row45856 : Cert 80 45856 32 := ⟨by decide +kernel⟩
private theorem row45888 : Cert 80 45888 32 := ⟨by decide +kernel⟩
private theorem row45920 : Cert 80 45920 32 := ⟨by decide +kernel⟩
private theorem row45952 : Cert 80 45952 32 := ⟨by decide +kernel⟩
private theorem row45984 : Cert 80 45984 32 := ⟨by decide +kernel⟩
private theorem row46016 : Cert 80 46016 32 := ⟨by decide +kernel⟩
private theorem row46048 : Cert 80 46048 32 := ⟨by decide +kernel⟩
theorem blockCFM80B44 : Cert 80 45056 1024 :=
  (cat (cat (cat (cat (cat row45056 row45088 rfl) (cat row45120 row45152 rfl) rfl) (cat (cat row45184 row45216 rfl) (cat row45248 row45280 rfl) rfl) rfl) (cat (cat (cat row45312 row45344 rfl) (cat row45376 row45408 rfl) rfl) (cat (cat row45440 row45472 rfl) (cat row45504 row45536 rfl) rfl) rfl) rfl) (cat (cat (cat (cat row45568 row45600 rfl) (cat row45632 row45664 rfl) rfl) (cat (cat row45696 row45728 rfl) (cat row45760 row45792 rfl) rfl) rfl) (cat (cat (cat row45824 row45856 rfl) (cat row45888 row45920 rfl) rfl) (cat (cat row45952 row45984 rfl) (cat row46016 row46048 rfl) rfl) rfl) rfl) rfl)
end SmallCF
