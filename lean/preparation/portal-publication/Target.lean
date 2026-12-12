import Mathlib

open Finset
open scoped BigOperators Classical

def wishpool_target_prop : Prop :=
  ∀ (k : ℕ) (c : ℝ) (t : Fin k → ℝ),
    2 ≤ k → 0 < c → (∀ j, 0 < t j) →
    (∃ j, t j < 1) → (∃ j, 1 < t j) →
    let ground : Finset (Fin k) := univ
    let properTypes := ground.powerset.filter fun A => A.Nonempty ∧ A ≠ ground
    let maximalIntersecting (F : Finset (Finset (Fin k))) : Prop :=
      F ⊆ properTypes ∧ (F : Set (Finset (Fin k))).Intersecting ∧
        ∀ E : Finset (Finset (Fin k)),
          E ⊆ properTypes → (E : Set (Finset (Fin k))).Intersecting → F ⊆ E → E = F
    let productOn (A : Finset (Fin k)) : ℝ := ∏ j ∈ A, t j
    let familyWeight (F : Finset (Finset (Fin k))) : ℝ :=
      ∑ A ∈ F, c * productOn A
    let low := ground.filter fun j => t j < 1
    let high := ground \ low
    let value : ℝ :=
      (c / 2) * (∏ j ∈ high, (1 + t j)) *
        (∑ B ∈ low.powerset, min (productOn B) (productOn (low \ B))) -
      c * productOn ground
    (∃ F, maximalIntersecting F ∧ familyWeight F = value) ∧
      ∀ F, maximalIntersecting F → value ≤ familyWeight F
