import CFJoin

/-! # A nearest-integer reduction for a translated Pell form -/
namespace SmallCF
set_option maxHeartbeats 1200000
local macro "cpos" : tactic => `(tactic| (repeat' first | assumption | apply Int.mul_pos | apply Int.pow_pos | omega))
variable {H D a b t y s v w A B u k σ : Int}

private theorem sqLE {x y : Int} (h : 0 ≤ x) (e : x ≤ y) : x^2 ≤ y^2 := by
  have := Int.mul_self_le_mul_self h e
  rw [show x^2=x*x by grind,show y^2=y*y by grind]
  exact this

theorem linear_lower (hs : 0 < s) (_ha : 0 < a) (hsH : 4*s ≤ H)
    (haH : 4*a < 3*H) (hd : H^2 ≤ 4*D)
    (hy : 0 < y) (hv : 0 < v) (he : -(a*s) ≤ v^2-D*y^2) :
    s < v := by
  have e1 := Int.mul_lt_mul_of_pos_right (show 4*(a+s) < 4*H by omega) hs
  rw [show 4*(a+s)*s=4*(a*s)+4*s^2 by grind,show 4*H*s=H*(4*s) by grind] at e1
  have e2 := Int.mul_le_mul_of_nonneg_left hsH (show 0 ≤ H by omega)
  rw [show H*H=H^2 by grind] at e2
  have e3 := Int.mul_le_mul_of_nonneg_left (sqLE (show (0:Int) ≤ 1 by decide) (show 1 ≤ y by omega))
    (show 0 ≤ D by have := Int.sq_nonneg H; omega)
  rw [show D*1^2=D by grind] at e3
  apply Classical.byContradiction
  intro bad
  have h := sqLE (Int.le_of_lt hv) (show v ≤ s by omega)
  omega

theorem residual (hs : 0 < s) (ha : 0 < a) (hsH : 4*s ≤ H)
    (hd : H^2 ≤ 4*D) (hd' : 4*D < (H+1)^2) (hy : 0 < y)
    (hv : s < v) (he : -(a*s) ≤ v^2-D*y^2) (he' : v^2-D*y^2 ≤ a*s)
    (hl : H < 2*B+a) (hu : 2*B ≤ H+a) (hw : v=B*y-a*w) :
    -y ≤ 2*w ∧ 2*w ≤ y := by
  constructor
  · apply Classical.byContradiction
    intro bad
    have t := Int.mul_le_mul_of_nonneg_left (show 2*w ≤ -y-1 by omega) (Int.le_of_lt ha)
    have t' := Int.mul_le_mul_of_nonneg_right (show H+1 ≤ 2*B+a by omega) (Int.le_of_lt hy)
    rw [show a*(2*w)=2*(a*w) by grind,show a*(-y-1)= -(a*y)-a by grind] at t
    rw [show (2*B+a)*y=2*(B*y)+a*y by grind] at t'
    have z : 0 < (H+1)*y := by cpos
    have t1 := sqLE (show 0 ≤ (H+1)*y+a by omega) (show (H+1)*y+a ≤ 2*v by omega)
    rw [show ((H+1)*y+a)^2=(H+1)^2*y^2+2*a*((H+1)*y)+a^2 by grind,
        show (2*v)^2=4*v^2 by grind] at t1
    have t2 := Int.mul_lt_mul_of_pos_right hd' (show 0 < y^2 by cpos)
    rw [show 4*D*y^2=4*(D*y^2) by grind] at t2
    have t3 := Int.mul_le_mul_of_nonneg_left (show 1 ≤ y by omega) (show 0 ≤ H+1 by omega)
    rw [Int.mul_one] at t3
    have t4 := Int.mul_lt_mul_of_pos_left (show 2*s < (H+1)*y by omega) (show 0 < 2*a by omega)
    rw [show 2*a*(2*s)=4*(a*s) by grind] at t4
    have := Int.sq_nonneg a
    omega
  · apply Classical.byContradiction
    intro bad
    have t := Int.mul_le_mul_of_nonneg_left (show y+1 ≤ 2*w by omega) (Int.le_of_lt ha)
    have t' := Int.mul_le_mul_of_nonneg_right hu (Int.le_of_lt hy)
    rw [show a*(2*w)=2*(a*w) by grind,show a*(y+1)= a*y+a by grind] at t
    rw [show 2*B*y=2*(B*y) by grind,show (H+a)*y=H*y+a*y by grind] at t'
    have t1 := sqLE (show 0 ≤ 2*v+a by omega) (show 2*v+a ≤ H*y by omega)
    rw [show (2*v+a)^2=4*v^2+4*(a*v)+a^2 by grind,
        show (H*y)^2=H^2*y^2 by grind] at t1
    have t2 := Int.mul_le_mul_of_nonneg_right hd (Int.sq_nonneg y)
    rw [show 4*D*y^2=4*(D*y^2) by grind] at t2
    have t3 := Int.mul_lt_mul_of_pos_left hv ha
    have := Int.sq_nonneg a
    omega

theorem nextA (ha : 0 < a) (haH : 4*a < 3*H)
    (hd : H^2 ≤ 4*D) (hd' : 4*D < (H+1)^2)
    (hl : H < 2*B+a) (hu : 2*B ≤ H+a)
    (hA : B^2-D=a*A ∨ B^2-D= -(a*A)) :
    4*A < 3*H := by
  have hu1 := sqLE (show 0 ≤ 2*B by omega) hu
  rw [show (2*B)^2=4*B^2 by grind,show (H+a)^2=H^2+2*(a*H)+a^2 by grind] at hu1
  have hl1 := sqLE (show 0 ≤ H+1-a by omega) (show H+1-a ≤ 2*B by omega)
  rw [show (2*B)^2=4*B^2 by grind,
      show (H+1-a)^2=(H+1)^2-2*(a*H)-2*a+a^2 by grind] at hl1
  have h1 := Int.mul_lt_mul_of_pos_left (show a < H by omega) ha
  have h2 := Int.mul_le_mul_of_nonneg_left (show 1 ≤ a by omega) (Int.le_of_lt ha)
  rw [show a*a=a^2 by grind] at h1 h2
  rw [Int.mul_one] at h2
  apply Int.lt_of_mul_lt_mul_left _ (Int.le_of_lt ha)
  rw [show a*(4*A)=4*(a*A) by grind,show a*(3*H)=3*(a*H) by grind]
  omega

theorem linear_step (ha : 0 < a) (hs : 0 < s) (hy : 0 < y)
    (hv : s < v) (hw : v=B*y-a*w)
    (he : v^2-D*y^2=a*s ∨ v^2-D*y^2= -(a*s))
    (hA : B^2-D=a*A) :
    ((A*y-B*w)^2-D*w^2=A*s ∨ (A*y-B*w)^2-D*w^2= -(A*s)) ∧
    (0 < w → 0 < A*y-B*w) ∧
    (w < 0 → A*y-B*w < 0) := by
  have he1 : v^2-D*y^2=a*(y*(A*y-B*w)-w*v) := by
    rw [hw,show D=B^2-a*A by omega]
    grind
  have he2 : y*(A*y-B*w)-w*v=s ∨ y*(A*y-B*w)-w*v= -s := by
    rcases he with h|h
    · left
      exact Int.eq_of_mul_eq_mul_left (by omega : a ≠ 0) (he1.symm.trans h)
    · right
      apply Int.eq_of_mul_eq_mul_left (by omega : a ≠ 0)
      rw [Int.mul_neg]
      omega
  have he3 : (A*y-B*w)^2-D*w^2=A*(y*(A*y-B*w)-w*v) := by
    rw [hw,show D=B^2-a*A by omega]
    grind
  refine ⟨?_,?_,?_⟩
  · rw [he3]
    rcases he2 with h|h <;> rw [h] <;> grind
  · intro hp
    have h := Int.mul_le_mul_of_nonneg_right (show 1 ≤ w by omega) (show 0 ≤ v by omega)
    rw [Int.one_mul] at h
    have f : 0 < y*(A*y-B*w) := by omega
    exact Int.pos_of_mul_pos_right f (by omega)
  · intro hn
    have h := Int.mul_le_mul_of_nonneg_right (show w ≤ -1 by omega) (show 0 ≤ v by omega)
    rw [Int.neg_one_mul] at h
    have f : 0 < y*(-(A*y-B*w)) := by rw [Int.mul_neg]; omega
    have := Int.pos_of_mul_pos_right f (by omega)
    omega

end SmallCF
