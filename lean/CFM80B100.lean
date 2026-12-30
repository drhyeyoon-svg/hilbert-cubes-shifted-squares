import CFJoin

namespace SmallCF
set_option maxHeartbeats 80000000
set_option maxRecDepth 30000
set_option Elab.async false
private theorem row102400 : Cert 80 102400 32 := ⟨by decide +kernel⟩
private theorem row102432 : Cert 80 102432 32 := ⟨by decide +kernel⟩
private theorem row102464 : Cert 80 102464 32 := ⟨by decide +kernel⟩
private theorem row102496 : Cert 80 102496 32 := ⟨by decide +kernel⟩
private theorem row102528 : Cert 80 102528 32 := ⟨by decide +kernel⟩
private theorem row102560 : Cert 80 102560 32 := ⟨by decide +kernel⟩
private theorem row102592 : Cert 80 102592 32 := ⟨by decide +kernel⟩
private theorem row102624 : Cert 80 102624 32 := ⟨by decide +kernel⟩
private theorem row102656 : Cert 80 102656 32 := ⟨by decide +kernel⟩
private theorem row102688 : Cert 80 102688 32 := ⟨by decide +kernel⟩
private theorem row102720 : Cert 80 102720 32 := ⟨by decide +kernel⟩
private theorem row102752 : Cert 80 102752 32 := ⟨by decide +kernel⟩
private theorem row102784 : Cert 80 102784 32 := ⟨by decide +kernel⟩
private theorem row102816 : Cert 80 102816 32 := ⟨by decide +kernel⟩
private theorem row102848 : Cert 80 102848 32 := ⟨by decide +kernel⟩
private theorem row102880 : Cert 80 102880 32 := ⟨by decide +kernel⟩
private theorem row102912 : Cert 80 102912 32 := ⟨by decide +kernel⟩
private theorem row102944 : Cert 80 102944 32 := ⟨by decide +kernel⟩
private theorem row102976 : Cert 80 102976 32 := ⟨by decide +kernel⟩
private theorem row103008 : Cert 80 103008 32 := ⟨by decide +kernel⟩
private theorem row103040 : Cert 80 103040 32 := ⟨by decide +kernel⟩
private theorem row103072 : Cert 80 103072 32 := ⟨by decide +kernel⟩
private theorem row103104 : Cert 80 103104 32 := ⟨by decide +kernel⟩
private theorem row103136 : Cert 80 103136 32 := ⟨by decide +kernel⟩
private theorem row103168 : Cert 80 103168 32 := ⟨by decide +kernel⟩
private theorem row103200 : Cert 80 103200 32 := ⟨by decide +kernel⟩
private theorem row103232 : Cert 80 103232 32 := ⟨by decide +kernel⟩
private theorem row103264 : Cert 80 103264 32 := ⟨by decide +kernel⟩
private theorem row103296 : Cert 80 103296 32 := ⟨by decide +kernel⟩
private theorem row103328 : Cert 80 103328 31 := ⟨by decide +kernel⟩
theorem blockCFM80B100 : Cert 80 102400 959 :=
  (cat (cat (cat (cat row102400 (cat row102432 row102464 rfl) rfl) (cat (cat row102496 row102528 rfl) (cat row102560 row102592 rfl) rfl) rfl) (cat (cat (cat row102624 row102656 rfl) (cat row102688 row102720 rfl) rfl) (cat (cat row102752 row102784 rfl) (cat row102816 row102848 rfl) rfl) rfl) rfl) (cat (cat (cat row102880 (cat row102912 row102944 rfl) rfl) (cat (cat row102976 row103008 rfl) (cat row103040 row103072 rfl) rfl) rfl) (cat (cat (cat row103104 row103136 rfl) (cat row103168 row103200 rfl) rfl) (cat (cat row103232 row103264 rfl) (cat row103296 row103328 rfl) rfl) rfl) rfl) rfl)
end SmallCF
