import CFJoin

namespace SmallCF
set_option maxHeartbeats 80000000
set_option maxRecDepth 30000
set_option Elab.async false
private theorem row101376 : Cert 80 101376 32 := ⟨by decide +kernel⟩
private theorem row101408 : Cert 80 101408 32 := ⟨by decide +kernel⟩
private theorem row101440 : Cert 80 101440 32 := ⟨by decide +kernel⟩
private theorem row101472 : Cert 80 101472 32 := ⟨by decide +kernel⟩
private theorem row101504 : Cert 80 101504 32 := ⟨by decide +kernel⟩
private theorem row101536 : Cert 80 101536 32 := ⟨by decide +kernel⟩
private theorem row101568 : Cert 80 101568 32 := ⟨by decide +kernel⟩
private theorem row101600 : Cert 80 101600 32 := ⟨by decide +kernel⟩
private theorem row101632 : Cert 80 101632 32 := ⟨by decide +kernel⟩
private theorem row101664 : Cert 80 101664 32 := ⟨by decide +kernel⟩
private theorem row101696 : Cert 80 101696 32 := ⟨by decide +kernel⟩
private theorem row101728 : Cert 80 101728 32 := ⟨by decide +kernel⟩
private theorem row101760 : Cert 80 101760 32 := ⟨by decide +kernel⟩
private theorem row101792 : Cert 80 101792 32 := ⟨by decide +kernel⟩
private theorem row101824 : Cert 80 101824 32 := ⟨by decide +kernel⟩
private theorem row101856 : Cert 80 101856 32 := ⟨by decide +kernel⟩
private theorem row101888 : Cert 80 101888 32 := ⟨by decide +kernel⟩
private theorem row101920 : Cert 80 101920 32 := ⟨by decide +kernel⟩
private theorem row101952 : Cert 80 101952 32 := ⟨by decide +kernel⟩
private theorem row101984 : Cert 80 101984 32 := ⟨by decide +kernel⟩
private theorem row102016 : Cert 80 102016 32 := ⟨by decide +kernel⟩
private theorem row102048 : Cert 80 102048 32 := ⟨by decide +kernel⟩
private theorem row102080 : Cert 80 102080 32 := ⟨by decide +kernel⟩
private theorem row102112 : Cert 80 102112 32 := ⟨by decide +kernel⟩
private theorem row102144 : Cert 80 102144 32 := ⟨by decide +kernel⟩
private theorem row102176 : Cert 80 102176 32 := ⟨by decide +kernel⟩
private theorem row102208 : Cert 80 102208 32 := ⟨by decide +kernel⟩
private theorem row102240 : Cert 80 102240 32 := ⟨by decide +kernel⟩
private theorem row102272 : Cert 80 102272 32 := ⟨by decide +kernel⟩
private theorem row102304 : Cert 80 102304 32 := ⟨by decide +kernel⟩
private theorem row102336 : Cert 80 102336 32 := ⟨by decide +kernel⟩
private theorem row102368 : Cert 80 102368 32 := ⟨by decide +kernel⟩
theorem blockCFM80B99 : Cert 80 101376 1024 :=
  (cat (cat (cat (cat (cat row101376 row101408 rfl) (cat row101440 row101472 rfl) rfl) (cat (cat row101504 row101536 rfl) (cat row101568 row101600 rfl) rfl) rfl) (cat (cat (cat row101632 row101664 rfl) (cat row101696 row101728 rfl) rfl) (cat (cat row101760 row101792 rfl) (cat row101824 row101856 rfl) rfl) rfl) rfl) (cat (cat (cat (cat row101888 row101920 rfl) (cat row101952 row101984 rfl) rfl) (cat (cat row102016 row102048 rfl) (cat row102080 row102112 rfl) rfl) rfl) (cat (cat (cat row102144 row102176 rfl) (cat row102208 row102240 rfl) rfl) (cat (cat row102272 row102304 rfl) (cat row102336 row102368 rfl) rfl) rfl) rfl) rfl)
end SmallCF
