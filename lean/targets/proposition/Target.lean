import Mathlib

open scoped ENNReal

/-- A progression of positive integers with positive common difference. -/
def erdos169HasProgression (k : ℕ) (A : Set ℕ) : Prop :=
  ∃ a d : ℕ, 0 < a ∧ 0 < d ∧ ∀ i : ℕ, i < k → a + i * d ∈ A

/-- Finite subsets give the same supremum as arbitrary sets because the summands are nonnegative. -/
noncomputable def erdos169ReciprocalSupremum (k : ℕ) : ℝ≥0∞ :=
  sSup {x : ℝ≥0∞ | ∃ A : Finset ℕ,
    (∀ n ∈ A, 0 < n) ∧
    ¬ erdos169HasProgression k (↑A : Set ℕ) ∧
    x = A.sum (fun n => (n : ℝ≥0∞)⁻¹)}

/-- Every coloring of the positive integers up to N with two available colors forces a progression. -/
def erdos169ForcesMonochromaticProgression (k N : ℕ) : Prop :=
  ∀ color : ℕ → Fin 2, ∃ c : Fin 2,
    erdos169HasProgression k {n : ℕ | n ≤ N ∧ color n = c}

/-- The least positive interval endpoint with the two-color forcing property. -/
noncomputable def erdos169VanDerWaerden (k : ℕ) : ℕ :=
  sInf {N : ℕ | 0 < N ∧ erdos169ForcesMonochromaticProgression k N}

/-- The ratio tends to positive infinity, expressed using finite positive thresholds. -/
def wishpool_target_prop : Prop :=
  ∀ M : ℝ, 0 < M → ∃ K : ℕ, 3 ≤ K ∧ ∀ k : ℕ, K ≤ k →
    ENNReal.ofReal (M * Real.log (erdos169VanDerWaerden k : ℝ)) <
      erdos169ReciprocalSupremum k
