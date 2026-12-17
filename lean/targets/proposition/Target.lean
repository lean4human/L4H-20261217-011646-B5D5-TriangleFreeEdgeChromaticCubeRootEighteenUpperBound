import Mathlib

open Filter

def wishpool_target_prop : Prop :=
  ∀ ε > (0 : ℝ), ∀ᶠ m : ℕ in atTop,
    ∀ (n : ℕ) (G : SimpleGraph (Fin n)) (k : ℕ),
      G.CliqueFree 3 → G.edgeSet.ncard = m → G.chromaticNumber = k →
        (k : ℝ) ≤ (Real.rpow 18 (1 / 3 : ℝ) + ε) *
          Real.rpow ((m : ℝ) / (Real.log (m : ℝ)) ^ 2) (1 / 3 : ℝ)
