import CertRaw
namespace Cert
set_option maxHeartbeats 1200000
set_option maxRecDepth 6000

theorem merge_eq (f : Nat → Int) (xs ys : L) :
    eval f (addSorted xs ys) = eval f xs + eval f ys := by
  induction xs generalizing ys with
  | nil => simp [addSorted,eval]
  | cons x xs ih =>
    rcases x with ⟨j,v⟩
    induction ys with
    | nil => simp [addSorted,addSorted.aux,eval]
    | cons y ys ih' =>
      rcases y with ⟨k,w⟩
      rw [addSorted] at ih' ⊢
      simp only [addSorted.aux]
      split
      · rename_i he
        simp at he
        subst k
        rw [eval,ih,eval,eval]
        grind
      split
      · rw [eval, ih,eval,eval]
        omega
      · rw [eval,ih',eval,eval]
        omega

theorem compact_eq (f : Nat → Int) (xs : L) : eval f (compact xs) = eval f xs := by
  induction xs with
  | nil => rfl
  | cons t xs ih =>
    rcases t with ⟨j,v⟩
    by_cases h : v=0
    · simp [compact,List.filter,h,eval] at ih ⊢
      exact ih
    · have hn : (v != 0) = true := by simp [bne,h]
      simp [compact,List.filter,hn,eval] at ih ⊢
      exact ih

theorem eval_append (f : Nat → Int) (x y : L) : eval f (x++y) = eval f x + eval f y := by
  induction x with
  | nil => simp [eval]
  | cons t xs ih =>
    rcases t with ⟨j,v⟩
    rw [List.cons_append,eval,ih,eval]
    omega

private theorem pairs_eq (f : Nat → Int) (l : List L) :
    eval f (pairs l).flatten = eval f l.flatten := by
  induction l using pairs.induct with
  | case1 => rfl
  | case2 => rfl
  | case3 x y z ih =>
    rw [pairs,List.flatten_cons,eval_append,ih,merge_eq,List.flatten_cons,eval_append,
        List.flatten_cons,eval_append]
    omega

private theorem reduce_eq (f : Nat → Int) (k : Nat) (l : List L) :
    eval f (reducePass k l) = eval f l.flatten := by
  induction k generalizing l with
  | zero => rfl
  | succ k ih => rw [reducePass,ih,pairs_eq]

theorem sort_eq (f : Nat → Int) (l : L) : eval f (sort l) = eval f l := by
  unfold sort
  rw [reduce_eq]
  have t : (l.map (fun x => [x])).flatten = l := by
    induction l with
    | nil => rfl
    | cons x xs ih => simp [ih]
  rw [t]

theorem emit_eq (f : Nat → Int) (j d : Nat) (v : Int) (n k : Nat) :
    eval f (emit j d v n k) = v * poly f d j n k := by
  induction k generalizing n j with
  | zero => simp [poly,emit,eval]
  | succ k ih => rw [emit,eval,ih,poly]; grind

theorem terms_eq (f : Nat → Int) (t : Tree) (l : L) :
    eval f (terms t l) = eval f (terms t []) + eval f l := by
  induction t generalizing l with
  | empty => simp [terms,eval]
  | unit => simp [terms,eval]
  | pair x y ix iy =>
    rw [terms,ix,iy,terms,ix (terms y [])]
    omega

theorem output_eq {left right ref : Tree} {d : Nat}
    (h : pass d left right ref = true) (f : Nat → Int) :
    eval f (terms ref []) = eval f (terms left []) + eval f (out d right) := by
  unfold pass at h
  have hh := eq_of_beq h
  rw [←hh,compact_eq,merge_eq]

end Cert
