import CFJoin

namespace SmallCF
set_option maxHeartbeats 80000000
set_option maxRecDepth 30000
set_option Elab.async false
private theorem row67584 : Cert 80 67584 32 := ⟨by decide +kernel⟩
private theorem row67616 : Cert 80 67616 32 := ⟨by decide +kernel⟩
private theorem row67648 : Cert 80 67648 32 := ⟨by decide +kernel⟩
private theorem row67680 : Cert 80 67680 32 := ⟨by decide +kernel⟩
private theorem row67712 : Cert 80 67712 32 := ⟨by decide +kernel⟩
private theorem row67744 : Cert 80 67744 32 := ⟨by decide +kernel⟩
private theorem row67776 : Cert 80 67776 32 := ⟨by decide +kernel⟩
private theorem row67808 : Cert 80 67808 32 := ⟨by decide +kernel⟩
private theorem row67840 : Cert 80 67840 32 := ⟨by decide +kernel⟩
private theorem row67872 : Cert 80 67872 32 := ⟨by decide +kernel⟩
private theorem row67904 : Cert 80 67904 32 := ⟨by decide +kernel⟩
private theorem row67936 : Cert 80 67936 32 := ⟨by decide +kernel⟩
private theorem row67968 : Cert 80 67968 32 := ⟨by decide +kernel⟩
private theorem row68000 : Cert 80 68000 32 := ⟨by decide +kernel⟩
private theorem row68032 : Cert 80 68032 32 := ⟨by decide +kernel⟩
private theorem row68064 : Cert 80 68064 32 := ⟨by decide +kernel⟩
private theorem row68096 : Cert 80 68096 32 := ⟨by decide +kernel⟩
private theorem row68128 : Cert 80 68128 32 := ⟨by decide +kernel⟩
private theorem row68160 : Cert 80 68160 32 := ⟨by decide +kernel⟩
private theorem row68192 : Cert 80 68192 32 := ⟨by decide +kernel⟩
private theorem row68224 : Cert 80 68224 32 := ⟨by decide +kernel⟩
private theorem row68256 : Cert 80 68256 32 := ⟨by decide +kernel⟩
private theorem row68288 : Cert 80 68288 32 := ⟨by decide +kernel⟩
private theorem row68320 : Cert 80 68320 32 := ⟨by decide +kernel⟩
private theorem row68352 : Cert 80 68352 32 := ⟨by decide +kernel⟩
private theorem row68384 : Cert 80 68384 32 := ⟨by decide +kernel⟩
private theorem row68416 : Cert 80 68416 32 := ⟨by decide +kernel⟩
private theorem row68448 : Cert 80 68448 32 := ⟨by decide +kernel⟩
private theorem row68480 : Cert 80 68480 32 := ⟨by decide +kernel⟩
private theorem row68512 : Cert 80 68512 32 := ⟨by decide +kernel⟩
private theorem row68544 : Cert 80 68544 32 := ⟨by decide +kernel⟩
private theorem row68576 : Cert 80 68576 32 := ⟨by decide +kernel⟩
theorem blockCFM80B66 : Cert 80 67584 1024 :=
  (cat (cat (cat (cat (cat row67584 row67616 rfl) (cat row67648 row67680 rfl) rfl) (cat (cat row67712 row67744 rfl) (cat row67776 row67808 rfl) rfl) rfl) (cat (cat (cat row67840 row67872 rfl) (cat row67904 row67936 rfl) rfl) (cat (cat row67968 row68000 rfl) (cat row68032 row68064 rfl) rfl) rfl) rfl) (cat (cat (cat (cat row68096 row68128 rfl) (cat row68160 row68192 rfl) rfl) (cat (cat row68224 row68256 rfl) (cat row68288 row68320 rfl) rfl) rfl) (cat (cat (cat row68352 row68384 rfl) (cat row68416 row68448 rfl) rfl) (cat (cat row68480 row68512 rfl) (cat row68544 row68576 rfl) rfl) rfl) rfl) rfl)
end SmallCF
