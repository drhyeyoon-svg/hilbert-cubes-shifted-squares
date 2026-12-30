import CFJoin

namespace SmallCF
set_option maxHeartbeats 80000000
set_option maxRecDepth 30000
set_option Elab.async false
private theorem row18432 : Cert 48 18432 32 := ⟨by decide +kernel⟩
private theorem row18464 : Cert 48 18464 32 := ⟨by decide +kernel⟩
private theorem row18496 : Cert 48 18496 32 := ⟨by decide +kernel⟩
private theorem row18528 : Cert 48 18528 32 := ⟨by decide +kernel⟩
private theorem row18560 : Cert 48 18560 32 := ⟨by decide +kernel⟩
private theorem row18592 : Cert 48 18592 32 := ⟨by decide +kernel⟩
private theorem row18624 : Cert 48 18624 32 := ⟨by decide +kernel⟩
private theorem row18656 : Cert 48 18656 32 := ⟨by decide +kernel⟩
private theorem row18688 : Cert 48 18688 32 := ⟨by decide +kernel⟩
private theorem row18720 : Cert 48 18720 32 := ⟨by decide +kernel⟩
private theorem row18752 : Cert 48 18752 32 := ⟨by decide +kernel⟩
private theorem row18784 : Cert 48 18784 32 := ⟨by decide +kernel⟩
private theorem row18816 : Cert 48 18816 32 := ⟨by decide +kernel⟩
private theorem row18848 : Cert 48 18848 32 := ⟨by decide +kernel⟩
private theorem row18880 : Cert 48 18880 32 := ⟨by decide +kernel⟩
private theorem row18912 : Cert 48 18912 32 := ⟨by decide +kernel⟩
private theorem row18944 : Cert 48 18944 32 := ⟨by decide +kernel⟩
private theorem row18976 : Cert 48 18976 32 := ⟨by decide +kernel⟩
private theorem row19008 : Cert 48 19008 32 := ⟨by decide +kernel⟩
private theorem row19040 : Cert 48 19040 32 := ⟨by decide +kernel⟩
private theorem row19072 : Cert 48 19072 32 := ⟨by decide +kernel⟩
private theorem row19104 : Cert 48 19104 32 := ⟨by decide +kernel⟩
private theorem row19136 : Cert 48 19136 32 := ⟨by decide +kernel⟩
private theorem row19168 : Cert 48 19168 32 := ⟨by decide +kernel⟩
private theorem row19200 : Cert 48 19200 32 := ⟨by decide +kernel⟩
private theorem row19232 : Cert 48 19232 32 := ⟨by decide +kernel⟩
private theorem row19264 : Cert 48 19264 32 := ⟨by decide +kernel⟩
private theorem row19296 : Cert 48 19296 32 := ⟨by decide +kernel⟩
private theorem row19328 : Cert 48 19328 32 := ⟨by decide +kernel⟩
private theorem row19360 : Cert 48 19360 32 := ⟨by decide +kernel⟩
private theorem row19392 : Cert 48 19392 32 := ⟨by decide +kernel⟩
private theorem row19424 : Cert 48 19424 32 := ⟨by decide +kernel⟩
theorem blockCFM48B18 : Cert 48 18432 1024 :=
  (cat (cat (cat (cat (cat row18432 row18464 rfl) (cat row18496 row18528 rfl) rfl) (cat (cat row18560 row18592 rfl) (cat row18624 row18656 rfl) rfl) rfl) (cat (cat (cat row18688 row18720 rfl) (cat row18752 row18784 rfl) rfl) (cat (cat row18816 row18848 rfl) (cat row18880 row18912 rfl) rfl) rfl) rfl) (cat (cat (cat (cat row18944 row18976 rfl) (cat row19008 row19040 rfl) rfl) (cat (cat row19072 row19104 rfl) (cat row19136 row19168 rfl) rfl) rfl) (cat (cat (cat row19200 row19232 rfl) (cat row19264 row19296 rfl) rfl) (cat (cat row19328 row19360 rfl) (cat row19392 row19424 rfl) rfl) rfl) rfl) rfl)
end SmallCF
