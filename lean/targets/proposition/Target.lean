import Mathlib

universe u

/-- Substitute the formal logarithm log(1 + X) into the exponential generating series. -/
noncomputable def hannaLogarithmicTransform {K : Type*} [Field K] [CharZero K]
    (L : ℕ → K) : PowerSeries K :=
  (PowerSeries.mk fun n => L n / (n.factorial : K)).subst (PowerSeries.log K)

/-- Each ordinary coefficient lies in the image of the integers. -/
def hannaIntegralSeries {K : Type*} [Field K] [CharZero K]
    (f : PowerSeries K) : Prop :=
  ∀ d, ∃ z : ℤ, PowerSeries.coeff d f = (z : K)

/-- Hanna's conjecture in OEIS A167138, COMMENTS. -/
def wishpool_target_prop : Prop :=
  ∀ (K : Type u) [Field K] [CharZero K] (L : ℕ → K),
    hannaIntegralSeries (hannaLogarithmicTransform L) →
      ∀ m : ℕ, 0 < m →
        hannaIntegralSeries (hannaLogarithmicTransform (fun n => L n ^ m))
