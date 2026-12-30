import CFJoin

namespace SmallCF
set_option maxHeartbeats 80000000
set_option maxRecDepth 30000
set_option Elab.async false
private theorem row21504 : Cert 99 21504 32 := ⟨by decide +kernel⟩
private theorem row21536 : Cert 99 21536 32 := ⟨by decide +kernel⟩
private theorem row21568 : Cert 99 21568 32 := ⟨by decide +kernel⟩
private theorem row21600 : Cert 99 21600 32 := ⟨by decide +kernel⟩
private theorem row21632 : Cert 99 21632 32 := ⟨by decide +kernel⟩
private theorem row21664 : Cert 99 21664 32 := ⟨by decide +kernel⟩
private theorem row21696 : Cert 99 21696 32 := ⟨by decide +kernel⟩
private theorem row21728 : Cert 99 21728 32 := ⟨by decide +kernel⟩
private theorem row21760 : Cert 99 21760 32 := ⟨by decide +kernel⟩
private theorem row21792 : Cert 99 21792 32 := ⟨by decide +kernel⟩
private theorem row21824 : Cert 99 21824 32 := ⟨by decide +kernel⟩
private theorem row21856 : Cert 99 21856 32 := ⟨by decide +kernel⟩
private theorem row21888 : Cert 99 21888 32 := ⟨by decide +kernel⟩
private theorem row21920 : Cert 99 21920 32 := ⟨by decide +kernel⟩
private theorem row21952 : Cert 99 21952 32 := ⟨by decide +kernel⟩
private theorem row21984 : Cert 99 21984 32 := ⟨by decide +kernel⟩
private theorem row22016 : Cert 99 22016 32 := ⟨by decide +kernel⟩
private theorem row22048 : Cert 99 22048 32 := ⟨by decide +kernel⟩
private theorem row22080 : Cert 99 22080 32 := ⟨by decide +kernel⟩
private theorem row22112 : Cert 99 22112 32 := ⟨by decide +kernel⟩
private theorem row22144 : Cert 99 22144 32 := ⟨by decide +kernel⟩
private theorem row22176 : Cert 99 22176 32 := ⟨by decide +kernel⟩
private theorem row22208 : Cert 99 22208 32 := ⟨by decide +kernel⟩
private theorem row22240 : Cert 99 22240 32 := ⟨by decide +kernel⟩
private theorem row22272 : Cert 99 22272 32 := ⟨by decide +kernel⟩
private theorem row22304 : Cert 99 22304 32 := ⟨by decide +kernel⟩
private theorem row22336 : Cert 99 22336 32 := ⟨by decide +kernel⟩
private theorem row22368 : Cert 99 22368 32 := ⟨by decide +kernel⟩
private theorem row22400 : Cert 99 22400 32 := ⟨by decide +kernel⟩
private theorem row22432 : Cert 99 22432 32 := ⟨by decide +kernel⟩
private theorem row22464 : Cert 99 22464 32 := ⟨by decide +kernel⟩
private theorem row22496 : Cert 99 22496 32 := ⟨by decide +kernel⟩
theorem blockCFM99B21 : Cert 99 21504 1024 :=
  (cat (cat (cat (cat (cat row21504 row21536 rfl) (cat row21568 row21600 rfl) rfl) (cat (cat row21632 row21664 rfl) (cat row21696 row21728 rfl) rfl) rfl) (cat (cat (cat row21760 row21792 rfl) (cat row21824 row21856 rfl) rfl) (cat (cat row21888 row21920 rfl) (cat row21952 row21984 rfl) rfl) rfl) rfl) (cat (cat (cat (cat row22016 row22048 rfl) (cat row22080 row22112 rfl) rfl) (cat (cat row22144 row22176 rfl) (cat row22208 row22240 rfl) rfl) rfl) (cat (cat (cat row22272 row22304 rfl) (cat row22336 row22368 rfl) rfl) (cat (cat row22400 row22432 rfl) (cat row22464 row22496 rfl) rfl) rfl) rfl) rfl)
end SmallCF
