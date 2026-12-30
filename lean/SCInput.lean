import SCStart

namespace SmallCF
open CubeNatural CubeCongruence CubeNorm SCStart
set_option maxHeartbeats 1400000

private theorem index {m s : Nat} (ps : 0 < s) (hu : s ≤ cap m)
    (hd : m%2=1 → 4 ∣ s) :
    ∃ i : Nat, i < size m ∧ (if m%2 == 1 then 4*(i+1) else i+1)=s := by
  have hsize : size m=cap m/(if m%2==1 then 4 else 1) := by
    unfold size cap
    simp only [beq_iff_eq]
  rw [hsize]
  by_cases h : m%2=1
  · have ht := hd h
    simp only [h, beq_self_eq_true, ↓reduceIte]
    exact ⟨s/4-1,by omega,by omega⟩
  simp only [beq_iff_eq,h,↓reduceIte]
  exact ⟨s-1,by omega,by omega⟩

private theorem pack {m p s n : Nat} {b T : Int} (ps : 0 < s) (hu : s ≤ cap m)
    (hd : m%2=1 → 4 ∣ s) (he : s+n=16*m^3)
    (h : Start m n s (scale m) (n-m*adjust m p) p b T) : Input m := by
  obtain ⟨i,hi,hi'⟩ := index ps hu hd
  refine ⟨i,hi,?_⟩
  have hmod : p%m=n%m := h.2.2.2.2.2.1
  refine ⟨p,b,T,?_⟩
  simp only [hi',show 16*m^3-s=n by omega]
  simp only [beq_iff_eq]
  by_cases hm3 : m=3
  · subst m
    simp only [↓reduceIte]
    rcases (show p%2=0 ∨ p%2=1 by omega) with h0|h1
    · left
      simpa [scale,adjust,h0] using h
    · right
      simpa [scale,adjust,h1] using h
  by_cases hm8 : m=8
  · subst m
    have hpar : p%2=n%2 := by omega
    simpa [scale,adjust,hpar] using h
  simpa [scale,adjust,hm3,hm8] using h

private theorem bring {m p : Nat} {x y b : Int}
    (hs : SmallBase m) (hp : 100000 < p) (hp' : p < 10^120)
    (pb : 0 < b) (hb : b^2=(m:Int)*p+1) (had : Audit.test m p = false)
    (hn : x^2-(p:Int)*y^2= -(((p:Int)-1)^3))
    (hl : 0 < L m p b x)
    (ps : 0 < 16*(m:Int)^3-N m p b x)
    (hu : 16*(m:Int)^3-N m p b x < 16*(m:Int)^2+12*m)
    (ht : (m:Int)=3 → 16*(m:Int)^3-N m p b x ≤ 168) : Input m := by
  let s := (16*(m:Int)^3-N m p b x).toNat
  let n := 16*m^3-s
  have hs' : (s:Int)=16*(m:Int)^3-N m p b x := Int.toNat_of_nonneg (Int.le_of_lt ps)
  have hp0 : 0 < s := by omega
  have cap1 : (cap m:Int) ≤ 16*(m:Int)^3 := by
    unfold SmallBase at hs
    rcases hs with e|e|e|e|e|e|e|e|e <;> subst m <;> decide +kernel
  have hc : s ≤ cap m := by
    unfold cap
    split
    · omega
    · have hz : ((m^2 : Nat):Int)=(m:Int)^2 := Int.natCast_pow m 2
      omega
  have he' : ((16*m^3:Nat):Int)=16*(m:Int)^3 := by simp
  have he : n+s=16*m^3 := by unfold n;omega
  have he2 : ((n+s:Nat):Int)=16*(m:Int)^3 := by rw [he,he']
  rw [Int.natCast_add] at he2
  have hn' : (n:Int)=N m p b x := by omega
  have hm : 3 ≤ (m:Int) := by unfold SmallBase at hs;omega
  have hl' := expand hb hn
  rw [←exact_N (by omega) hb hn, ←hn'] at hl'
  have ht' := SCNorm.mod4 hm (by omega) hb hn
  rw [←hn'] at ht'
  have hd : m%2=1 → 4 ∣ s := by
    intro hmod
    have hmo : (m:Int)%4=3 := by unfold SmallBase at hs;omega
    have h := SCNorm.odd hm (by omega) hb hn hmo
    rw [←hs'] at h
    omega
  obtain ⟨T,hT⟩ := SCStart.start hs hp hp' pb hb had hl hl' ht' hp0 hc he
  exact pack hp0 hc hd (by omega) hT

/-- Every hypothetical small cube produces an admissible initial conic.
The upper bound for p is obtained inside this proof by the odd resultant. -/
theorem input {m p q r : Nat} (hs : SmallBase m) (hp : 100000 < p) (hpq : p < q) (hqr : q < r)
    (hc : Cube m p q r) : Input m := by
  have hm : 3 ≤ m := by unfold SmallBase at hs;omega
  have hm' : m ≤ 100 := by unfold SmallBase at hs;omega
  have had := Audit.cubeFailsTest (by omega) (by omega) hpq hqr hc
  have hp' := (SmallUpper.from_cube hs (by omega) hpq hqr hc).2.1
  obtain ⟨_,bm,cm,dm,em,fm,gm,hhm⟩ := hc
  obtain ⟨b,pb,hb⟩ := SmallUpper.root bm
  obtain ⟨c,pc,hc⟩ := SmallUpper.root cm
  obtain ⟨d,pd,hd⟩ := SmallUpper.root dm
  obtain ⟨e,pe,he⟩ := SmallUpper.root em
  obtain ⟨f,pf,hf⟩ := SmallUpper.root fm
  obtain ⟨g,pg,hg⟩ := SmallUpper.root gm
  obtain ⟨h,ph,hh⟩ := SmallUpper.root hhm
  simp only [Int.natCast_mul] at hb hc hd he hf hg hh
  obtain ⟨hw,hup⟩ := CubeWide.sharp (m:=m) (p:=p) (q:=q) (r:=r)
    (by omega) (by omega) (by omega) (by omega) pb pc pd pe pf pg ph hb hc hd he hf hg hh
  have hn := norm hc hd he hf hg hh
  obtain ⟨hl,ps,hu,ht⟩ := SCNorm.n_bounds (by omega) (by omega) (show (p:Int) < r by omega)
    pb hb hn hw hup
  exact bring hs hp hp' pb hb had hn hl ps hu ht

#print axioms input
end SmallCF
