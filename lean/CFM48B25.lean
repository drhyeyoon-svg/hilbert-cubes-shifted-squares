import CFJoin

namespace SmallCF
set_option maxHeartbeats 80000000
set_option maxRecDepth 30000
set_option Elab.async false
private theorem row25600 : Cert 48 25600 32 := ⟨by decide +kernel⟩
private theorem row25632 : Cert 48 25632 32 := ⟨by decide +kernel⟩
private theorem row25664 : Cert 48 25664 32 := ⟨by decide +kernel⟩
private theorem row25696 : Cert 48 25696 32 := ⟨by decide +kernel⟩
private theorem row25728 : Cert 48 25728 32 := ⟨by decide +kernel⟩
private theorem row25760 : Cert 48 25760 32 := ⟨by decide +kernel⟩
private theorem row25792 : Cert 48 25792 32 := ⟨by decide +kernel⟩
private theorem row25824 : Cert 48 25824 32 := ⟨by decide +kernel⟩
private theorem row25856 : Cert 48 25856 32 := ⟨by decide +kernel⟩
private theorem row25888 : Cert 48 25888 32 := ⟨by decide +kernel⟩
private theorem row25920 : Cert 48 25920 32 := ⟨by decide +kernel⟩
private theorem row25952 : Cert 48 25952 32 := ⟨by decide +kernel⟩
private theorem row25984 : Cert 48 25984 32 := ⟨by decide +kernel⟩
private theorem row26016 : Cert 48 26016 32 := ⟨by decide +kernel⟩
private theorem row26048 : Cert 48 26048 32 := ⟨by decide +kernel⟩
private theorem row26080 : Cert 48 26080 32 := ⟨by decide +kernel⟩
private theorem row26112 : Cert 48 26112 32 := ⟨by decide +kernel⟩
private theorem row26144 : Cert 48 26144 32 := ⟨by decide +kernel⟩
private theorem row26176 : Cert 48 26176 32 := ⟨by decide +kernel⟩
private theorem row26208 : Cert 48 26208 32 := ⟨by decide +kernel⟩
private theorem row26240 : Cert 48 26240 32 := ⟨by decide +kernel⟩
private theorem row26272 : Cert 48 26272 32 := ⟨by decide +kernel⟩
private theorem row26304 : Cert 48 26304 32 := ⟨by decide +kernel⟩
private theorem row26336 : Cert 48 26336 32 := ⟨by decide +kernel⟩
private theorem row26368 : Cert 48 26368 32 := ⟨by decide +kernel⟩
private theorem row26400 : Cert 48 26400 32 := ⟨by decide +kernel⟩
private theorem row26432 : Cert 48 26432 32 := ⟨by decide +kernel⟩
private theorem row26464 : Cert 48 26464 32 := ⟨by decide +kernel⟩
private theorem row26496 : Cert 48 26496 32 := ⟨by decide +kernel⟩
private theorem row26528 : Cert 48 26528 32 := ⟨by decide +kernel⟩
private theorem row26560 : Cert 48 26560 32 := ⟨by decide +kernel⟩
private theorem row26592 : Cert 48 26592 32 := ⟨by decide +kernel⟩
theorem blockCFM48B25 : Cert 48 25600 1024 :=
  (cat (cat (cat (cat (cat row25600 row25632 rfl) (cat row25664 row25696 rfl) rfl) (cat (cat row25728 row25760 rfl) (cat row25792 row25824 rfl) rfl) rfl) (cat (cat (cat row25856 row25888 rfl) (cat row25920 row25952 rfl) rfl) (cat (cat row25984 row26016 rfl) (cat row26048 row26080 rfl) rfl) rfl) rfl) (cat (cat (cat (cat row26112 row26144 rfl) (cat row26176 row26208 rfl) rfl) (cat (cat row26240 row26272 rfl) (cat row26304 row26336 rfl) rfl) rfl) (cat (cat (cat row26368 row26400 rfl) (cat row26432 row26464 rfl) rfl) (cat (cat row26496 row26528 rfl) (cat row26560 row26592 rfl) rfl) rfl) rfl) rfl)
end SmallCF
