import CFJoin

namespace SmallCF
set_option maxHeartbeats 80000000
set_option maxRecDepth 30000
set_option Elab.async false
private theorem row6144 : Cert 99 6144 32 := ⟨by decide +kernel⟩
private theorem row6176 : Cert 99 6176 32 := ⟨by decide +kernel⟩
private theorem row6208 : Cert 99 6208 32 := ⟨by decide +kernel⟩
private theorem row6240 : Cert 99 6240 32 := ⟨by decide +kernel⟩
private theorem row6272 : Cert 99 6272 32 := ⟨by decide +kernel⟩
private theorem row6304 : Cert 99 6304 32 := ⟨by decide +kernel⟩
private theorem row6336 : Cert 99 6336 32 := ⟨by decide +kernel⟩
private theorem row6368 : Cert 99 6368 32 := ⟨by decide +kernel⟩
private theorem row6400 : Cert 99 6400 32 := ⟨by decide +kernel⟩
private theorem row6432 : Cert 99 6432 32 := ⟨by decide +kernel⟩
private theorem row6464 : Cert 99 6464 32 := ⟨by decide +kernel⟩
private theorem row6496 : Cert 99 6496 32 := ⟨by decide +kernel⟩
private theorem row6528 : Cert 99 6528 32 := ⟨by decide +kernel⟩
private theorem row6560 : Cert 99 6560 32 := ⟨by decide +kernel⟩
private theorem row6592 : Cert 99 6592 32 := ⟨by decide +kernel⟩
private theorem row6624 : Cert 99 6624 32 := ⟨by decide +kernel⟩
private theorem row6656 : Cert 99 6656 32 := ⟨by decide +kernel⟩
private theorem row6688 : Cert 99 6688 32 := ⟨by decide +kernel⟩
private theorem row6720 : Cert 99 6720 32 := ⟨by decide +kernel⟩
private theorem row6752 : Cert 99 6752 32 := ⟨by decide +kernel⟩
private theorem row6784 : Cert 99 6784 32 := ⟨by decide +kernel⟩
private theorem row6816 : Cert 99 6816 32 := ⟨by decide +kernel⟩
private theorem row6848 : Cert 99 6848 32 := ⟨by decide +kernel⟩
private theorem row6880 : Cert 99 6880 32 := ⟨by decide +kernel⟩
private theorem row6912 : Cert 99 6912 32 := ⟨by decide +kernel⟩
private theorem row6944 : Cert 99 6944 32 := ⟨by decide +kernel⟩
private theorem row6976 : Cert 99 6976 32 := ⟨by decide +kernel⟩
private theorem row7008 : Cert 99 7008 32 := ⟨by decide +kernel⟩
private theorem row7040 : Cert 99 7040 32 := ⟨by decide +kernel⟩
private theorem row7072 : Cert 99 7072 32 := ⟨by decide +kernel⟩
private theorem row7104 : Cert 99 7104 32 := ⟨by decide +kernel⟩
private theorem row7136 : Cert 99 7136 32 := ⟨by decide +kernel⟩
theorem blockCFM99B6 : Cert 99 6144 1024 :=
  (cat (cat (cat (cat (cat row6144 row6176 rfl) (cat row6208 row6240 rfl) rfl) (cat (cat row6272 row6304 rfl) (cat row6336 row6368 rfl) rfl) rfl) (cat (cat (cat row6400 row6432 rfl) (cat row6464 row6496 rfl) rfl) (cat (cat row6528 row6560 rfl) (cat row6592 row6624 rfl) rfl) rfl) rfl) (cat (cat (cat (cat row6656 row6688 rfl) (cat row6720 row6752 rfl) rfl) (cat (cat row6784 row6816 rfl) (cat row6848 row6880 rfl) rfl) rfl) (cat (cat (cat row6912 row6944 rfl) (cat row6976 row7008 rfl) rfl) (cat (cat row7040 row7072 rfl) (cat row7104 row7136 rfl) rfl) rfl) rfl) rfl)
end SmallCF
