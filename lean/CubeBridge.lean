import Cube3Range
import CubeObstruction
import CubeForms

/-!
This file specifies the analytic estimate proved in CubeAnalytic.
The reduction theorem at the end requires this estimate
and the separate small-base exclusion as explicit arguments.
-/
namespace CubeNatural
open CubeForms CubeObstruction
set_option maxHeartbeats 1500000

def between (z : Int) : Prop := -1 < z ∧ z < 1

/-- The eight certificate bounds in label order 0,1,2,3,4,7,8,9.
The final argument of T is the dense storage slot. -/
def EightSmall (m p q r a b c d e f g h : Int) : Prop :=
  between (P0 p q r a b c d e f g h + m*T m p q r a b c d e f g h 0) ∧
  between (P1 p q r a b c d e f g h + m*T m p q r a b c d e f g h 1) ∧
  between (P2 p q r a b c d e f g h + m*T m p q r a b c d e f g h 2) ∧
  between (P3 p q r a b c d e f g h + m*T m p q r a b c d e f g h 3) ∧
  between (P4 p q r a b c d e f g h + m*T m p q r a b c d e f g h 4) ∧
  between (P7 p q r a b c d e f g h + m*T m p q r a b c d e f g h 5) ∧
  between (P8 p q r a b c d e f g h + m*T m p q r a b c d e f g h 6) ∧
  between (P9 p q r a b c d e f g h + m*T m p q r a b c d e f g h 7)

/-- The bound proved by Cert.analytic in CubeAnalytic.lean. -/
def AnalyticBound : Prop :=
  ∀ m p q r : Nat, Region m p q r →
  ∀ a b c d e f g h : Int,
  0 < a → 0 < b → 0 < c → 0 < d → 0 < e → 0 < f → 0 < g → 0 < h →
  a^2=(m:Int)+1 → b^2=(m:Int)*p+1 → c^2=(m:Int)*q+1 → d^2=(m:Int)*r+1 →
  e^2=(m:Int)*p*q+1 → f^2=(m:Int)*p*r+1 → g^2=(m:Int)*q*r+1 →
  h^2=(m:Int)*p*q*r+1 → EightSmall m p q r a b c d e f g h

private theorem bridgeRoot {n : Nat} (h : step n) : ∃ x : Int, 0 < x ∧ x^2 = (n : Int)+1 := by
  obtain ⟨a,ha⟩ := h
  have hn : a ≠ 0 := by
    intro z
    rw [z] at ha
    simp at ha
  exact ⟨a, by omega, by rw [← Int.natCast_pow,ha]; simp⟩

theorem region_of_bounds (estimate : AnalyticBound) : RegionExclusion := by
  intro m p q r region cube
  obtain ⟨am,bm,cm,dm,em,fm,gm,hm'⟩ := cube
  obtain ⟨a,pa,ha⟩ := bridgeRoot am
  obtain ⟨b,pb,hb⟩ := bridgeRoot bm
  obtain ⟨c,pc,hc⟩ := bridgeRoot cm
  obtain ⟨d,pd,hd⟩ := bridgeRoot dm
  obtain ⟨e,pe,he⟩ := bridgeRoot em
  obtain ⟨f,pf,hf⟩ := bridgeRoot fm
  obtain ⟨g,pg,hg⟩ := bridgeRoot gm
  obtain ⟨h,ph,hh⟩ := bridgeRoot hm'
  simp only [Int.natCast_mul] at hb hc hd he hf hg hh
  obtain ⟨h0,h1,h2,h3,h4,h7,h8,h9⟩ := estimate m p q r region a b c d e f g h
    pa pb pc pd pe pf pg ph ha hb hc hd he hf hg hh
  have hm : 1 < (m:Int) := by have t := region.1; omega
  exact cube_obstruction (t0 := T m p q r a b c d e f g h 0)
    (t1 := T m p q r a b c d e f g h 1)
    (t2 := T m p q r a b c d e f g h 2)
    (t3 := T m p q r a b c d e f g h 3)
    (t4 := T m p q r a b c d e f g h 4)
    (t7 := T m p q r a b c d e f g h 5)
    (t8 := T m p q r a b c d e f g h 6)
    (t9 := T m p q r a b c d e f g h 7)
    hm ha hb hc hd he hf hg hh h0 h1 h2 h3 h4 h7 h8 h9

/-- The two premises are discharged in CubeThree. -/
theorem reduce_to_bounds (smallBases : SmallExclusion) (estimate : AnalyticBound) : NoThree :=
  remaining.mpr ⟨smallBases, region_of_bounds estimate⟩

#print axioms region_of_bounds
#print axioms reduce_to_bounds
end CubeNatural

