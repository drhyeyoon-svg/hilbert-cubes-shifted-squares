import CFJoin

namespace SmallCF
set_option maxHeartbeats 80000000
set_option maxRecDepth 30000
set_option Elab.async false
private theorem row57344 : Cert 80 57344 32 := ⟨by decide +kernel⟩
private theorem row57376 : Cert 80 57376 32 := ⟨by decide +kernel⟩
private theorem row57408 : Cert 80 57408 32 := ⟨by decide +kernel⟩
private theorem row57440 : Cert 80 57440 32 := ⟨by decide +kernel⟩
private theorem row57472 : Cert 80 57472 32 := ⟨by decide +kernel⟩
private theorem row57504 : Cert 80 57504 32 := ⟨by decide +kernel⟩
private theorem row57536 : Cert 80 57536 32 := ⟨by decide +kernel⟩
private theorem row57568 : Cert 80 57568 32 := ⟨by decide +kernel⟩
private theorem row57600 : Cert 80 57600 32 := ⟨by decide +kernel⟩
private theorem row57632 : Cert 80 57632 32 := ⟨by decide +kernel⟩
private theorem row57664 : Cert 80 57664 32 := ⟨by decide +kernel⟩
private theorem row57696 : Cert 80 57696 32 := ⟨by decide +kernel⟩
private theorem row57728 : Cert 80 57728 32 := ⟨by decide +kernel⟩
private theorem row57760 : Cert 80 57760 32 := ⟨by decide +kernel⟩
private theorem row57792 : Cert 80 57792 32 := ⟨by decide +kernel⟩
private theorem row57824 : Cert 80 57824 32 := ⟨by decide +kernel⟩
private theorem row57856 : Cert 80 57856 32 := ⟨by decide +kernel⟩
private theorem row57888 : Cert 80 57888 32 := ⟨by decide +kernel⟩
private theorem row57920 : Cert 80 57920 32 := ⟨by decide +kernel⟩
private theorem row57952 : Cert 80 57952 32 := ⟨by decide +kernel⟩
private theorem row57984 : Cert 80 57984 32 := ⟨by decide +kernel⟩
private theorem row58016 : Cert 80 58016 32 := ⟨by decide +kernel⟩
private theorem row58048 : Cert 80 58048 32 := ⟨by decide +kernel⟩
private theorem row58080 : Cert 80 58080 32 := ⟨by decide +kernel⟩
private theorem row58112 : Cert 80 58112 32 := ⟨by decide +kernel⟩
private theorem row58144 : Cert 80 58144 32 := ⟨by decide +kernel⟩
private theorem row58176 : Cert 80 58176 32 := ⟨by decide +kernel⟩
private theorem row58208 : Cert 80 58208 32 := ⟨by decide +kernel⟩
private theorem row58240 : Cert 80 58240 32 := ⟨by decide +kernel⟩
private theorem row58272 : Cert 80 58272 32 := ⟨by decide +kernel⟩
private theorem row58304 : Cert 80 58304 32 := ⟨by decide +kernel⟩
private theorem row58336 : Cert 80 58336 32 := ⟨by decide +kernel⟩
theorem blockCFM80B56 : Cert 80 57344 1024 :=
  (cat (cat (cat (cat (cat row57344 row57376 rfl) (cat row57408 row57440 rfl) rfl) (cat (cat row57472 row57504 rfl) (cat row57536 row57568 rfl) rfl) rfl) (cat (cat (cat row57600 row57632 rfl) (cat row57664 row57696 rfl) rfl) (cat (cat row57728 row57760 rfl) (cat row57792 row57824 rfl) rfl) rfl) rfl) (cat (cat (cat (cat row57856 row57888 rfl) (cat row57920 row57952 rfl) rfl) (cat (cat row57984 row58016 rfl) (cat row58048 row58080 rfl) rfl) rfl) (cat (cat (cat row58112 row58144 rfl) (cat row58176 row58208 rfl) rfl) (cat (cat row58240 row58272 rfl) (cat row58304 row58336 rfl) rfl) rfl) rfl) rfl)
end SmallCF
