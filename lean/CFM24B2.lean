import CFJoin

namespace SmallCF
set_option maxHeartbeats 80000000
set_option maxRecDepth 30000
set_option Elab.async false
private theorem row2048 : Cert 24 2048 32 := ⟨by decide +kernel⟩
private theorem row2080 : Cert 24 2080 32 := ⟨by decide +kernel⟩
private theorem row2112 : Cert 24 2112 32 := ⟨by decide +kernel⟩
private theorem row2144 : Cert 24 2144 32 := ⟨by decide +kernel⟩
private theorem row2176 : Cert 24 2176 32 := ⟨by decide +kernel⟩
private theorem row2208 : Cert 24 2208 32 := ⟨by decide +kernel⟩
private theorem row2240 : Cert 24 2240 32 := ⟨by decide +kernel⟩
private theorem row2272 : Cert 24 2272 32 := ⟨by decide +kernel⟩
private theorem row2304 : Cert 24 2304 32 := ⟨by decide +kernel⟩
private theorem row2336 : Cert 24 2336 32 := ⟨by decide +kernel⟩
private theorem row2368 : Cert 24 2368 32 := ⟨by decide +kernel⟩
private theorem row2400 : Cert 24 2400 32 := ⟨by decide +kernel⟩
private theorem row2432 : Cert 24 2432 32 := ⟨by decide +kernel⟩
private theorem row2464 : Cert 24 2464 32 := ⟨by decide +kernel⟩
private theorem row2496 : Cert 24 2496 32 := ⟨by decide +kernel⟩
private theorem row2528 : Cert 24 2528 32 := ⟨by decide +kernel⟩
private theorem row2560 : Cert 24 2560 32 := ⟨by decide +kernel⟩
private theorem row2592 : Cert 24 2592 32 := ⟨by decide +kernel⟩
private theorem row2624 : Cert 24 2624 32 := ⟨by decide +kernel⟩
private theorem row2656 : Cert 24 2656 32 := ⟨by decide +kernel⟩
private theorem row2688 : Cert 24 2688 32 := ⟨by decide +kernel⟩
private theorem row2720 : Cert 24 2720 32 := ⟨by decide +kernel⟩
private theorem row2752 : Cert 24 2752 32 := ⟨by decide +kernel⟩
private theorem row2784 : Cert 24 2784 32 := ⟨by decide +kernel⟩
private theorem row2816 : Cert 24 2816 32 := ⟨by decide +kernel⟩
private theorem row2848 : Cert 24 2848 32 := ⟨by decide +kernel⟩
private theorem row2880 : Cert 24 2880 32 := ⟨by decide +kernel⟩
private theorem row2912 : Cert 24 2912 32 := ⟨by decide +kernel⟩
private theorem row2944 : Cert 24 2944 32 := ⟨by decide +kernel⟩
private theorem row2976 : Cert 24 2976 32 := ⟨by decide +kernel⟩
private theorem row3008 : Cert 24 3008 32 := ⟨by decide +kernel⟩
private theorem row3040 : Cert 24 3040 32 := ⟨by decide +kernel⟩
theorem blockCFM24B2 : Cert 24 2048 1024 :=
  (cat (cat (cat (cat (cat row2048 row2080 rfl) (cat row2112 row2144 rfl) rfl) (cat (cat row2176 row2208 rfl) (cat row2240 row2272 rfl) rfl) rfl) (cat (cat (cat row2304 row2336 rfl) (cat row2368 row2400 rfl) rfl) (cat (cat row2432 row2464 rfl) (cat row2496 row2528 rfl) rfl) rfl) rfl) (cat (cat (cat (cat row2560 row2592 rfl) (cat row2624 row2656 rfl) rfl) (cat (cat row2688 row2720 rfl) (cat row2752 row2784 rfl) rfl) rfl) (cat (cat (cat row2816 row2848 rfl) (cat row2880 row2912 rfl) rfl) (cat (cat row2944 row2976 rfl) (cat row3008 row3040 rfl) rfl) rfl) rfl) rfl)
end SmallCF
