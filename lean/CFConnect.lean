import CFProof
import Cube3Range
namespace SmallCF
set_option maxHeartbeats 1600000
variable {m N s M R p : Nat} {b T : Int}

theorem probe_sound (hm : 0 < m) (h : Start m N s M R p b T) :
    probe m N s M R = false := by
  obtain ⟨pb,hb,pt,ht,hp,he,hx,hv,hn,hdiv,ha,hs,haH,hsH⟩ := h
  let A := M^2*m
  let B := M*m*R
  let D := M^2*m*N
  let H := Nat.sqrt (4*D)
  have hlo : (H:Int)^2 ≤ 4*D := by
    have z := Int.ofNat_le.mpr (Nat.sqrt_le (4*D))
    change (↑(H*H):Int) ≤ (↑(4*D):Int) at z
    rw [Int.natCast_mul,Int.natCast_mul,show (H:Int)*H=(H:Int)^2 by grind] at z
    exact z
  have hhi : 4*(D:Int) < ((H:Int)+1)^2 := by
    have z := Int.ofNat_lt.mpr (Nat.lt_succ_sqrt (4*D))
    change (↑(4*D):Int) < (↑((H+1)*(H+1)):Int) at z
    rw [Int.natCast_mul 4 D,Int.natCast_mul (H+1) (H+1),Int.natCast_add H 1,Int.natCast_one,
        show ((H:Int)+1)*((H:Int)+1)=((H:Int)+1)^2 by grind] at z
    exact z
  have hw : Witness m p D s A B (10^70) 0 1 :=
    ⟨T,b,pt,by simpa using ht,pb,by simpa using hb,hv,Or.inl hn⟩
  exact walk_sound hm hp he hx hs hsH hlo hhi 260 ha haH hdiv hw

theorem no_input_of_cert (hm : 0 < m) (hv : Cert m 0 (size m)) : ¬Input m := by
  rintro ⟨i,hi,h⟩
  dsimp only at h
  obtain ⟨p,b,T,j⟩ := h
  have hx := CubeNatural.Audit.covered hv.ok (i:=i) (by omega) (by omega)
  unfold check at hx
  dsimp only at hx
  by_cases eq : (m == 3) = true
  · rw [if_pos eq] at hx j
    rw [Bool.and_eq_true] at hx
    rcases j with h|h
    · have := probe_sound hm h
      exact Bool.false_ne_true (this.symm.trans hx.1)
    · have := probe_sound hm h
      exact Bool.false_ne_true (this.symm.trans hx.2)
  rw [if_neg eq] at hx j
  by_cases eq' : (m == 8) = true
  · rw [if_pos eq'] at hx j
    exact Bool.false_ne_true ((probe_sound hm j).symm.trans hx)
  rw [if_neg eq'] at hx j
  exact Bool.false_ne_true ((probe_sound hm j).symm.trans hx)

#print axioms probe_sound
#print axioms no_input_of_cert
end SmallCF

