import CertMatch
import CubeEmit
namespace Cert
set_option maxHeartbeats 2500000
set_option maxRecDepth 5000
structure Box where
  m : Nat
  p : Nat
  q : Nat
  r : Nat
  a : Int
  b : Int
  c : Int
  d : Int
  e : Int
  f : Int
  g : Int
  h : Int
  region : CubeNatural.Region m p q r
  pa : 0 < a
  pb : 0 < b
  pc : 0 < c
  pd : 0 < d
  pe : 0 < e
  pf : 0 < f
  pg : 0 < g
  ph : 0 < h
  ha : a^2=(m:Int)+1
  hb : b^2=(m:Int)*p+1
  hc : c^2=(m:Int)*q+1
  hd : d^2=(m:Int)*r+1
  he : e^2=(m:Int)*p*q+1
  hf : f^2=(m:Int)*p*r+1
  hg : g^2=(m:Int)*q*r+1
  hh : h^2=(m:Int)*p*q*r+1

namespace Box
variable (B : Box)
def base : Nat := B.m^20*B.p^5*B.q^5*B.r^4
def X (n : Nat) := B.m*B.p^(I n)*B.q^(J n)*B.r^(K n)
def rt (s : Nat) : Int := roots B.a B.b B.c B.d B.e B.f B.g B.h s
def F (s : Frame) : Nat :=
  prod4 B.m B.p B.q B.r s.a s.b s.c s.d * (B.rt s.mask).natAbs^2
def V := B.m*B.p*B.q*B.r
def M := (4*B.V)^100*(B.base*2^16+B.base*2^16+2)^4+1
def S := scale B.m B.p B.q B.r B.M
def atF (s : Frame) : Nat → Int := atom B.m B.p B.q B.r B.M (B.F s)
def atR := raw (B.m:Int) B.p B.q B.r B.a B.b B.c B.d B.e B.f B.g B.h
def fits (s : Frame) : Prop := B.F s ≤ B.base*(2^s.l)^2

theorem pos : 0 < B.m ∧ 0 < B.p ∧ 0 < B.q ∧ 0 < B.r := by
  obtain ⟨hm,hp,hq,hr,_⟩ := B.region
  omega

theorem posS : 0 < B.S := by
  obtain ⟨hm,hp,hq,hr⟩ := B.pos
  have t : 0 < B.M := Nat.succ_pos _
  unfold S scale prod4
  repeat' first | assumption | apply Nat.mul_pos | apply Nat.pow_pos

theorem posRt (s : Nat) : 0 < B.rt s := by
  unfold rt roots
  repeat' first | apply Int.mul_pos | apply Int.pow_pos | exact B.pa | exact B.pb | exact B.pc | exact B.pd | exact B.pe | exact B.pf | exact B.pg | exact B.ph

theorem posF (s : Frame) : 0 < B.F s := by
  obtain ⟨hm,hp,hq,hr⟩ := B.pos
  have h := B.posRt s.mask
  have h1 : 0 < (B.rt s.mask).natAbs := by omega
  unfold F prod4
  repeat' first | assumption | apply Nat.mul_pos | apply Nat.pow_pos

theorem startFit : B.fits start := by
  unfold fits F base rt roots prod4 start
  simp

theorem posX (n : Nat) : 0 < B.X n := by
  obtain ⟨hm,hp,hq,hr⟩ := B.pos
  unfold X
  repeat' first | assumption | apply Nat.mul_pos | apply Nat.pow_pos

theorem leX (n : Nat) : B.X n ≤ B.V := by
  obtain ⟨hm,hp,hq,hr⟩ := B.pos
  have t (p k : Nat) (hp : 0 < p) (hk : k ≤ 1) : p^k ≤ p := by
    simpa using Nat.pow_le_pow_right hp hk
  exact Nat.mul_le_mul (Nat.mul_le_mul (Nat.mul_le_mul_left _ (t _ _ hp (by unfold I; omega)))
    (t _ _ hq (by unfold J;omega))) (t _ _ hr (by unfold K;omega))
end Box
end Cert
