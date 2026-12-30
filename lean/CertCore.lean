import Defs
import CubeForms
namespace Cert
set_option maxHeartbeats 2000000
set_option maxRecDepth 10000

abbrev Term := Nat × Int
abbrev L := List Term

def addSorted : L → L → L
  | [] => fun b => b
  | x::xs => fun b =>
    let f := addSorted xs
    let rec aux : L → L
      | [] => x::xs
      | y::ys =>
        if x.1 == y.1 then (x.1,x.2+y.2) :: f ys
        else if Nat.ble x.1 y.1 then x :: f (y::ys)
        else y :: aux ys
    aux b

def emit (j step : Nat) (c : Int) : Nat → Nat → L
  | _,0 => []
  | n,k+1 => (j, c * CubeTaylor.coeff n) :: emit (j+step) step c (n+1) k

inductive Tree where
  | unit (j : Nat) (v : Int) (k H : Nat)
  | pair (l r : Tree)
  | empty

def out (step : Nat) : Tree → L
  | .unit j v k _ => emit j step v 0 k
  | .pair l r => addSorted (out step l) (out step r)
  | .empty => []

def compact (xs : L) := xs.filter (fun u => u.2 != 0)


def terms : Tree → L → L
  | .unit j v _ _, tail => (j,v)::tail
  | .pair l r, tail => terms l (terms r tail)
  | .empty, tail => tail

def digits (j : Nat) := j%64
def b1 (j : Nat) := j/64%64
def b2 (j : Nat) := j/4096%64
def b3 (j : Nat) := j/262144%64

def fee (l j H : Nat) : Nat := H * 4^(64-digits j) * 2^l
def bound (j H : Nat) := CubeMono.check (digits j) (b1 j) (b2 j) (b3 j) H

def tests (d : Nat) : Tree → Bool
  | .unit j _ k H => Nat.ble 1 k && Nat.ble k 24 && ac d j k && bound (j+k*d) H
  | .pair a b => tests d a && tests d b
  | .empty => true

def charge (d l : Nat) : Tree → Nat
  | .unit j v k H => v.natAbs * (CubeTaylor.coeff k).natAbs * fee l (j+k*d) H
  | .pair a b => charge d l a + charge d l b
  | .empty => 0

def finish : Tree → Bool
  | .unit j _ _ H => bound j H
  | .pair a b => finish a && finish b
  | .empty => true

def lastCost : Tree → Nat
  | .unit j v _ H => v.natAbs * fee 0 j H
  | .pair a b => lastCost a + lastCost b
  | .empty => 0

def pass (step : Nat) (left right ref : Tree) : Bool :=
  compact (addSorted (terms left []) (out step right)) == terms ref []

structure Frame where
  a : Nat
  b : Nat
  c : Nat
  d : Nat
  mask : Nat
  l : Nat

def start : Frame := ⟨20,5,5,4,0,0⟩
def I (n : Nat) := n/4%2
def J (n : Nat) := n/2%2
def K (n : Nat) := n%2
def step (n : Nat) := 1+64*I n+4096*J n+262144*K n

def down (s : Frame) (n : Nat) : Frame :=
  ⟨s.a-1,s.b-I n,s.c-J n,s.d-K n,s.mask+16^n,s.l+1⟩

def splitOK (s : Frame) (n : Nat) : Bool :=
  Nat.ble 1 s.a && Nat.ble (I n) s.b && Nat.ble (J n) s.c && Nat.ble (K n) s.d &&
    Nat.ble n 7 && Nat.ble s.mask (16^n-1) && Nat.ble s.l 7

def code (s : Frame) (j : Nat) :=
  (s.a/2-digits j)+16*(s.b/2-b1 j)+256*(s.c/2-b2 j)+4096*(s.d/2-b3 j)+65536*s.mask

def val (j : Nat) (v : Int) := v / ((4:Int)^digits j)

def initOK (s : Frame) : Tree → Bool
  | .empty => true
  | .pair l r => initOK s l && initOK s r
  | .unit j v _ _ =>
    let z := code s j
    (2*(z%16+digits j) == s.a) && (2*(z/16%16+b1 j) == s.b) &&
    (2*(z/256%16+b2 j) == s.c) && (2*(z/4096%16+b3 j) == s.d) &&
    (z/65536 == s.mask) && (v == val j v * (4:Int)^digits j)

def original (s : Frame) : Tree → L
  | .empty => []
  | .unit j v _ _ => [(code s j,val j v)]
  | .pair l r => addSorted (original s l) (original s r)

inductive Hist where
 | leaf (a : Tree)
 | node (top : Tree) (l r : Hist)
 | skip

def top : Hist → Tree
 | .leaf t => t
 | .node t _ _ => t
 | .skip => .empty

def legal (s : Frame) (n : Nat) : Hist → Bool
 | .leaf a => initOK s a
 | .node t x y => splitOK s n && pass (step n) (top x) (top y) t &&
     tests (step n) (top y) && legal s (n+1) x && legal (down s n) (n+1) y
 | .skip => true

def cost (n l : Nat) : Hist → Nat
 | .leaf _ => 0
 | .node _ x y => charge (step n) l (top y) + cost (n+1) l x + cost (n+1) (l+1) y
 | .skip => 0

def source (s : Frame) (n : Nat) : Hist → L
 | .leaf t => original s t
 | .node _ x y => addSorted (source s (n+1) x) (source (down s n) (n+1) y)
 | .skip => []

def pairs : List L → List L
  | [] => []
  | [x] => [x]
  | x::y::zs => addSorted x y :: pairs zs

def reducePass : Nat → List L → L
  | 0, z => z.flatten
  | n+1, z => reducePass n (pairs z)

def sort (l : L) : L := reducePass 12 (l.map (fun t => [t]))
def extra (i : Nat) : L :=
  CubeForms.rows.map (fun z => (z.1+1,CubeForms.coeff z.2 i))
def matched (u : Hist) (l : L) (i : Nat) : Bool :=
  source start 0 u == compact (sort (l ++ extra i))

def limit (u : Hist) := Nat.blt (cost 0 0 u + lastCost (top u)) (2^95*4^64)

def readChunk (w : Nat) : Nat → Tree
 | 0 => .unit (w%16777216) (((w/4294967296%281474976710656 : Nat) : Int)-140737488355328)
                (w/16777216%256) (w/1208925819614629174706176%5192296858534827628530496329220096)
 | n+1 => .pair (readChunk w n) (readChunk (w / 2^(192*2^n)) n)

end Cert

