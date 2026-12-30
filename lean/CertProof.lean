import CertFrame
import CertOrigin
import CertScale

/-!
The certificate is a binary tree. A node joins a part without a radical
to a part with it. The integer estimates below telescope through the tree.
-/
namespace Cert.Box
set_option maxHeartbeats 1400000
set_option maxRecDepth 4000
variable {B : Box} {s : Frame} {n : Nat}

theorem one_atom (hs : B.fits s) (hd : splitOK s n = true)
    {j k H : Nat} (hk : 0 < k) (hk' : k ≤ 24) (hc : ac (step n) j k = true)
    (hb : bound (j+k*step n) H = true) :
    B.Close (B.atF (down s n) j) (poly (B.atF s) (step n) j 0 k)
      ((CubeTaylor.coeff k).natAbs * fee s.l (j+k*step n) H) := by
  obtain ⟨hm,hp,hq,hr⟩ := B.pos
  obtain ⟨_,hrel,hbig⟩ := B.descend hs hd
  have t := atom_error (i:=I n) (l:=J n) (g:=K n)
    hm hp hq hr (show B.X n = _ from rfl) (by unfold I; omega) (by unfold J; omega)
    (by unfold K; omega) (show step n = _ from rfl)
    (B.posF (down s n)) (B.posF s) hrel hbig hk hk' hc
  have h := boundAtom hs hb
  unfold Close
  refine Nat.le_trans (Nat.mul_le_mul_left (2^95) t) ?_
  rw [Nat.mul_left_comm, Nat.mul_left_comm B.S]
  exact Nat.mul_le_mul_left _ h

theorem local_error (hs : B.fits s) (hd : splitOK s n = true)
    {t : Tree} (ht : tests (step n) t = true) :
    B.Close (eval (B.atF (down s n)) (terms t []))
            (eval (B.atF s) (out (step n) t)) (charge (step n) s.l t) := by
  induction t with
  | empty => exact Close.refl B 0
  | unit j v k H =>
    simp only [tests,Bool.and_eq_true,Nat.ble_eq] at ht
    obtain ⟨⟨⟨hk,hk'⟩,hc⟩,hb⟩ := ht
    have ha := (one_atom hs hd hk hk' hc hb).mul v
    rw [terms,eval,eval,Int.add_zero,out,emit_eq,charge,Nat.mul_assoc]
    exact ha
  | pair l r hl hr =>
    simp only [tests,Bool.and_eq_true] at ht
    rw [terms,terms_eq,out,merge_eq]
    exact (hl ht.1).plus (hr ht.2)

theorem telescope {t : Hist} (ok : legal s n t = true) (hs : B.fits s) :
    B.Close ((B.S:Int)*4^64*eval B.atR (source s n t))
            (eval (B.atF s) (terms (top t) [])) (cost n s.l t) := by
  induction t generalizing s n with
  | skip =>
    change B.Close (_ * (0:Int)) 0 0
    rw [Int.mul_zero]
    exact Close.refl B 0
  | leaf a =>
    rw [top, B.origin s a ok,source, cost]
    exact Close.refl _ _
  | node t x y il ir =>
    simp only [legal,Bool.and_eq_true] at ok
    obtain ⟨⟨⟨⟨hd,ht⟩,hcheck⟩,hx⟩,hy⟩ := ok
    have hl := il hx hs
    have hr := ir hy (B.descend hs hd).1
    have a := local_error hs hd hcheck
    have total := hl.plus (hr.trans a)
    rw [source,merge_eq,Int.mul_add,top,output_eq ht,cost]
    rw [show charge (step n) s.l (Cert.top y) + cost (n+1) s.l x + cost (n+1) (s.l+1) y =
             cost (n+1) s.l x + (cost (n+1) (s.l+1) y + charge (step n) s.l (Cert.top y)) by omega]
    exact total

theorem checked (B : Box) {t : Hist} {l : L} {i : Nat}
    (ok : legal start 0 t = true) (hf : finish (top t) = true)
    (hc : limit t = true) (hw : matched t l i = true) :
    eval B.atR l + (B.m : Int)*CubeForms.T B.m B.p B.q B.r B.a B.b B.c B.d B.e B.f B.g B.h i = 0 := by
  have h := (telescope ok B.startFit).trans (final_bound hf)
  have lt : cost 0 0 t + lastCost (top t) < 2^95*4^64 := by
    simpa only [limit,Nat.blt_eq] using hc
  have hz := Close.force (eval B.atR (source start 0 t)) h lt
  unfold atR at hz ⊢
  rw [matched_eq t l i hw] at hz
  exact hz

#print axioms checked
end Cert.Box
