import CFJoin

namespace SmallCF
set_option maxHeartbeats 80000000
set_option maxRecDepth 30000
set_option Elab.async false
private theorem row49152 : Cert 80 49152 32 := ⟨by decide +kernel⟩
private theorem row49184 : Cert 80 49184 32 := ⟨by decide +kernel⟩
private theorem row49216 : Cert 80 49216 32 := ⟨by decide +kernel⟩
private theorem row49248 : Cert 80 49248 32 := ⟨by decide +kernel⟩
private theorem row49280 : Cert 80 49280 32 := ⟨by decide +kernel⟩
private theorem row49312 : Cert 80 49312 32 := ⟨by decide +kernel⟩
private theorem row49344 : Cert 80 49344 32 := ⟨by decide +kernel⟩
private theorem row49376 : Cert 80 49376 32 := ⟨by decide +kernel⟩
private theorem row49408 : Cert 80 49408 32 := ⟨by decide +kernel⟩
private theorem row49440 : Cert 80 49440 32 := ⟨by decide +kernel⟩
private theorem row49472 : Cert 80 49472 32 := ⟨by decide +kernel⟩
private theorem row49504 : Cert 80 49504 32 := ⟨by decide +kernel⟩
private theorem row49536 : Cert 80 49536 32 := ⟨by decide +kernel⟩
private theorem row49568 : Cert 80 49568 32 := ⟨by decide +kernel⟩
private theorem row49600 : Cert 80 49600 32 := ⟨by decide +kernel⟩
private theorem row49632 : Cert 80 49632 32 := ⟨by decide +kernel⟩
private theorem row49664 : Cert 80 49664 32 := ⟨by decide +kernel⟩
private theorem row49696 : Cert 80 49696 32 := ⟨by decide +kernel⟩
private theorem row49728 : Cert 80 49728 32 := ⟨by decide +kernel⟩
private theorem row49760 : Cert 80 49760 32 := ⟨by decide +kernel⟩
private theorem row49792 : Cert 80 49792 32 := ⟨by decide +kernel⟩
private theorem row49824 : Cert 80 49824 32 := ⟨by decide +kernel⟩
private theorem row49856 : Cert 80 49856 32 := ⟨by decide +kernel⟩
private theorem row49888 : Cert 80 49888 32 := ⟨by decide +kernel⟩
private theorem row49920 : Cert 80 49920 32 := ⟨by decide +kernel⟩
private theorem row49952 : Cert 80 49952 32 := ⟨by decide +kernel⟩
private theorem row49984 : Cert 80 49984 32 := ⟨by decide +kernel⟩
private theorem row50016 : Cert 80 50016 32 := ⟨by decide +kernel⟩
private theorem row50048 : Cert 80 50048 32 := ⟨by decide +kernel⟩
private theorem row50080 : Cert 80 50080 32 := ⟨by decide +kernel⟩
private theorem row50112 : Cert 80 50112 32 := ⟨by decide +kernel⟩
private theorem row50144 : Cert 80 50144 32 := ⟨by decide +kernel⟩
theorem blockCFM80B48 : Cert 80 49152 1024 :=
  (cat (cat (cat (cat (cat row49152 row49184 rfl) (cat row49216 row49248 rfl) rfl) (cat (cat row49280 row49312 rfl) (cat row49344 row49376 rfl) rfl) rfl) (cat (cat (cat row49408 row49440 rfl) (cat row49472 row49504 rfl) rfl) (cat (cat row49536 row49568 rfl) (cat row49600 row49632 rfl) rfl) rfl) rfl) (cat (cat (cat (cat row49664 row49696 rfl) (cat row49728 row49760 rfl) rfl) (cat (cat row49792 row49824 rfl) (cat row49856 row49888 rfl) rfl) rfl) (cat (cat (cat row49920 row49952 rfl) (cat row49984 row50016 rfl) rfl) (cat (cat row50048 row50080 rfl) (cat row50112 row50144 rfl) rfl) rfl) rfl) rfl)
end SmallCF
