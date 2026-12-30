import CFJoin

namespace SmallCF
set_option maxHeartbeats 80000000
set_option maxRecDepth 30000
set_option Elab.async false
private theorem row53248 : Cert 80 53248 32 := ⟨by decide +kernel⟩
private theorem row53280 : Cert 80 53280 32 := ⟨by decide +kernel⟩
private theorem row53312 : Cert 80 53312 32 := ⟨by decide +kernel⟩
private theorem row53344 : Cert 80 53344 32 := ⟨by decide +kernel⟩
private theorem row53376 : Cert 80 53376 32 := ⟨by decide +kernel⟩
private theorem row53408 : Cert 80 53408 32 := ⟨by decide +kernel⟩
private theorem row53440 : Cert 80 53440 32 := ⟨by decide +kernel⟩
private theorem row53472 : Cert 80 53472 32 := ⟨by decide +kernel⟩
private theorem row53504 : Cert 80 53504 32 := ⟨by decide +kernel⟩
private theorem row53536 : Cert 80 53536 32 := ⟨by decide +kernel⟩
private theorem row53568 : Cert 80 53568 32 := ⟨by decide +kernel⟩
private theorem row53600 : Cert 80 53600 32 := ⟨by decide +kernel⟩
private theorem row53632 : Cert 80 53632 32 := ⟨by decide +kernel⟩
private theorem row53664 : Cert 80 53664 32 := ⟨by decide +kernel⟩
private theorem row53696 : Cert 80 53696 32 := ⟨by decide +kernel⟩
private theorem row53728 : Cert 80 53728 32 := ⟨by decide +kernel⟩
private theorem row53760 : Cert 80 53760 32 := ⟨by decide +kernel⟩
private theorem row53792 : Cert 80 53792 32 := ⟨by decide +kernel⟩
private theorem row53824 : Cert 80 53824 32 := ⟨by decide +kernel⟩
private theorem row53856 : Cert 80 53856 32 := ⟨by decide +kernel⟩
private theorem row53888 : Cert 80 53888 32 := ⟨by decide +kernel⟩
private theorem row53920 : Cert 80 53920 32 := ⟨by decide +kernel⟩
private theorem row53952 : Cert 80 53952 32 := ⟨by decide +kernel⟩
private theorem row53984 : Cert 80 53984 32 := ⟨by decide +kernel⟩
private theorem row54016 : Cert 80 54016 32 := ⟨by decide +kernel⟩
private theorem row54048 : Cert 80 54048 32 := ⟨by decide +kernel⟩
private theorem row54080 : Cert 80 54080 32 := ⟨by decide +kernel⟩
private theorem row54112 : Cert 80 54112 32 := ⟨by decide +kernel⟩
private theorem row54144 : Cert 80 54144 32 := ⟨by decide +kernel⟩
private theorem row54176 : Cert 80 54176 32 := ⟨by decide +kernel⟩
private theorem row54208 : Cert 80 54208 32 := ⟨by decide +kernel⟩
private theorem row54240 : Cert 80 54240 32 := ⟨by decide +kernel⟩
theorem blockCFM80B52 : Cert 80 53248 1024 :=
  (cat (cat (cat (cat (cat row53248 row53280 rfl) (cat row53312 row53344 rfl) rfl) (cat (cat row53376 row53408 rfl) (cat row53440 row53472 rfl) rfl) rfl) (cat (cat (cat row53504 row53536 rfl) (cat row53568 row53600 rfl) rfl) (cat (cat row53632 row53664 rfl) (cat row53696 row53728 rfl) rfl) rfl) rfl) (cat (cat (cat (cat row53760 row53792 rfl) (cat row53824 row53856 rfl) rfl) (cat (cat row53888 row53920 rfl) (cat row53952 row53984 rfl) rfl) rfl) (cat (cat (cat row54016 row54048 rfl) (cat row54080 row54112 rfl) rfl) (cat (cat row54144 row54176 rfl) (cat row54208 row54240 rfl) rfl) rfl) rfl) rfl)
end SmallCF
