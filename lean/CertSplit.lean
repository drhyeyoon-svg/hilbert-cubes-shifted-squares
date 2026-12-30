import CertCore
namespace Cert
set_option maxHeartbeats 1000000
theorem branch (s : Frame) (n : Nat) (a : Tree) (x y : Hist)
    (hv : (splitOK s n && pass (step n) (top x) (top y) a && tests (step n) (top y)) = true)
    (hl : legal s (n+1) x = true) (hr : legal (down s n) (n+1) y = true) :
    legal s n (.node a x y) = true := by
  rw [legal,hv,hl,hr];rfl

def lc : Hist → Hist | .node _ l _ => l | _ => .skip
def rc : Hist → Hist | .node _ _ r => r | _ => .skip
def isBranch : Hist → Bool | .node .. => true | _ => false
theorem branch' (s : Frame) (n : Nat) (u : Hist)
    (hv : (splitOK s n && pass (step n) (top (lc u)) (top (rc u)) (top u) &&
         tests (step n) (top (rc u))) = true)
    (hl : legal s (n+1) (lc u) = true) (hr : legal (down s n) (n+1) (rc u) = true)
    (ht : isBranch u = true) :
    legal s n u = true := by
  cases u with
  | node t x y => exact branch s n t x y hv hl hr
  | _ => cases ht
end Cert
