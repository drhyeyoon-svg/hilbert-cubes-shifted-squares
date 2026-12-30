import CFJoin

namespace SmallCF
set_option maxHeartbeats 80000000
set_option maxRecDepth 30000
set_option Elab.async false
private theorem row88064 : Cert 80 88064 32 := ⟨by decide +kernel⟩
private theorem row88096 : Cert 80 88096 32 := ⟨by decide +kernel⟩
private theorem row88128 : Cert 80 88128 32 := ⟨by decide +kernel⟩
private theorem row88160 : Cert 80 88160 32 := ⟨by decide +kernel⟩
private theorem row88192 : Cert 80 88192 32 := ⟨by decide +kernel⟩
private theorem row88224 : Cert 80 88224 32 := ⟨by decide +kernel⟩
private theorem row88256 : Cert 80 88256 32 := ⟨by decide +kernel⟩
private theorem row88288 : Cert 80 88288 32 := ⟨by decide +kernel⟩
private theorem row88320 : Cert 80 88320 32 := ⟨by decide +kernel⟩
private theorem row88352 : Cert 80 88352 32 := ⟨by decide +kernel⟩
private theorem row88384 : Cert 80 88384 32 := ⟨by decide +kernel⟩
private theorem row88416 : Cert 80 88416 32 := ⟨by decide +kernel⟩
private theorem row88448 : Cert 80 88448 32 := ⟨by decide +kernel⟩
private theorem row88480 : Cert 80 88480 32 := ⟨by decide +kernel⟩
private theorem row88512 : Cert 80 88512 32 := ⟨by decide +kernel⟩
private theorem row88544 : Cert 80 88544 32 := ⟨by decide +kernel⟩
private theorem row88576 : Cert 80 88576 32 := ⟨by decide +kernel⟩
private theorem row88608 : Cert 80 88608 32 := ⟨by decide +kernel⟩
private theorem row88640 : Cert 80 88640 32 := ⟨by decide +kernel⟩
private theorem row88672 : Cert 80 88672 32 := ⟨by decide +kernel⟩
private theorem row88704 : Cert 80 88704 32 := ⟨by decide +kernel⟩
private theorem row88736 : Cert 80 88736 32 := ⟨by decide +kernel⟩
private theorem row88768 : Cert 80 88768 32 := ⟨by decide +kernel⟩
private theorem row88800 : Cert 80 88800 32 := ⟨by decide +kernel⟩
private theorem row88832 : Cert 80 88832 32 := ⟨by decide +kernel⟩
private theorem row88864 : Cert 80 88864 32 := ⟨by decide +kernel⟩
private theorem row88896 : Cert 80 88896 32 := ⟨by decide +kernel⟩
private theorem row88928 : Cert 80 88928 32 := ⟨by decide +kernel⟩
private theorem row88960 : Cert 80 88960 32 := ⟨by decide +kernel⟩
private theorem row88992 : Cert 80 88992 32 := ⟨by decide +kernel⟩
private theorem row89024 : Cert 80 89024 32 := ⟨by decide +kernel⟩
private theorem row89056 : Cert 80 89056 32 := ⟨by decide +kernel⟩
theorem blockCFM80B86 : Cert 80 88064 1024 :=
  (cat (cat (cat (cat (cat row88064 row88096 rfl) (cat row88128 row88160 rfl) rfl) (cat (cat row88192 row88224 rfl) (cat row88256 row88288 rfl) rfl) rfl) (cat (cat (cat row88320 row88352 rfl) (cat row88384 row88416 rfl) rfl) (cat (cat row88448 row88480 rfl) (cat row88512 row88544 rfl) rfl) rfl) rfl) (cat (cat (cat (cat row88576 row88608 rfl) (cat row88640 row88672 rfl) rfl) (cat (cat row88704 row88736 rfl) (cat row88768 row88800 rfl) rfl) rfl) (cat (cat (cat row88832 row88864 rfl) (cat row88896 row88928 rfl) rfl) (cat (cat row88960 row88992 rfl) (cat row89024 row89056 rfl) rfl) rfl) rfl) rfl)
end SmallCF
