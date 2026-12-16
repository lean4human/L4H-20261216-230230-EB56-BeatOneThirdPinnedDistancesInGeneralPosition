import Mathlib

open scoped Classical

noncomputable def E654NoFourConcyclic (points : Finset (EuclideanSpace ℝ (Fin 2))) : Prop :=
  ∀ (center : EuclideanSpace ℝ (Fin 2)) (radius : ℝ),
    (points.filter fun point => dist point center = radius).card ≤ 3

noncomputable def E654PinnedDistanceCount
    (points : Finset (EuclideanSpace ℝ (Fin 2))) (point : EuclideanSpace ℝ (Fin 2)) : ℕ :=
  ((points.erase point).image fun other => dist point other).card

noncomputable def E654NoThreeCollinear (points : Finset (EuclideanSpace ℝ (Fin 2))) : Prop :=
  ∀ a b : EuclideanSpace ℝ (Fin 2),
    (points.filter fun point => ∃ t : ℝ, point = a + t • (b - a)).card ≤ 2

noncomputable def wishpool_target_prop : Prop :=
  ∃ c : ℝ, 0 < c ∧ ∃ N : ℕ,
    ∀ n : ℕ, N ≤ n →
      ∀ points : Finset (EuclideanSpace ℝ (Fin 2)), points.card = n →
        E654NoFourConcyclic points → E654NoThreeCollinear points →
        ∃ point ∈ points, (1 / 3 + c) * (n : ℝ) < (E654PinnedDistanceCount points point : ℝ)
