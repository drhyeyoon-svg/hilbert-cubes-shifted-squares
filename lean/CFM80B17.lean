import CFJoin

namespace SmallCF
set_option maxHeartbeats 80000000
set_option maxRecDepth 30000
set_option Elab.async false
private theorem row17408 : Cert 80 17408 32 := ⟨by decide +kernel⟩
private theorem row17440 : Cert 80 17440 32 := ⟨by decide +kernel⟩
private theorem row17472 : Cert 80 17472 32 := ⟨by decide +kernel⟩
private theorem row17504 : Cert 80 17504 32 := ⟨by decide +kernel⟩
private theorem row17536 : Cert 80 17536 32 := ⟨by decide +kernel⟩
private theorem row17568 : Cert 80 17568 32 := ⟨by decide +kernel⟩
private theorem row17600 : Cert 80 17600 32 := ⟨by decide +kernel⟩
private theorem row17632 : Cert 80 17632 32 := ⟨by decide +kernel⟩
private theorem row17664 : Cert 80 17664 32 := ⟨by decide +kernel⟩
private theorem row17696 : Cert 80 17696 32 := ⟨by decide +kernel⟩
private theorem row17728 : Cert 80 17728 32 := ⟨by decide +kernel⟩
private theorem row17760 : Cert 80 17760 32 := ⟨by decide +kernel⟩
private theorem row17792 : Cert 80 17792 32 := ⟨by decide +kernel⟩
private theorem row17824 : Cert 80 17824 32 := ⟨by decide +kernel⟩
private theorem row17856 : Cert 80 17856 32 := ⟨by decide +kernel⟩
private theorem row17888 : Cert 80 17888 32 := ⟨by decide +kernel⟩
private theorem row17920 : Cert 80 17920 32 := ⟨by decide +kernel⟩
private theorem row17952 : Cert 80 17952 32 := ⟨by decide +kernel⟩
private theorem row17984 : Cert 80 17984 32 := ⟨by decide +kernel⟩
private theorem row18016 : Cert 80 18016 32 := ⟨by decide +kernel⟩
private theorem row18048 : Cert 80 18048 32 := ⟨by decide +kernel⟩
private theorem row18080 : Cert 80 18080 32 := ⟨by decide +kernel⟩
private theorem row18112 : Cert 80 18112 32 := ⟨by decide +kernel⟩
private theorem row18144 : Cert 80 18144 32 := ⟨by decide +kernel⟩
private theorem row18176 : Cert 80 18176 32 := ⟨by decide +kernel⟩
private theorem row18208 : Cert 80 18208 32 := ⟨by decide +kernel⟩
private theorem row18240 : Cert 80 18240 32 := ⟨by decide +kernel⟩
private theorem row18272 : Cert 80 18272 32 := ⟨by decide +kernel⟩
private theorem row18304 : Cert 80 18304 32 := ⟨by decide +kernel⟩
private theorem row18336 : Cert 80 18336 32 := ⟨by decide +kernel⟩
private theorem row18368 : Cert 80 18368 32 := ⟨by decide +kernel⟩
private theorem row18400 : Cert 80 18400 32 := ⟨by decide +kernel⟩
theorem blockCFM80B17 : Cert 80 17408 1024 :=
  (cat (cat (cat (cat (cat row17408 row17440 rfl) (cat row17472 row17504 rfl) rfl) (cat (cat row17536 row17568 rfl) (cat row17600 row17632 rfl) rfl) rfl) (cat (cat (cat row17664 row17696 rfl) (cat row17728 row17760 rfl) rfl) (cat (cat row17792 row17824 rfl) (cat row17856 row17888 rfl) rfl) rfl) rfl) (cat (cat (cat (cat row17920 row17952 rfl) (cat row17984 row18016 rfl) rfl) (cat (cat row18048 row18080 rfl) (cat row18112 row18144 rfl) rfl) rfl) (cat (cat (cat row18176 row18208 rfl) (cat row18240 row18272 rfl) rfl) (cat (cat row18304 row18336 rfl) (cat row18368 row18400 rfl) rfl) rfl) rfl) rfl)
end SmallCF
