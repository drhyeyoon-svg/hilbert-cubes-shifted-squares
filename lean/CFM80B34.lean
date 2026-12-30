import CFJoin

namespace SmallCF
set_option maxHeartbeats 80000000
set_option maxRecDepth 30000
set_option Elab.async false
private theorem row34816 : Cert 80 34816 32 := ⟨by decide +kernel⟩
private theorem row34848 : Cert 80 34848 32 := ⟨by decide +kernel⟩
private theorem row34880 : Cert 80 34880 32 := ⟨by decide +kernel⟩
private theorem row34912 : Cert 80 34912 32 := ⟨by decide +kernel⟩
private theorem row34944 : Cert 80 34944 32 := ⟨by decide +kernel⟩
private theorem row34976 : Cert 80 34976 32 := ⟨by decide +kernel⟩
private theorem row35008 : Cert 80 35008 32 := ⟨by decide +kernel⟩
private theorem row35040 : Cert 80 35040 32 := ⟨by decide +kernel⟩
private theorem row35072 : Cert 80 35072 32 := ⟨by decide +kernel⟩
private theorem row35104 : Cert 80 35104 32 := ⟨by decide +kernel⟩
private theorem row35136 : Cert 80 35136 32 := ⟨by decide +kernel⟩
private theorem row35168 : Cert 80 35168 32 := ⟨by decide +kernel⟩
private theorem row35200 : Cert 80 35200 32 := ⟨by decide +kernel⟩
private theorem row35232 : Cert 80 35232 32 := ⟨by decide +kernel⟩
private theorem row35264 : Cert 80 35264 32 := ⟨by decide +kernel⟩
private theorem row35296 : Cert 80 35296 32 := ⟨by decide +kernel⟩
private theorem row35328 : Cert 80 35328 32 := ⟨by decide +kernel⟩
private theorem row35360 : Cert 80 35360 32 := ⟨by decide +kernel⟩
private theorem row35392 : Cert 80 35392 32 := ⟨by decide +kernel⟩
private theorem row35424 : Cert 80 35424 32 := ⟨by decide +kernel⟩
private theorem row35456 : Cert 80 35456 32 := ⟨by decide +kernel⟩
private theorem row35488 : Cert 80 35488 32 := ⟨by decide +kernel⟩
private theorem row35520 : Cert 80 35520 32 := ⟨by decide +kernel⟩
private theorem row35552 : Cert 80 35552 32 := ⟨by decide +kernel⟩
private theorem row35584 : Cert 80 35584 32 := ⟨by decide +kernel⟩
private theorem row35616 : Cert 80 35616 32 := ⟨by decide +kernel⟩
private theorem row35648 : Cert 80 35648 32 := ⟨by decide +kernel⟩
private theorem row35680 : Cert 80 35680 32 := ⟨by decide +kernel⟩
private theorem row35712 : Cert 80 35712 32 := ⟨by decide +kernel⟩
private theorem row35744 : Cert 80 35744 32 := ⟨by decide +kernel⟩
private theorem row35776 : Cert 80 35776 32 := ⟨by decide +kernel⟩
private theorem row35808 : Cert 80 35808 32 := ⟨by decide +kernel⟩
theorem blockCFM80B34 : Cert 80 34816 1024 :=
  (cat (cat (cat (cat (cat row34816 row34848 rfl) (cat row34880 row34912 rfl) rfl) (cat (cat row34944 row34976 rfl) (cat row35008 row35040 rfl) rfl) rfl) (cat (cat (cat row35072 row35104 rfl) (cat row35136 row35168 rfl) rfl) (cat (cat row35200 row35232 rfl) (cat row35264 row35296 rfl) rfl) rfl) rfl) (cat (cat (cat (cat row35328 row35360 rfl) (cat row35392 row35424 rfl) rfl) (cat (cat row35456 row35488 rfl) (cat row35520 row35552 rfl) rfl) rfl) (cat (cat (cat row35584 row35616 rfl) (cat row35648 row35680 rfl) rfl) (cat (cat row35712 row35744 rfl) (cat row35776 row35808 rfl) rfl) rfl) rfl) rfl)
end SmallCF
