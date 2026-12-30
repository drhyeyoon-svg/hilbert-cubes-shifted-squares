import CFJoin

namespace SmallCF
set_option maxHeartbeats 80000000
set_option maxRecDepth 30000
set_option Elab.async false
private theorem row26624 : Cert 99 26624 32 := ⟨by decide +kernel⟩
private theorem row26656 : Cert 99 26656 32 := ⟨by decide +kernel⟩
private theorem row26688 : Cert 99 26688 32 := ⟨by decide +kernel⟩
private theorem row26720 : Cert 99 26720 32 := ⟨by decide +kernel⟩
private theorem row26752 : Cert 99 26752 32 := ⟨by decide +kernel⟩
private theorem row26784 : Cert 99 26784 32 := ⟨by decide +kernel⟩
private theorem row26816 : Cert 99 26816 32 := ⟨by decide +kernel⟩
private theorem row26848 : Cert 99 26848 32 := ⟨by decide +kernel⟩
private theorem row26880 : Cert 99 26880 32 := ⟨by decide +kernel⟩
private theorem row26912 : Cert 99 26912 32 := ⟨by decide +kernel⟩
private theorem row26944 : Cert 99 26944 32 := ⟨by decide +kernel⟩
private theorem row26976 : Cert 99 26976 32 := ⟨by decide +kernel⟩
private theorem row27008 : Cert 99 27008 32 := ⟨by decide +kernel⟩
private theorem row27040 : Cert 99 27040 32 := ⟨by decide +kernel⟩
private theorem row27072 : Cert 99 27072 32 := ⟨by decide +kernel⟩
private theorem row27104 : Cert 99 27104 32 := ⟨by decide +kernel⟩
private theorem row27136 : Cert 99 27136 32 := ⟨by decide +kernel⟩
private theorem row27168 : Cert 99 27168 32 := ⟨by decide +kernel⟩
private theorem row27200 : Cert 99 27200 32 := ⟨by decide +kernel⟩
private theorem row27232 : Cert 99 27232 32 := ⟨by decide +kernel⟩
private theorem row27264 : Cert 99 27264 32 := ⟨by decide +kernel⟩
private theorem row27296 : Cert 99 27296 32 := ⟨by decide +kernel⟩
private theorem row27328 : Cert 99 27328 32 := ⟨by decide +kernel⟩
private theorem row27360 : Cert 99 27360 32 := ⟨by decide +kernel⟩
private theorem row27392 : Cert 99 27392 32 := ⟨by decide +kernel⟩
private theorem row27424 : Cert 99 27424 32 := ⟨by decide +kernel⟩
private theorem row27456 : Cert 99 27456 32 := ⟨by decide +kernel⟩
private theorem row27488 : Cert 99 27488 32 := ⟨by decide +kernel⟩
private theorem row27520 : Cert 99 27520 32 := ⟨by decide +kernel⟩
private theorem row27552 : Cert 99 27552 32 := ⟨by decide +kernel⟩
private theorem row27584 : Cert 99 27584 32 := ⟨by decide +kernel⟩
private theorem row27616 : Cert 99 27616 32 := ⟨by decide +kernel⟩
theorem blockCFM99B26 : Cert 99 26624 1024 :=
  (cat (cat (cat (cat (cat row26624 row26656 rfl) (cat row26688 row26720 rfl) rfl) (cat (cat row26752 row26784 rfl) (cat row26816 row26848 rfl) rfl) rfl) (cat (cat (cat row26880 row26912 rfl) (cat row26944 row26976 rfl) rfl) (cat (cat row27008 row27040 rfl) (cat row27072 row27104 rfl) rfl) rfl) rfl) (cat (cat (cat (cat row27136 row27168 rfl) (cat row27200 row27232 rfl) rfl) (cat (cat row27264 row27296 rfl) (cat row27328 row27360 rfl) rfl) rfl) (cat (cat (cat row27392 row27424 rfl) (cat row27456 row27488 rfl) rfl) (cat (cat row27520 row27552 rfl) (cat row27584 row27616 rfl) rfl) rfl) rfl) rfl)
end SmallCF
