import CFJoin

namespace SmallCF
set_option maxHeartbeats 80000000
set_option maxRecDepth 30000
set_option Elab.async false
private theorem row52224 : Cert 80 52224 32 := ⟨by decide +kernel⟩
private theorem row52256 : Cert 80 52256 32 := ⟨by decide +kernel⟩
private theorem row52288 : Cert 80 52288 32 := ⟨by decide +kernel⟩
private theorem row52320 : Cert 80 52320 32 := ⟨by decide +kernel⟩
private theorem row52352 : Cert 80 52352 32 := ⟨by decide +kernel⟩
private theorem row52384 : Cert 80 52384 32 := ⟨by decide +kernel⟩
private theorem row52416 : Cert 80 52416 32 := ⟨by decide +kernel⟩
private theorem row52448 : Cert 80 52448 32 := ⟨by decide +kernel⟩
private theorem row52480 : Cert 80 52480 32 := ⟨by decide +kernel⟩
private theorem row52512 : Cert 80 52512 32 := ⟨by decide +kernel⟩
private theorem row52544 : Cert 80 52544 32 := ⟨by decide +kernel⟩
private theorem row52576 : Cert 80 52576 32 := ⟨by decide +kernel⟩
private theorem row52608 : Cert 80 52608 32 := ⟨by decide +kernel⟩
private theorem row52640 : Cert 80 52640 32 := ⟨by decide +kernel⟩
private theorem row52672 : Cert 80 52672 32 := ⟨by decide +kernel⟩
private theorem row52704 : Cert 80 52704 32 := ⟨by decide +kernel⟩
private theorem row52736 : Cert 80 52736 32 := ⟨by decide +kernel⟩
private theorem row52768 : Cert 80 52768 32 := ⟨by decide +kernel⟩
private theorem row52800 : Cert 80 52800 32 := ⟨by decide +kernel⟩
private theorem row52832 : Cert 80 52832 32 := ⟨by decide +kernel⟩
private theorem row52864 : Cert 80 52864 32 := ⟨by decide +kernel⟩
private theorem row52896 : Cert 80 52896 32 := ⟨by decide +kernel⟩
private theorem row52928 : Cert 80 52928 32 := ⟨by decide +kernel⟩
private theorem row52960 : Cert 80 52960 32 := ⟨by decide +kernel⟩
private theorem row52992 : Cert 80 52992 32 := ⟨by decide +kernel⟩
private theorem row53024 : Cert 80 53024 32 := ⟨by decide +kernel⟩
private theorem row53056 : Cert 80 53056 32 := ⟨by decide +kernel⟩
private theorem row53088 : Cert 80 53088 32 := ⟨by decide +kernel⟩
private theorem row53120 : Cert 80 53120 32 := ⟨by decide +kernel⟩
private theorem row53152 : Cert 80 53152 32 := ⟨by decide +kernel⟩
private theorem row53184 : Cert 80 53184 32 := ⟨by decide +kernel⟩
private theorem row53216 : Cert 80 53216 32 := ⟨by decide +kernel⟩
theorem blockCFM80B51 : Cert 80 52224 1024 :=
  (cat (cat (cat (cat (cat row52224 row52256 rfl) (cat row52288 row52320 rfl) rfl) (cat (cat row52352 row52384 rfl) (cat row52416 row52448 rfl) rfl) rfl) (cat (cat (cat row52480 row52512 rfl) (cat row52544 row52576 rfl) rfl) (cat (cat row52608 row52640 rfl) (cat row52672 row52704 rfl) rfl) rfl) rfl) (cat (cat (cat (cat row52736 row52768 rfl) (cat row52800 row52832 rfl) rfl) (cat (cat row52864 row52896 rfl) (cat row52928 row52960 rfl) rfl) rfl) (cat (cat (cat row52992 row53024 rfl) (cat row53056 row53088 rfl) rfl) (cat (cat row53120 row53152 rfl) (cat row53184 row53216 rfl) rfl) rfl) rfl) rfl)
end SmallCF
