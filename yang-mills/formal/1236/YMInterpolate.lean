import Mathlib.Analysis.Calculus.Deriv.MeanValue
namespace YMInterpolate

theorem endpoint_bound {f g : ℝ → ℝ} {B : ℝ}
    (hf : ∀ t, HasDerivAt f (g t) t) (hg : ∀ t, |g t| ≤ B) :
    |f 1 - f 0| ≤ B := by
  obtain ⟨t, _, ht⟩ := exists_hasDerivAt_eq_slope f g (show (0 : ℝ) < 1 by exact zero_lt_one)
    (fun x _ => (hf x).continuousAt.continuousWithinAt) (fun x _ => hf x)
  have h := hg t
  rw [ht] at h
  simpa [slope_def_field] using h

#print axioms endpoint_bound
end YMInterpolate
