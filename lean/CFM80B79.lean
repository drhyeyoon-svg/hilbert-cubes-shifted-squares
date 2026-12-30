import CFJoin

namespace SmallCF
set_option maxHeartbeats 80000000
set_option maxRecDepth 30000
set_option Elab.async false
private theorem row80896 : Cert 80 80896 32 := ⟨by decide +kernel⟩
private theorem row80928 : Cert 80 80928 32 := ⟨by decide +kernel⟩
private theorem row80960 : Cert 80 80960 32 := ⟨by decide +kernel⟩
private theorem row80992 : Cert 80 80992 32 := ⟨by decide +kernel⟩
private theorem row81024 : Cert 80 81024 32 := ⟨by decide +kernel⟩
private theorem row81056 : Cert 80 81056 32 := ⟨by decide +kernel⟩
private theorem row81088 : Cert 80 81088 32 := ⟨by decide +kernel⟩
private theorem row81120 : Cert 80 81120 32 := ⟨by decide +kernel⟩
private theorem row81152 : Cert 80 81152 32 := ⟨by decide +kernel⟩
private theorem row81184 : Cert 80 81184 32 := ⟨by decide +kernel⟩
private theorem row81216 : Cert 80 81216 32 := ⟨by decide +kernel⟩
private theorem row81248 : Cert 80 81248 32 := ⟨by decide +kernel⟩
private theorem row81280 : Cert 80 81280 32 := ⟨by decide +kernel⟩
private theorem row81312 : Cert 80 81312 32 := ⟨by decide +kernel⟩
private theorem row81344 : Cert 80 81344 32 := ⟨by decide +kernel⟩
private theorem row81376 : Cert 80 81376 32 := ⟨by decide +kernel⟩
private theorem row81408 : Cert 80 81408 32 := ⟨by decide +kernel⟩
private theorem row81440 : Cert 80 81440 32 := ⟨by decide +kernel⟩
private theorem row81472 : Cert 80 81472 32 := ⟨by decide +kernel⟩
private theorem row81504 : Cert 80 81504 32 := ⟨by decide +kernel⟩
private theorem row81536 : Cert 80 81536 32 := ⟨by decide +kernel⟩
private theorem row81568 : Cert 80 81568 32 := ⟨by decide +kernel⟩
private theorem row81600 : Cert 80 81600 32 := ⟨by decide +kernel⟩
private theorem row81632 : Cert 80 81632 32 := ⟨by decide +kernel⟩
private theorem row81664 : Cert 80 81664 32 := ⟨by decide +kernel⟩
private theorem row81696 : Cert 80 81696 32 := ⟨by decide +kernel⟩
private theorem row81728 : Cert 80 81728 32 := ⟨by decide +kernel⟩
private theorem row81760 : Cert 80 81760 32 := ⟨by decide +kernel⟩
private theorem row81792 : Cert 80 81792 32 := ⟨by decide +kernel⟩
private theorem row81824 : Cert 80 81824 32 := ⟨by decide +kernel⟩
private theorem row81856 : Cert 80 81856 32 := ⟨by decide +kernel⟩
private theorem row81888 : Cert 80 81888 32 := ⟨by decide +kernel⟩
theorem blockCFM80B79 : Cert 80 80896 1024 :=
  (cat (cat (cat (cat (cat row80896 row80928 rfl) (cat row80960 row80992 rfl) rfl) (cat (cat row81024 row81056 rfl) (cat row81088 row81120 rfl) rfl) rfl) (cat (cat (cat row81152 row81184 rfl) (cat row81216 row81248 rfl) rfl) (cat (cat row81280 row81312 rfl) (cat row81344 row81376 rfl) rfl) rfl) rfl) (cat (cat (cat (cat row81408 row81440 rfl) (cat row81472 row81504 rfl) rfl) (cat (cat row81536 row81568 rfl) (cat row81600 row81632 rfl) rfl) rfl) (cat (cat (cat row81664 row81696 rfl) (cat row81728 row81760 rfl) rfl) (cat (cat row81792 row81824 rfl) (cat row81856 row81888 rfl) rfl) rfl) rfl) rfl)
end SmallCF
