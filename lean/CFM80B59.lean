import CFJoin

namespace SmallCF
set_option maxHeartbeats 80000000
set_option maxRecDepth 30000
set_option Elab.async false
private theorem row60416 : Cert 80 60416 32 := ⟨by decide +kernel⟩
private theorem row60448 : Cert 80 60448 32 := ⟨by decide +kernel⟩
private theorem row60480 : Cert 80 60480 32 := ⟨by decide +kernel⟩
private theorem row60512 : Cert 80 60512 32 := ⟨by decide +kernel⟩
private theorem row60544 : Cert 80 60544 32 := ⟨by decide +kernel⟩
private theorem row60576 : Cert 80 60576 32 := ⟨by decide +kernel⟩
private theorem row60608 : Cert 80 60608 32 := ⟨by decide +kernel⟩
private theorem row60640 : Cert 80 60640 32 := ⟨by decide +kernel⟩
private theorem row60672 : Cert 80 60672 32 := ⟨by decide +kernel⟩
private theorem row60704 : Cert 80 60704 32 := ⟨by decide +kernel⟩
private theorem row60736 : Cert 80 60736 32 := ⟨by decide +kernel⟩
private theorem row60768 : Cert 80 60768 32 := ⟨by decide +kernel⟩
private theorem row60800 : Cert 80 60800 32 := ⟨by decide +kernel⟩
private theorem row60832 : Cert 80 60832 32 := ⟨by decide +kernel⟩
private theorem row60864 : Cert 80 60864 32 := ⟨by decide +kernel⟩
private theorem row60896 : Cert 80 60896 32 := ⟨by decide +kernel⟩
private theorem row60928 : Cert 80 60928 32 := ⟨by decide +kernel⟩
private theorem row60960 : Cert 80 60960 32 := ⟨by decide +kernel⟩
private theorem row60992 : Cert 80 60992 32 := ⟨by decide +kernel⟩
private theorem row61024 : Cert 80 61024 32 := ⟨by decide +kernel⟩
private theorem row61056 : Cert 80 61056 32 := ⟨by decide +kernel⟩
private theorem row61088 : Cert 80 61088 32 := ⟨by decide +kernel⟩
private theorem row61120 : Cert 80 61120 32 := ⟨by decide +kernel⟩
private theorem row61152 : Cert 80 61152 32 := ⟨by decide +kernel⟩
private theorem row61184 : Cert 80 61184 32 := ⟨by decide +kernel⟩
private theorem row61216 : Cert 80 61216 32 := ⟨by decide +kernel⟩
private theorem row61248 : Cert 80 61248 32 := ⟨by decide +kernel⟩
private theorem row61280 : Cert 80 61280 32 := ⟨by decide +kernel⟩
private theorem row61312 : Cert 80 61312 32 := ⟨by decide +kernel⟩
private theorem row61344 : Cert 80 61344 32 := ⟨by decide +kernel⟩
private theorem row61376 : Cert 80 61376 32 := ⟨by decide +kernel⟩
private theorem row61408 : Cert 80 61408 32 := ⟨by decide +kernel⟩
theorem blockCFM80B59 : Cert 80 60416 1024 :=
  (cat (cat (cat (cat (cat row60416 row60448 rfl) (cat row60480 row60512 rfl) rfl) (cat (cat row60544 row60576 rfl) (cat row60608 row60640 rfl) rfl) rfl) (cat (cat (cat row60672 row60704 rfl) (cat row60736 row60768 rfl) rfl) (cat (cat row60800 row60832 rfl) (cat row60864 row60896 rfl) rfl) rfl) rfl) (cat (cat (cat (cat row60928 row60960 rfl) (cat row60992 row61024 rfl) rfl) (cat (cat row61056 row61088 rfl) (cat row61120 row61152 rfl) rfl) rfl) (cat (cat (cat row61184 row61216 rfl) (cat row61248 row61280 rfl) rfl) (cat (cat row61312 row61344 rfl) (cat row61376 row61408 rfl) rfl) rfl) rfl) rfl)
end SmallCF
