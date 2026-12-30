import CFJoin

namespace SmallCF
set_option maxHeartbeats 80000000
set_option maxRecDepth 30000
set_option Elab.async false
private theorem row2048 : Cert 35 2048 32 := ⟨by decide +kernel⟩
private theorem row2080 : Cert 35 2080 32 := ⟨by decide +kernel⟩
private theorem row2112 : Cert 35 2112 32 := ⟨by decide +kernel⟩
private theorem row2144 : Cert 35 2144 32 := ⟨by decide +kernel⟩
private theorem row2176 : Cert 35 2176 32 := ⟨by decide +kernel⟩
private theorem row2208 : Cert 35 2208 32 := ⟨by decide +kernel⟩
private theorem row2240 : Cert 35 2240 32 := ⟨by decide +kernel⟩
private theorem row2272 : Cert 35 2272 32 := ⟨by decide +kernel⟩
private theorem row2304 : Cert 35 2304 32 := ⟨by decide +kernel⟩
private theorem row2336 : Cert 35 2336 32 := ⟨by decide +kernel⟩
private theorem row2368 : Cert 35 2368 32 := ⟨by decide +kernel⟩
private theorem row2400 : Cert 35 2400 32 := ⟨by decide +kernel⟩
private theorem row2432 : Cert 35 2432 32 := ⟨by decide +kernel⟩
private theorem row2464 : Cert 35 2464 32 := ⟨by decide +kernel⟩
private theorem row2496 : Cert 35 2496 32 := ⟨by decide +kernel⟩
private theorem row2528 : Cert 35 2528 32 := ⟨by decide +kernel⟩
private theorem row2560 : Cert 35 2560 32 := ⟨by decide +kernel⟩
private theorem row2592 : Cert 35 2592 32 := ⟨by decide +kernel⟩
private theorem row2624 : Cert 35 2624 32 := ⟨by decide +kernel⟩
private theorem row2656 : Cert 35 2656 32 := ⟨by decide +kernel⟩
private theorem row2688 : Cert 35 2688 32 := ⟨by decide +kernel⟩
private theorem row2720 : Cert 35 2720 32 := ⟨by decide +kernel⟩
private theorem row2752 : Cert 35 2752 32 := ⟨by decide +kernel⟩
private theorem row2784 : Cert 35 2784 32 := ⟨by decide +kernel⟩
private theorem row2816 : Cert 35 2816 32 := ⟨by decide +kernel⟩
private theorem row2848 : Cert 35 2848 32 := ⟨by decide +kernel⟩
private theorem row2880 : Cert 35 2880 32 := ⟨by decide +kernel⟩
private theorem row2912 : Cert 35 2912 32 := ⟨by decide +kernel⟩
private theorem row2944 : Cert 35 2944 32 := ⟨by decide +kernel⟩
private theorem row2976 : Cert 35 2976 32 := ⟨by decide +kernel⟩
private theorem row3008 : Cert 35 3008 32 := ⟨by decide +kernel⟩
private theorem row3040 : Cert 35 3040 32 := ⟨by decide +kernel⟩
theorem blockCFM35B2 : Cert 35 2048 1024 :=
  (cat (cat (cat (cat (cat row2048 row2080 rfl) (cat row2112 row2144 rfl) rfl) (cat (cat row2176 row2208 rfl) (cat row2240 row2272 rfl) rfl) rfl) (cat (cat (cat row2304 row2336 rfl) (cat row2368 row2400 rfl) rfl) (cat (cat row2432 row2464 rfl) (cat row2496 row2528 rfl) rfl) rfl) rfl) (cat (cat (cat (cat row2560 row2592 rfl) (cat row2624 row2656 rfl) rfl) (cat (cat row2688 row2720 rfl) (cat row2752 row2784 rfl) rfl) rfl) (cat (cat (cat row2816 row2848 rfl) (cat row2880 row2912 rfl) rfl) (cat (cat row2944 row2976 rfl) (cat row3008 row3040 rfl) rfl) rfl) rfl) rfl)
end SmallCF
