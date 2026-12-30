import CFJoin

namespace SmallCF
set_option maxHeartbeats 80000000
set_option maxRecDepth 30000
set_option Elab.async false
private theorem row65536 : Cert 80 65536 32 := ⟨by decide +kernel⟩
private theorem row65568 : Cert 80 65568 32 := ⟨by decide +kernel⟩
private theorem row65600 : Cert 80 65600 32 := ⟨by decide +kernel⟩
private theorem row65632 : Cert 80 65632 32 := ⟨by decide +kernel⟩
private theorem row65664 : Cert 80 65664 32 := ⟨by decide +kernel⟩
private theorem row65696 : Cert 80 65696 32 := ⟨by decide +kernel⟩
private theorem row65728 : Cert 80 65728 32 := ⟨by decide +kernel⟩
private theorem row65760 : Cert 80 65760 32 := ⟨by decide +kernel⟩
private theorem row65792 : Cert 80 65792 32 := ⟨by decide +kernel⟩
private theorem row65824 : Cert 80 65824 32 := ⟨by decide +kernel⟩
private theorem row65856 : Cert 80 65856 32 := ⟨by decide +kernel⟩
private theorem row65888 : Cert 80 65888 32 := ⟨by decide +kernel⟩
private theorem row65920 : Cert 80 65920 32 := ⟨by decide +kernel⟩
private theorem row65952 : Cert 80 65952 32 := ⟨by decide +kernel⟩
private theorem row65984 : Cert 80 65984 32 := ⟨by decide +kernel⟩
private theorem row66016 : Cert 80 66016 32 := ⟨by decide +kernel⟩
private theorem row66048 : Cert 80 66048 32 := ⟨by decide +kernel⟩
private theorem row66080 : Cert 80 66080 32 := ⟨by decide +kernel⟩
private theorem row66112 : Cert 80 66112 32 := ⟨by decide +kernel⟩
private theorem row66144 : Cert 80 66144 32 := ⟨by decide +kernel⟩
private theorem row66176 : Cert 80 66176 32 := ⟨by decide +kernel⟩
private theorem row66208 : Cert 80 66208 32 := ⟨by decide +kernel⟩
private theorem row66240 : Cert 80 66240 32 := ⟨by decide +kernel⟩
private theorem row66272 : Cert 80 66272 32 := ⟨by decide +kernel⟩
private theorem row66304 : Cert 80 66304 32 := ⟨by decide +kernel⟩
private theorem row66336 : Cert 80 66336 32 := ⟨by decide +kernel⟩
private theorem row66368 : Cert 80 66368 32 := ⟨by decide +kernel⟩
private theorem row66400 : Cert 80 66400 32 := ⟨by decide +kernel⟩
private theorem row66432 : Cert 80 66432 32 := ⟨by decide +kernel⟩
private theorem row66464 : Cert 80 66464 32 := ⟨by decide +kernel⟩
private theorem row66496 : Cert 80 66496 32 := ⟨by decide +kernel⟩
private theorem row66528 : Cert 80 66528 32 := ⟨by decide +kernel⟩
theorem blockCFM80B64 : Cert 80 65536 1024 :=
  (cat (cat (cat (cat (cat row65536 row65568 rfl) (cat row65600 row65632 rfl) rfl) (cat (cat row65664 row65696 rfl) (cat row65728 row65760 rfl) rfl) rfl) (cat (cat (cat row65792 row65824 rfl) (cat row65856 row65888 rfl) rfl) (cat (cat row65920 row65952 rfl) (cat row65984 row66016 rfl) rfl) rfl) rfl) (cat (cat (cat (cat row66048 row66080 rfl) (cat row66112 row66144 rfl) rfl) (cat (cat row66176 row66208 rfl) (cat row66240 row66272 rfl) rfl) rfl) (cat (cat (cat row66304 row66336 rfl) (cat row66368 row66400 rfl) rfl) (cat (cat row66432 row66464 rfl) (cat row66496 row66528 rfl) rfl) rfl) rfl) rfl)
end SmallCF
