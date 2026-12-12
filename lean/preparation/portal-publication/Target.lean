import Mathlib

def wishpool_target_prop : Prop :=
  let iterate {α : Type} (f : α → α) (k : ℕ) (x : α) : α :=
    Nat.rec x (fun _ y => f y) k
  let theta : List ℕ → List ℕ := fun word =>
    let labels := List.range word.length
    let successor : ℕ → ℕ := fun x => word.getD x 0
    labels.flatMap fun start =>
      let orbit := labels.map fun k => iterate successor k start
      if orbit.any (fun x => decide (start < x)) then []
      else start :: (orbit.drop 1).takeWhile (fun x => x != start)
  let avoids : Equiv.Perm (Fin 3) → List ℕ → Prop := fun σ word =>
    ¬ ∃ positions : Fin 3 → Fin word.length,
      StrictMono positions ∧
        ∀ a b : Fin 3, word.get (positions a) < word.get (positions b) ↔ σ a < σ b
  let fixedCount : Equiv.Perm (Fin 3) → ℕ → ℤ → ℕ := fun σ n k =>
    ({word : List ℕ | word.Perm (List.range n) ∧ avoids σ word ∧
      iterate theta k.natAbs word = word} : Set (List ℕ)).ncard
  ∃ criterion : ℕ × ℕ × ℕ × ℕ × ℕ → Bool,
    Computable criterion ∧
      ∀ (σ : Equiv.Perm (Fin 3)) (i j : ℤ),
        criterion ((σ 0).val, (σ 1).val, (σ 2).val, i.natAbs, j.natAbs) = true ↔
          ∀ n : ℕ, 1 ≤ n → fixedCount σ n i = fixedCount σ n j
