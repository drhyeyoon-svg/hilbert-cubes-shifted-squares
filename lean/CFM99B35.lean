import CFJoin

namespace SmallCF
set_option maxHeartbeats 80000000
set_option maxRecDepth 30000
set_option Elab.async false
private theorem row35840 : Cert 99 35840 32 := ⟨by decide +kernel⟩
private theorem row35872 : Cert 99 35872 32 := ⟨by decide +kernel⟩
private theorem row35904 : Cert 99 35904 32 := ⟨by decide +kernel⟩
private theorem row35936 : Cert 99 35936 32 := ⟨by decide +kernel⟩
private theorem row35968 : Cert 99 35968 32 := ⟨by decide +kernel⟩
private theorem row36000 : Cert 99 36000 32 := ⟨by decide +kernel⟩
private theorem row36032 : Cert 99 36032 32 := ⟨by decide +kernel⟩
private theorem row36064 : Cert 99 36064 32 := ⟨by decide +kernel⟩
private theorem row36096 : Cert 99 36096 32 := ⟨by decide +kernel⟩
private theorem row36128 : Cert 99 36128 32 := ⟨by decide +kernel⟩
private theorem row36160 : Cert 99 36160 32 := ⟨by decide +kernel⟩
private theorem row36192 : Cert 99 36192 32 := ⟨by decide +kernel⟩
private theorem row36224 : Cert 99 36224 32 := ⟨by decide +kernel⟩
private theorem row36256 : Cert 99 36256 32 := ⟨by decide +kernel⟩
private theorem row36288 : Cert 99 36288 32 := ⟨by decide +kernel⟩
private theorem row36320 : Cert 99 36320 32 := ⟨by decide +kernel⟩
private theorem row36352 : Cert 99 36352 32 := ⟨by decide +kernel⟩
private theorem row36384 : Cert 99 36384 32 := ⟨by decide +kernel⟩
private theorem row36416 : Cert 99 36416 32 := ⟨by decide +kernel⟩
private theorem row36448 : Cert 99 36448 32 := ⟨by decide +kernel⟩
private theorem row36480 : Cert 99 36480 32 := ⟨by decide +kernel⟩
private theorem row36512 : Cert 99 36512 32 := ⟨by decide +kernel⟩
private theorem row36544 : Cert 99 36544 32 := ⟨by decide +kernel⟩
private theorem row36576 : Cert 99 36576 32 := ⟨by decide +kernel⟩
private theorem row36608 : Cert 99 36608 32 := ⟨by decide +kernel⟩
private theorem row36640 : Cert 99 36640 32 := ⟨by decide +kernel⟩
private theorem row36672 : Cert 99 36672 32 := ⟨by decide +kernel⟩
private theorem row36704 : Cert 99 36704 32 := ⟨by decide +kernel⟩
private theorem row36736 : Cert 99 36736 32 := ⟨by decide +kernel⟩
private theorem row36768 : Cert 99 36768 32 := ⟨by decide +kernel⟩
private theorem row36800 : Cert 99 36800 32 := ⟨by decide +kernel⟩
private theorem row36832 : Cert 99 36832 32 := ⟨by decide +kernel⟩
theorem blockCFM99B35 : Cert 99 35840 1024 :=
  (cat (cat (cat (cat (cat row35840 row35872 rfl) (cat row35904 row35936 rfl) rfl) (cat (cat row35968 row36000 rfl) (cat row36032 row36064 rfl) rfl) rfl) (cat (cat (cat row36096 row36128 rfl) (cat row36160 row36192 rfl) rfl) (cat (cat row36224 row36256 rfl) (cat row36288 row36320 rfl) rfl) rfl) rfl) (cat (cat (cat (cat row36352 row36384 rfl) (cat row36416 row36448 rfl) rfl) (cat (cat row36480 row36512 rfl) (cat row36544 row36576 rfl) rfl) rfl) (cat (cat (cat row36608 row36640 rfl) (cat row36672 row36704 rfl) rfl) (cat (cat row36736 row36768 rfl) (cat row36800 row36832 rfl) rfl) rfl) rfl) rfl)
end SmallCF
