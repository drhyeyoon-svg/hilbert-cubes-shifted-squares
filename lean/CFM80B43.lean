import CFJoin

namespace SmallCF
set_option maxHeartbeats 80000000
set_option maxRecDepth 30000
set_option Elab.async false
private theorem row44032 : Cert 80 44032 32 := ⟨by decide +kernel⟩
private theorem row44064 : Cert 80 44064 32 := ⟨by decide +kernel⟩
private theorem row44096 : Cert 80 44096 32 := ⟨by decide +kernel⟩
private theorem row44128 : Cert 80 44128 32 := ⟨by decide +kernel⟩
private theorem row44160 : Cert 80 44160 32 := ⟨by decide +kernel⟩
private theorem row44192 : Cert 80 44192 32 := ⟨by decide +kernel⟩
private theorem row44224 : Cert 80 44224 32 := ⟨by decide +kernel⟩
private theorem row44256 : Cert 80 44256 32 := ⟨by decide +kernel⟩
private theorem row44288 : Cert 80 44288 32 := ⟨by decide +kernel⟩
private theorem row44320 : Cert 80 44320 32 := ⟨by decide +kernel⟩
private theorem row44352 : Cert 80 44352 32 := ⟨by decide +kernel⟩
private theorem row44384 : Cert 80 44384 32 := ⟨by decide +kernel⟩
private theorem row44416 : Cert 80 44416 32 := ⟨by decide +kernel⟩
private theorem row44448 : Cert 80 44448 32 := ⟨by decide +kernel⟩
private theorem row44480 : Cert 80 44480 32 := ⟨by decide +kernel⟩
private theorem row44512 : Cert 80 44512 32 := ⟨by decide +kernel⟩
private theorem row44544 : Cert 80 44544 32 := ⟨by decide +kernel⟩
private theorem row44576 : Cert 80 44576 32 := ⟨by decide +kernel⟩
private theorem row44608 : Cert 80 44608 32 := ⟨by decide +kernel⟩
private theorem row44640 : Cert 80 44640 32 := ⟨by decide +kernel⟩
private theorem row44672 : Cert 80 44672 32 := ⟨by decide +kernel⟩
private theorem row44704 : Cert 80 44704 32 := ⟨by decide +kernel⟩
private theorem row44736 : Cert 80 44736 32 := ⟨by decide +kernel⟩
private theorem row44768 : Cert 80 44768 32 := ⟨by decide +kernel⟩
private theorem row44800 : Cert 80 44800 32 := ⟨by decide +kernel⟩
private theorem row44832 : Cert 80 44832 32 := ⟨by decide +kernel⟩
private theorem row44864 : Cert 80 44864 32 := ⟨by decide +kernel⟩
private theorem row44896 : Cert 80 44896 32 := ⟨by decide +kernel⟩
private theorem row44928 : Cert 80 44928 32 := ⟨by decide +kernel⟩
private theorem row44960 : Cert 80 44960 32 := ⟨by decide +kernel⟩
private theorem row44992 : Cert 80 44992 32 := ⟨by decide +kernel⟩
private theorem row45024 : Cert 80 45024 32 := ⟨by decide +kernel⟩
theorem blockCFM80B43 : Cert 80 44032 1024 :=
  (cat (cat (cat (cat (cat row44032 row44064 rfl) (cat row44096 row44128 rfl) rfl) (cat (cat row44160 row44192 rfl) (cat row44224 row44256 rfl) rfl) rfl) (cat (cat (cat row44288 row44320 rfl) (cat row44352 row44384 rfl) rfl) (cat (cat row44416 row44448 rfl) (cat row44480 row44512 rfl) rfl) rfl) rfl) (cat (cat (cat (cat row44544 row44576 rfl) (cat row44608 row44640 rfl) rfl) (cat (cat row44672 row44704 rfl) (cat row44736 row44768 rfl) rfl) rfl) (cat (cat (cat row44800 row44832 rfl) (cat row44864 row44896 rfl) rfl) (cat (cat row44928 row44960 rfl) (cat row44992 row45024 rfl) rfl) rfl) rfl) rfl)
end SmallCF
