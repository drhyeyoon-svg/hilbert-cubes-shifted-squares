import CFJoin

namespace SmallCF
set_option maxHeartbeats 80000000
set_option maxRecDepth 30000
set_option Elab.async false
private theorem row20480 : Cert 80 20480 32 := ⟨by decide +kernel⟩
private theorem row20512 : Cert 80 20512 32 := ⟨by decide +kernel⟩
private theorem row20544 : Cert 80 20544 32 := ⟨by decide +kernel⟩
private theorem row20576 : Cert 80 20576 32 := ⟨by decide +kernel⟩
private theorem row20608 : Cert 80 20608 32 := ⟨by decide +kernel⟩
private theorem row20640 : Cert 80 20640 32 := ⟨by decide +kernel⟩
private theorem row20672 : Cert 80 20672 32 := ⟨by decide +kernel⟩
private theorem row20704 : Cert 80 20704 32 := ⟨by decide +kernel⟩
private theorem row20736 : Cert 80 20736 32 := ⟨by decide +kernel⟩
private theorem row20768 : Cert 80 20768 32 := ⟨by decide +kernel⟩
private theorem row20800 : Cert 80 20800 32 := ⟨by decide +kernel⟩
private theorem row20832 : Cert 80 20832 32 := ⟨by decide +kernel⟩
private theorem row20864 : Cert 80 20864 32 := ⟨by decide +kernel⟩
private theorem row20896 : Cert 80 20896 32 := ⟨by decide +kernel⟩
private theorem row20928 : Cert 80 20928 32 := ⟨by decide +kernel⟩
private theorem row20960 : Cert 80 20960 32 := ⟨by decide +kernel⟩
private theorem row20992 : Cert 80 20992 32 := ⟨by decide +kernel⟩
private theorem row21024 : Cert 80 21024 32 := ⟨by decide +kernel⟩
private theorem row21056 : Cert 80 21056 32 := ⟨by decide +kernel⟩
private theorem row21088 : Cert 80 21088 32 := ⟨by decide +kernel⟩
private theorem row21120 : Cert 80 21120 32 := ⟨by decide +kernel⟩
private theorem row21152 : Cert 80 21152 32 := ⟨by decide +kernel⟩
private theorem row21184 : Cert 80 21184 32 := ⟨by decide +kernel⟩
private theorem row21216 : Cert 80 21216 32 := ⟨by decide +kernel⟩
private theorem row21248 : Cert 80 21248 32 := ⟨by decide +kernel⟩
private theorem row21280 : Cert 80 21280 32 := ⟨by decide +kernel⟩
private theorem row21312 : Cert 80 21312 32 := ⟨by decide +kernel⟩
private theorem row21344 : Cert 80 21344 32 := ⟨by decide +kernel⟩
private theorem row21376 : Cert 80 21376 32 := ⟨by decide +kernel⟩
private theorem row21408 : Cert 80 21408 32 := ⟨by decide +kernel⟩
private theorem row21440 : Cert 80 21440 32 := ⟨by decide +kernel⟩
private theorem row21472 : Cert 80 21472 32 := ⟨by decide +kernel⟩
theorem blockCFM80B20 : Cert 80 20480 1024 :=
  (cat (cat (cat (cat (cat row20480 row20512 rfl) (cat row20544 row20576 rfl) rfl) (cat (cat row20608 row20640 rfl) (cat row20672 row20704 rfl) rfl) rfl) (cat (cat (cat row20736 row20768 rfl) (cat row20800 row20832 rfl) rfl) (cat (cat row20864 row20896 rfl) (cat row20928 row20960 rfl) rfl) rfl) rfl) (cat (cat (cat (cat row20992 row21024 rfl) (cat row21056 row21088 rfl) rfl) (cat (cat row21120 row21152 rfl) (cat row21184 row21216 rfl) rfl) rfl) (cat (cat (cat row21248 row21280 rfl) (cat row21312 row21344 rfl) rfl) (cat (cat row21376 row21408 rfl) (cat row21440 row21472 rfl) rfl) rfl) rfl) rfl)
end SmallCF
