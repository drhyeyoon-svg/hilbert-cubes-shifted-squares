import CFJoin

namespace SmallCF
set_option maxHeartbeats 80000000
set_option maxRecDepth 30000
set_option Elab.async false
private theorem row92160 : Cert 80 92160 32 := ⟨by decide +kernel⟩
private theorem row92192 : Cert 80 92192 32 := ⟨by decide +kernel⟩
private theorem row92224 : Cert 80 92224 32 := ⟨by decide +kernel⟩
private theorem row92256 : Cert 80 92256 32 := ⟨by decide +kernel⟩
private theorem row92288 : Cert 80 92288 32 := ⟨by decide +kernel⟩
private theorem row92320 : Cert 80 92320 32 := ⟨by decide +kernel⟩
private theorem row92352 : Cert 80 92352 32 := ⟨by decide +kernel⟩
private theorem row92384 : Cert 80 92384 32 := ⟨by decide +kernel⟩
private theorem row92416 : Cert 80 92416 32 := ⟨by decide +kernel⟩
private theorem row92448 : Cert 80 92448 32 := ⟨by decide +kernel⟩
private theorem row92480 : Cert 80 92480 32 := ⟨by decide +kernel⟩
private theorem row92512 : Cert 80 92512 32 := ⟨by decide +kernel⟩
private theorem row92544 : Cert 80 92544 32 := ⟨by decide +kernel⟩
private theorem row92576 : Cert 80 92576 32 := ⟨by decide +kernel⟩
private theorem row92608 : Cert 80 92608 32 := ⟨by decide +kernel⟩
private theorem row92640 : Cert 80 92640 32 := ⟨by decide +kernel⟩
private theorem row92672 : Cert 80 92672 32 := ⟨by decide +kernel⟩
private theorem row92704 : Cert 80 92704 32 := ⟨by decide +kernel⟩
private theorem row92736 : Cert 80 92736 32 := ⟨by decide +kernel⟩
private theorem row92768 : Cert 80 92768 32 := ⟨by decide +kernel⟩
private theorem row92800 : Cert 80 92800 32 := ⟨by decide +kernel⟩
private theorem row92832 : Cert 80 92832 32 := ⟨by decide +kernel⟩
private theorem row92864 : Cert 80 92864 32 := ⟨by decide +kernel⟩
private theorem row92896 : Cert 80 92896 32 := ⟨by decide +kernel⟩
private theorem row92928 : Cert 80 92928 32 := ⟨by decide +kernel⟩
private theorem row92960 : Cert 80 92960 32 := ⟨by decide +kernel⟩
private theorem row92992 : Cert 80 92992 32 := ⟨by decide +kernel⟩
private theorem row93024 : Cert 80 93024 32 := ⟨by decide +kernel⟩
private theorem row93056 : Cert 80 93056 32 := ⟨by decide +kernel⟩
private theorem row93088 : Cert 80 93088 32 := ⟨by decide +kernel⟩
private theorem row93120 : Cert 80 93120 32 := ⟨by decide +kernel⟩
private theorem row93152 : Cert 80 93152 32 := ⟨by decide +kernel⟩
theorem blockCFM80B90 : Cert 80 92160 1024 :=
  (cat (cat (cat (cat (cat row92160 row92192 rfl) (cat row92224 row92256 rfl) rfl) (cat (cat row92288 row92320 rfl) (cat row92352 row92384 rfl) rfl) rfl) (cat (cat (cat row92416 row92448 rfl) (cat row92480 row92512 rfl) rfl) (cat (cat row92544 row92576 rfl) (cat row92608 row92640 rfl) rfl) rfl) rfl) (cat (cat (cat (cat row92672 row92704 rfl) (cat row92736 row92768 rfl) rfl) (cat (cat row92800 row92832 rfl) (cat row92864 row92896 rfl) rfl) rfl) (cat (cat (cat row92928 row92960 rfl) (cat row92992 row93024 rfl) rfl) (cat (cat row93056 row93088 rfl) (cat row93120 row93152 rfl) rfl) rfl) rfl) rfl)
end SmallCF
