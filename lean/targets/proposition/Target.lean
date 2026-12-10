import Mathlib

open PowerSeries

noncomputable def a174193Radicand : PowerSeries ℚ := 1 - 4 * X

noncomputable def a174193RationalNumerator : PowerSeries ℚ :=
  1 - 8 * X + 13 * X ^ 2 + 24 * X ^ 3 - 48 * X ^ 4

noncomputable def a174193RootMultiplier : PowerSeries ℚ :=
  1 - 6 * X + X ^ 2 + 34 * X ^ 3 - 26 * X ^ 4 - 4 * X ^ 5

noncomputable def a174193Denominator : PowerSeries ℚ := 2 * X ^ 2 * (1 - X) * a174193Radicand ^ 2

def a174193IsSourceSeries (A : PowerSeries ℚ) : Prop :=
  ∃ s : PowerSeries ℚ,
    constantCoeff s = 1 ∧ s ^ 2 = a174193Radicand ∧ a174193Denominator * A = a174193RationalNumerator - a174193RootMultiplier * s

def wishpool_target_prop : Prop :=
  (∃ A : PowerSeries ℚ, a174193IsSourceSeries A) ∧
  ∀ A : PowerSeries ℚ, a174193IsSourceSeries A → ∀ n : ℕ, 4 ≤ n →
    -((n : ℚ) + 2) * (404489 * (n : ℚ) - 1866368) * coeff n A
 + (3147815 * (n : ℚ) ^ 2 - 8680082 * (n : ℚ) - 14098754) * coeff (n - 1) A
 + 2 * (-2336439 * (n : ℚ) ^ 2 + 652022 * (n : ℚ) + 14514849) * coeff (n - 2) A
 + 8 * (-1044770 * (n : ℚ) ^ 2 + 10585023 * (n : ℚ) - 20370553) * coeff (n - 3) A
 + 8 * (642982 * (n : ℚ) - 2004177) * (2 * (n : ℚ) - 9) * coeff (n - 4) A = 0
