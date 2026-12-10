import Mathlib.Data.List.Sublists

def wishpool_target_prop : Prop :=
  let nondecreasing (stack : List Nat) : Bool :=
    (stack.zip (stack.drop 1)).all (fun pair => decide (pair.1 ≤ pair.2))
  let nonincreasing (stack : List Nat) : Bool :=
    (stack.zip (stack.drop 1)).all (fun pair => decide (pair.2 ≤ pair.1))
  let pushInput (allowed : List Nat → Bool) (next : Nat) (stack : List Nat) :
      List Nat × List Nat :=
    List.rec (motive := fun _ => List Nat × List Nat)
      ([], [next])
      (fun top rest afterPop =>
        let pushed := next :: top :: rest
        if allowed pushed = true then
          ([], pushed)
        else
          (top :: afterPop.1, afterPop.2))
      stack
  let stackRun (allowed : List Nat → Bool) (input : List Nat) : List Nat :=
    List.rec (motive := fun _ => List Nat → List Nat)
      (fun stack => stack)
      (fun next _ runRest stack =>
        let pushed := pushInput allowed next stack
        pushed.1 ++ runRest pushed.2)
      input []
  let s := stackRun nondecreasing
  let t := stackRun (fun stack => nondecreasing stack || nonincreasing stack)
  let machine (pi : List Nat) : List Nat := s (t pi)
  ∀ n : Nat, 3 ≤ n →
    let identity := List.range' 1 n
    let takesSorts (pi : List Nat) (j : Nat) : Prop :=
      machine^[j] pi = identity ∧
        ∀ i : Nat, i < j → machine^[i] pi ≠ identity
    let bound := 2 * n - 5
    (∀ pi : List Nat, pi.Perm identity → ∃ j : Nat, j ≤ bound ∧ takesSorts pi j) ∧
      (∃ pi : List Nat, pi.Perm identity ∧ takesSorts pi bound)
