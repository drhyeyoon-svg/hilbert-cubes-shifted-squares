import CertBox
namespace Cert
set_option maxHeartbeats 1300000
set_option maxRecDepth 5000
namespace Box

def Close (B : Box) (x y : Int) (w : Nat) :=
  2^95*(x-y).natAbs ≤ B.S*w

variable {B : Box} {s : Frame} {n : Nat} {x y z w : Int} {k k' : Nat}

theorem Close.refl (B : Box) (x : Int) : B.Close x x 0 := by simp [Close]

theorem Close.plus (h1 : B.Close x y k) (h2 : B.Close z w k') :
    B.Close (x+z) (y+w) (k+k') := by
  unfold Close at *
  rw [show x+z-(y+w)=(x-y)+(z-w) by omega,Nat.mul_add B.S]
  have t := Nat.mul_le_mul_left (2^95) (Int.natAbs_add_le (x-y) (z-w))
  rw [Nat.mul_add] at t
  exact Nat.le_trans t (Nat.add_le_add h1 h2)

theorem Close.trans (h1 : B.Close x y k) (h2 : B.Close y z k') :
    B.Close x z (k+k') := by
  have h := h1.plus h2
  unfold Close at h ⊢
  rwa [show x+y-(y+z)=x-z by omega] at h

theorem Close.mul (h : B.Close x y k) (v : Int) :
    B.Close (v*x) (v*y) (v.natAbs*k) := by
  unfold Close at *
  rw [←Int.mul_sub,Int.natAbs_mul, Nat.mul_left_comm, Nat.mul_left_comm B.S]
  exact Nat.mul_le_mul_left _ h

theorem Close.force (x : Int) (h : B.Close ((B.S:Int)*4^64*x) 0 k)
    (lt : k < 2^95*4^64) : x=0 := by
  unfold Close at h
  rw [Int.sub_zero,Int.natAbs_mul,Int.natAbs_mul,Int.natAbs_natCast] at h
  have h4 : ((4:Int)^64).natAbs = (4:Nat)^64 := by decide
  rw [h4,show 2^95*(B.S*4^64*x.natAbs)=B.S*(2^95*4^64*x.natAbs) by ac_rfl] at h
  have h1 := Nat.le_of_mul_le_mul_left h B.posS
  have h2 : x.natAbs < 1 := Nat.lt_of_mul_lt_mul_left (by
    rw [Nat.mul_one]
    exact Nat.lt_of_le_of_lt h1 lt)
  omega

theorem boundAtom (hs : B.fits s) {j H : Nat} (hb : bound j H = true) :
    2^95 * (B.atF s j).toNat ≤ B.S * fee s.l j H := by
  have t : ∀ x : Nat, x%64 ≤ 64 := by intro x;omega
  have h := weight_le (M:=B.M) (a:=digits j) (b:=b1 j) (c:=b2 j) (d:=b3 j) (H:=H)
    B.region hs (t _) (t _) (t _) (t _) hb
  unfold atF atom
  rw [Int.toNat_natCast]
  exact h

theorem final_bound {t : Tree} (ht : finish t = true) :
    B.Close (eval (B.atF start) (terms t [])) 0 (lastCost t) := by
  induction t with
  | empty => exact Close.refl B 0
  | unit j v k H =>
    have u := boundAtom B.startFit (j:=j) (H:=H) ht
    have x : B.Close (B.atF start j) 0 (fee 0 j H) := by
      have z : 0 ≤ B.atF start j := atom_nonneg _ _ _ _ _ _ _
      unfold Close
      rw [Int.sub_zero,show (B.atF start j).natAbs=(B.atF start j).toNat by omega]
      exact u
    rw [terms,eval,eval,Int.add_zero]
    have w := x.mul v
    rw [Int.mul_zero] at w
    exact w
  | pair l r il ir =>
    change (finish l && finish r) = true at ht
    obtain ⟨hl,hr⟩ := Bool.and_eq_true_iff.mp ht
    rw [terms, terms_eq]
    have t := (il hl).plus (ir hr)
    rw [Int.add_zero] at t
    exact t


end Box
end Cert
