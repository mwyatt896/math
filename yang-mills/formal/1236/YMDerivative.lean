import Mathlib.Analysis.Calculus.Deriv.Inv
import Mathlib.Tactic.FieldSimp

namespace YMDerivative

/-- N is the unnormalized observable moment and Z the partition function.
    M and S are the unnormalized observable-score and score moments at t. -/
theorem normalized (N Z : ℝ → ℝ) (t M S : ℝ)
    (hN : HasDerivAt N M t) (hZ : HasDerivAt Z S t) (hz : Z t ≠ 0) :
    HasDerivAt (fun x => N x / Z x)
      (M / Z t - (N t / Z t) * (S / Z t)) t := by
  have eq : M / Z t - (N t / Z t) * (S / Z t) =
      (M * Z t - N t * S) / Z t ^ 2 := by
    field_simp
  rw [eq]
  exact hN.div hZ hz

#print axioms normalized
end YMDerivative
