import CertProof
import CubeHeads
import CubeBridge
import SCol0
import SCol1
import SCol2
import SCol3
import SCol4
import SCol7
import SCol8
import SCol9

namespace Cert
open CubeObstruction CubeForms CubeNatural
set_option maxHeartbeats 3000000
set_option maxRecDepth 10000
set_option Elab.async false

theorem zero0 (B : Box) :
    P0 B.p B.q B.r B.a B.b B.c B.d B.e B.f B.g B.h +
      (B.m : Int) * T B.m B.p B.q B.r B.a B.b B.c B.d B.e B.f B.g B.h 0 = 0 := by
  have h := B.checked Col0.ok Col0.finals Col0.price Col0.match_terms
  change eval B.atR headRows0 + _ = 0 at h
  unfold Box.atR at h
  rw [head0] at h
  exact h

theorem zero1 (B : Box) :
    P1 B.p B.q B.r B.a B.b B.c B.d B.e B.f B.g B.h +
      (B.m : Int) * T B.m B.p B.q B.r B.a B.b B.c B.d B.e B.f B.g B.h 1 = 0 := by
  have h := B.checked Col1.ok Col1.finals Col1.price Col1.match_terms
  change eval B.atR headRows1 + _ = 0 at h
  unfold Box.atR at h
  rw [head1] at h
  exact h

theorem zero2 (B : Box) :
    P2 B.p B.q B.r B.a B.b B.c B.d B.e B.f B.g B.h +
      (B.m : Int) * T B.m B.p B.q B.r B.a B.b B.c B.d B.e B.f B.g B.h 2 = 0 := by
  have h := B.checked Col2.ok Col2.finals Col2.price Col2.match_terms
  change eval B.atR headRows2 + _ = 0 at h
  unfold Box.atR at h
  rw [head2] at h
  exact h

theorem zero3 (B : Box) :
    P3 B.p B.q B.r B.a B.b B.c B.d B.e B.f B.g B.h +
      (B.m : Int) * T B.m B.p B.q B.r B.a B.b B.c B.d B.e B.f B.g B.h 3 = 0 := by
  have h := B.checked Col3.ok Col3.finals Col3.price Col3.match_terms
  change eval B.atR headRows3 + _ = 0 at h
  unfold Box.atR at h
  rw [head3] at h
  exact h

theorem zero4 (B : Box) :
    P4 B.p B.q B.r B.a B.b B.c B.d B.e B.f B.g B.h +
      (B.m : Int) * T B.m B.p B.q B.r B.a B.b B.c B.d B.e B.f B.g B.h 4 = 0 := by
  have h := B.checked Col4.ok Col4.finals Col4.price Col4.match_terms
  change eval B.atR headRows4 + _ = 0 at h
  unfold Box.atR at h
  rw [head4] at h
  exact h

theorem zero7 (B : Box) :
    P7 B.p B.q B.r B.a B.b B.c B.d B.e B.f B.g B.h +
      (B.m : Int) * T B.m B.p B.q B.r B.a B.b B.c B.d B.e B.f B.g B.h 5 = 0 := by
  have h := B.checked Col7.ok Col7.finals Col7.price Col7.match_terms
  change eval B.atR headRows7 + _ = 0 at h
  unfold Box.atR at h
  rw [head7] at h
  exact h

theorem zero8 (B : Box) :
    P8 B.p B.q B.r B.a B.b B.c B.d B.e B.f B.g B.h +
      (B.m : Int) * T B.m B.p B.q B.r B.a B.b B.c B.d B.e B.f B.g B.h 6 = 0 := by
  have h := B.checked Col8.ok Col8.finals Col8.price Col8.match_terms
  change eval B.atR headRows8 + _ = 0 at h
  unfold Box.atR at h
  rw [head8] at h
  exact h

theorem zero9 (B : Box) :
    P9 B.p B.q B.r B.a B.b B.c B.d B.e B.f B.g B.h +
      (B.m : Int) * T B.m B.p B.q B.r B.a B.b B.c B.d B.e B.f B.g B.h 7 = 0 := by
  have h := B.checked Col9.ok Col9.finals Col9.price Col9.match_terms
  change eval B.atR headRows9 + _ = 0 at h
  unfold Box.atR at h
  rw [head9] at h
  exact h

theorem analytic : CubeNatural.AnalyticBound := by
  intro m p q r hreg a b c d e f g h pa pb pc pd pe pf pg ph ha hb hc hd he hf hg hh
  let B : Box := ⟨m,p,q,r,a,b,c,d,e,f,g,h,hreg,pa,pb,pc,pd,pe,pf,pg,ph,ha,hb,hc,hd,he,hf,hg,hh⟩
  have center {x : Int} (hx : x=0) : CubeNatural.between x := by
    unfold CubeNatural.between
    omega
  exact ⟨center (zero0 B),
         center (zero1 B),
         center (zero2 B),
         center (zero3 B),
         center (zero4 B),
         center (zero7 B),
         center (zero8 B),
         center (zero9 B)⟩

theorem largeExclusion : CubeNatural.RegionExclusion := CubeNatural.region_of_bounds analytic

#print axioms analytic
#print axioms largeExclusion
end Cert
