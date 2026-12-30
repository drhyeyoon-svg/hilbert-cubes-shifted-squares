import CFJoin

namespace SmallCF
set_option maxHeartbeats 80000000
set_option maxRecDepth 30000
set_option Elab.async false
private theorem row58368 : Cert 80 58368 32 := ⟨by decide +kernel⟩
private theorem row58400 : Cert 80 58400 32 := ⟨by decide +kernel⟩
private theorem row58432 : Cert 80 58432 32 := ⟨by decide +kernel⟩
private theorem row58464 : Cert 80 58464 32 := ⟨by decide +kernel⟩
private theorem row58496 : Cert 80 58496 32 := ⟨by decide +kernel⟩
private theorem row58528 : Cert 80 58528 32 := ⟨by decide +kernel⟩
private theorem row58560 : Cert 80 58560 32 := ⟨by decide +kernel⟩
private theorem row58592 : Cert 80 58592 32 := ⟨by decide +kernel⟩
private theorem row58624 : Cert 80 58624 32 := ⟨by decide +kernel⟩
private theorem row58656 : Cert 80 58656 32 := ⟨by decide +kernel⟩
private theorem row58688 : Cert 80 58688 32 := ⟨by decide +kernel⟩
private theorem row58720 : Cert 80 58720 32 := ⟨by decide +kernel⟩
private theorem row58752 : Cert 80 58752 32 := ⟨by decide +kernel⟩
private theorem row58784 : Cert 80 58784 32 := ⟨by decide +kernel⟩
private theorem row58816 : Cert 80 58816 32 := ⟨by decide +kernel⟩
private theorem row58848 : Cert 80 58848 32 := ⟨by decide +kernel⟩
private theorem row58880 : Cert 80 58880 32 := ⟨by decide +kernel⟩
private theorem row58912 : Cert 80 58912 32 := ⟨by decide +kernel⟩
private theorem row58944 : Cert 80 58944 32 := ⟨by decide +kernel⟩
private theorem row58976 : Cert 80 58976 32 := ⟨by decide +kernel⟩
private theorem row59008 : Cert 80 59008 32 := ⟨by decide +kernel⟩
private theorem row59040 : Cert 80 59040 32 := ⟨by decide +kernel⟩
private theorem row59072 : Cert 80 59072 32 := ⟨by decide +kernel⟩
private theorem row59104 : Cert 80 59104 32 := ⟨by decide +kernel⟩
private theorem row59136 : Cert 80 59136 32 := ⟨by decide +kernel⟩
private theorem row59168 : Cert 80 59168 32 := ⟨by decide +kernel⟩
private theorem row59200 : Cert 80 59200 32 := ⟨by decide +kernel⟩
private theorem row59232 : Cert 80 59232 32 := ⟨by decide +kernel⟩
private theorem row59264 : Cert 80 59264 32 := ⟨by decide +kernel⟩
private theorem row59296 : Cert 80 59296 32 := ⟨by decide +kernel⟩
private theorem row59328 : Cert 80 59328 32 := ⟨by decide +kernel⟩
private theorem row59360 : Cert 80 59360 32 := ⟨by decide +kernel⟩
theorem blockCFM80B57 : Cert 80 58368 1024 :=
  (cat (cat (cat (cat (cat row58368 row58400 rfl) (cat row58432 row58464 rfl) rfl) (cat (cat row58496 row58528 rfl) (cat row58560 row58592 rfl) rfl) rfl) (cat (cat (cat row58624 row58656 rfl) (cat row58688 row58720 rfl) rfl) (cat (cat row58752 row58784 rfl) (cat row58816 row58848 rfl) rfl) rfl) rfl) (cat (cat (cat (cat row58880 row58912 rfl) (cat row58944 row58976 rfl) rfl) (cat (cat row59008 row59040 rfl) (cat row59072 row59104 rfl) rfl) rfl) (cat (cat (cat row59136 row59168 rfl) (cat row59200 row59232 rfl) rfl) (cat (cat row59264 row59296 rfl) (cat row59328 row59360 rfl) rfl) rfl) rfl) rfl)
end SmallCF
