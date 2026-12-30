import SCNorm
import CFStart

namespace SCStart
open CubeNatural CubeCongruence CubeNorm
set_option maxHeartbeats 1600000

def cap (m : Nat) := if m=3 then 168 else 16*m^2+12*m-1
def scale (m : Nat) := if m=3 ∨ m=8 then 4*m else m
def adjust (m p : Nat) := if m=3 ∨ m=8 then p%2 else 0

private theorem le_root {n k : Nat} (h : k^2 ≤ n) : k ≤ n.sqrt := by
  have t : n < (n.sqrt+1)*(n.sqrt+1) := Nat.lt_succ_sqrt n
  by_cases z : n.sqrt+1 ≤ k
  · have a := Nat.mul_le_mul z z
    rw [Nat.pow_two] at h
    omega
  · omega

private theorem numeric {m : Nat} (hs : SmallBase m) :
    let M := scale m
    let A := M^2*m
    let H := Nat.sqrt (4*(A*(16*m^3-cap m)))
    cap m+m ≤ 16*m^3 ∧ 16*m^3 ≤ 10^8 ∧ 0 < M ∧ 4*A < 3*H ∧ 4*cap m ≤ H := by
  unfold SmallBase at hs
  rcases hs with e|e|e|e|e|e|e|e|e <;> subst m <;> decide +kernel

theorem basic {m n s : Nat} (hs : SmallBase m) (hu : s ≤ cap m) (he : n+s=16*m^3) :
    let M := scale m
    let A := M^2*m
    let H := Nat.sqrt (4*(A*n))
    m ≤ n ∧ n ≤ 10^8 ∧ 0 < M ∧ 4*A < 3*H ∧ 4*s ≤ H := by
  intro M A H
  obtain ⟨h1,h2,h3,h4,h5⟩ := numeric hs
  have hk : 16*m^3-cap m ≤ n := by omega
  have ht := Nat.mul_le_mul_left 4 (Nat.mul_le_mul_left A hk)
  have hz : Nat.sqrt (4*(A*(16*m^3-cap m))) ≤ H := by
    apply le_root
    rw [Nat.pow_two]
    exact Nat.le_trans (Nat.sqrt_le _) ht
  change 4*A < 3*Nat.sqrt (4*(A*(16*m^3-cap m))) at h4
  change 4*cap m ≤ Nat.sqrt (4*(A*(16*m^3-cap m))) at h5
  exact ⟨by omega,by omega,h3,by omega,by omega⟩

theorem parameters {m p n : Nat} {x b : Int}
    (ht : ∃ k : Int, (n:Int)=p+(m:Int)*((p:Int)%2+4*k)) (hmn : m ≤ n) :
    let M := scale m
    let R := n-m*adjust m p
    p%m=n%m ∧ ((M:Int) ∣ L m p b x + (R:Int)*b) := by
  intro M R
  obtain ⟨k,hk⟩ := ht
  constructor
  · apply Int.ofNat_inj.mp
    rw [Int.natCast_emod,Int.natCast_emod,hk,Int.add_mul_emod_self_left]
  have h1 : adjust m p ≤ 1 := by unfold adjust;split <;> omega
  have h2 := Nat.mul_le_mul_left m h1
  have h3 : (R:Int)=(n:Int)-(m:Int)*(adjust m p : Int) := by
    unfold R
    rw [Int.natCast_sub (by omega),Int.natCast_mul]
  rw [h3,hk]
  unfold M scale adjust L
  split
  · rw [Int.natCast_mul,Int.natCast_emod]
    rw [show ((4:Nat):Int)=4 by rfl,show ((2:Nat):Int)=2 by rfl]
    refine ⟨(p:Int)*b-x+k*b,?_⟩
    grind
  · simp only [Int.natCast_zero,Int.mul_zero,Int.sub_zero]
    refine ⟨4*(p:Int)*b-4*x+((p:Int)%2+4*k)*b,?_⟩
    grind

private theorem sizeT {m p b n M R l T : Int}
    (hm : 3 ≤ m) (hm' : m ≤ 100) (hp : 100000 < p) (hp' : p < 10^120)
    (pn : n ≤ 10^8) (pR : 0 ≤ R) (hR : R ≤ n) (pM : 0 < M) (pl : 0 < l) (pb : 0 < b)
    (hb : b^2=m*p+1) (hl : l^2-16*m^2=p*n) (ht : l+R*b=M*T) :
    0 < T ∧ T ≤ 10^70 := by
  have h1 := Int.mul_le_mul_of_nonneg_right hm' (show 0 ≤ p by omega)
  have h2 := SMag.sq (show 0 ≤ m by omega) hm'
  have h3 := Int.mul_le_mul_of_nonneg_left pn (show 0 ≤ p by omega)
  rw [Int.mul_comm p (10^8)] at h3
  have h4 : b ≤ 10^62 := by
    by_cases h : b ≤ 10^62
    · exact h
    have := SMag.sq (show (0:Int) ≤ 10^62 by decide) (show 10^62 ≤ b by omega)
    omega
  have h5 : l ≤ 10^65 := by
    by_cases h : l ≤ 10^65
    · exact h
    have := SMag.sq (show (0:Int) ≤ 10^65 by decide) (show 10^65 ≤ l by omega)
    omega
  have h6 : b ≤ 10^61 := by
    by_cases h : b ≤ 10^61
    · exact h
    have := SMag.sq (show (0:Int) ≤ 10^61+1 by decide) (show 10^61+1 ≤ b by omega)
    omega
  have h7 := Int.mul_le_mul (show R ≤ 10^8 by omega) h6 (by omega) (by omega)
  have h8 := Int.mul_nonneg pR (Int.le_of_lt pb)
  have h9 : 0 < T := Int.pos_of_mul_pos_right (by omega) pM
  have h10 := Int.mul_le_mul_of_nonneg_right (show 1 ≤ M by omega) (Int.le_of_lt h9)
  rw [Int.one_mul] at h10
  omega

private theorem conic {m p b n s M R l T : Int}
    (pm : 0 < m) (pM : 0 < M) (pl : 0 < l)
    (hb : b^2=m*p+1) (hl : l^2-16*m^2=p*n) (ht : l+R*b=M*T) (hs : n+s=16*m^3) :
    0 < (M^2*m)*T-(M*m*R)*b ∧
    ((M^2*m)*T-(M*m*R)*b)^2-(M^2*m*n)*b^2=(M^2*m)*s ∧
    M^2*m ∣ (M*m*R)^2-(M^2*m*n) := by
  have eq : (M^2*m)*T-(M*m*R)*b=M*m*l := by
    rw [show M^2*m*T=M*m*(M*T) by grind, ←ht]
    grind
  rw [eq]
  refine ⟨Int.mul_pos (Int.mul_pos pM pm) pl,?_,⟨m*R^2-n,by grind⟩⟩
  rw [show (M*m*l)^2=M^2*m^2*l^2 by grind,show l^2=p*n+16*m^2 by omega,hb,
    show s=16*m^3-n by omega]
  grind

theorem start {m p n s : Nat} {x b : Int} (hs : SmallBase m)
    (hp : 100000 < p) (hp' : p < 10^120) (pb : 0 < b) (hb : b^2=(m:Int)*p+1)
    (had : Audit.test m p = false)
    (pL : 0 < L m p b x) (hl : (L m p b x)^2-16*(m:Int)^2=(p:Int)*n)
    (ht : ∃ k : Int, (n:Int)=p+(m:Int)*((p:Int)%2+4*k))
    (ps : 0 < s) (hu : s ≤ cap m) (he : n+s=16*m^3) :
    ∃ T : Int, SmallCF.Start m n s (scale m) (n-m*adjust m p) p b T := by
  let M := scale m
  let R := n-m*adjust m p
  have hm : 3 ≤ m := by unfold SmallBase at hs;omega
  have hm' : m ≤ 100 := by unfold SmallBase at hs;omega
  obtain ⟨hmn,hn,pM,ha,hS⟩ := basic hs hu he
  obtain ⟨hpn,T,hT⟩ := parameters (x:=x) (b:=b) ht hmn
  have hR : R ≤ n := Nat.sub_le _ _
  have pM' : 0 < (M:Int) := Int.ofNat_lt.mpr pM
  have hsize := sizeT (n:=n) (R:=R) (by omega) (by omega) (by omega) (by omega)
    (by omega) (by omega) (by omega) pM' pL pb hb hl hT
  have he' : (n:Int)+s=16*(m:Int)^3 := by
    simpa using congrArg (fun x : Nat => (x:Int)) he
  have hcon := conic (s:=s) (R:=R) (by omega) pM' pL hb hl hT he'
  refine ⟨T,pb,hb,hsize.1,hsize.2,hp,hpn,had,?_,?_,?_,?_,ps,ha,hS⟩
  · simpa only [Int.natCast_mul,Int.natCast_pow] using hcon.1
  · simpa only [Int.natCast_mul,Int.natCast_pow] using hcon.2.1
  · simpa only [Int.natCast_mul,Int.natCast_pow] using hcon.2.2
  · exact Nat.mul_pos (Nat.pow_pos pM) (by omega)

#print axioms start
end SCStart
