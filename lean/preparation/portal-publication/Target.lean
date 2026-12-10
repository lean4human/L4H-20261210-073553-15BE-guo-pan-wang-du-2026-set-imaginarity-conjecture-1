import Mathlib

open Matrix
open scoped ComplexOrder Matrix

/-- Appendix C, Conjecture 1 of arXiv:2608.28985v1, with the printed polarity. -/
def wishpool_target_prop : Prop :=
  ∀ (d n : ℕ) (ρ : Fin n → Matrix (Fin d) (Fin d) ℂ),
    2 ≤ d → 3 ≤ n → Function.Injective ρ →
    (∀ j, (ρ j).PosSemidef ∧ (ρ j).trace = 1) →
    ((∃ U : unitaryGroup (Fin d) ℂ, ∀ j i l,
        (((U : Matrix (Fin d) (Fin d) ℂ) * ρ j * (U : Matrix (Fin d) (Fin d) ℂ)ᴴ) i l).im = 0) ↔
      ∃ k : ℕ, 3 ≤ k ∧ k ≤ d * (d + 1) / 2 ∧
        ∃ w : Fin k → Fin n, ((List.ofFn fun t => ρ (w t)).prod).trace.im ≠ 0)
