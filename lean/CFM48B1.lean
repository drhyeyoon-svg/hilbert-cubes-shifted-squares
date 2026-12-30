import CFJoin

namespace SmallCF
set_option maxHeartbeats 80000000
set_option maxRecDepth 30000
set_option Elab.async false
private theorem row1024 : Cert 48 1024 32 := ⟨by decide +kernel⟩
private theorem row1056 : Cert 48 1056 32 := ⟨by decide +kernel⟩
private theorem row1088 : Cert 48 1088 32 := ⟨by decide +kernel⟩
private theorem row1120 : Cert 48 1120 32 := ⟨by decide +kernel⟩
private theorem row1152 : Cert 48 1152 32 := ⟨by decide +kernel⟩
private theorem row1184 : Cert 48 1184 32 := ⟨by decide +kernel⟩
private theorem row1216 : Cert 48 1216 32 := ⟨by decide +kernel⟩
private theorem row1248 : Cert 48 1248 32 := ⟨by decide +kernel⟩
private theorem row1280 : Cert 48 1280 32 := ⟨by decide +kernel⟩
private theorem row1312 : Cert 48 1312 32 := ⟨by decide +kernel⟩
private theorem row1344 : Cert 48 1344 32 := ⟨by decide +kernel⟩
private theorem row1376 : Cert 48 1376 32 := ⟨by decide +kernel⟩
private theorem row1408 : Cert 48 1408 32 := ⟨by decide +kernel⟩
private theorem row1440 : Cert 48 1440 32 := ⟨by decide +kernel⟩
private theorem row1472 : Cert 48 1472 32 := ⟨by decide +kernel⟩
private theorem row1504 : Cert 48 1504 32 := ⟨by decide +kernel⟩
private theorem row1536 : Cert 48 1536 32 := ⟨by decide +kernel⟩
private theorem row1568 : Cert 48 1568 32 := ⟨by decide +kernel⟩
private theorem row1600 : Cert 48 1600 32 := ⟨by decide +kernel⟩
private theorem row1632 : Cert 48 1632 32 := ⟨by decide +kernel⟩
private theorem row1664 : Cert 48 1664 32 := ⟨by decide +kernel⟩
private theorem row1696 : Cert 48 1696 32 := ⟨by decide +kernel⟩
private theorem row1728 : Cert 48 1728 32 := ⟨by decide +kernel⟩
private theorem row1760 : Cert 48 1760 32 := ⟨by decide +kernel⟩
private theorem row1792 : Cert 48 1792 32 := ⟨by decide +kernel⟩
private theorem row1824 : Cert 48 1824 32 := ⟨by decide +kernel⟩
private theorem row1856 : Cert 48 1856 32 := ⟨by decide +kernel⟩
private theorem row1888 : Cert 48 1888 32 := ⟨by decide +kernel⟩
private theorem row1920 : Cert 48 1920 32 := ⟨by decide +kernel⟩
private theorem row1952 : Cert 48 1952 32 := ⟨by decide +kernel⟩
private theorem row1984 : Cert 48 1984 32 := ⟨by decide +kernel⟩
private theorem row2016 : Cert 48 2016 32 := ⟨by decide +kernel⟩
theorem blockCFM48B1 : Cert 48 1024 1024 :=
  (cat (cat (cat (cat (cat row1024 row1056 rfl) (cat row1088 row1120 rfl) rfl) (cat (cat row1152 row1184 rfl) (cat row1216 row1248 rfl) rfl) rfl) (cat (cat (cat row1280 row1312 rfl) (cat row1344 row1376 rfl) rfl) (cat (cat row1408 row1440 rfl) (cat row1472 row1504 rfl) rfl) rfl) rfl) (cat (cat (cat (cat row1536 row1568 rfl) (cat row1600 row1632 rfl) rfl) (cat (cat row1664 row1696 rfl) (cat row1728 row1760 rfl) rfl) rfl) (cat (cat (cat row1792 row1824 rfl) (cat row1856 row1888 rfl) rfl) (cat (cat row1920 row1952 rfl) (cat row1984 row2016 rfl) rfl) rfl) rfl) rfl)
end SmallCF
