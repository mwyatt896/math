import Mathlib.Analysis.SpecialFunctions.Exp

open Filter
namespace YMDecay
variable {ι : Type*} {l : Filter ι} [l.NeBot]
variable {G H C q : ι → ℝ} {g h c r : ℝ}

/-- A varying squared contraction bound passes through a nontrivial limit. -/
theorem gram_limit (hG : Tendsto G l (nhds g)) (hH : Tendsto H l (nhds h))
    (hq : Tendsto q l (nhds r)) (bound : ∀ᶠ i in l, H i ≤ (q i)^2 * G i) :
    h ≤ r^2 * g :=
  le_of_tendsto_of_tendsto hH ((hq.pow 2).mul hG) bound

theorem uniform_gram (hG : Tendsto G l (nhds g)) (hH : Tendsto H l (nhds h))
    (bound : ∀ᶠ i in l, H i ≤ r^2 * G i) : h ≤ r^2 * g :=
  gram_limit hG hH (q := fun _ => r) tendsto_const_nhds bound

/-- Squared covariance form avoids divisions at null readings. -/
theorem covariance_limit (hG : Tendsto G l (nhds g)) (hH : Tendsto H l (nhds h))
    (hC : Tendsto C l (nhds c)) (hq : Tendsto q l (nhds r))
    (bound : ∀ᶠ i in l, (C i)^2 ≤ (q i)^2 * G i * H i) :
    c^2 ≤ r^2 * g * h :=
  le_of_tendsto_of_tendsto (hC.pow 2) (((hq.pow 2).mul hG).mul hH) bound

theorem exponential_limit {t : ι → ℝ} {τ m : ℝ}
    (hG : Tendsto G l (nhds g)) (hH : Tendsto H l (nhds h))
    (ht : Tendsto t l (nhds τ))
    (bound : ∀ᶠ i in l, H i ≤ Real.exp (-m * t i)^2 * G i) :
    h ≤ Real.exp (-m * τ)^2 * g :=
  gram_limit hG hH (q := fun i => Real.exp (-m * t i))
    (Real.continuous_exp.continuousAt.tendsto.comp (ht.const_mul (-m))) bound

#print axioms gram_limit
#print axioms uniform_gram
#print axioms covariance_limit
#print axioms exponential_limit
end YMDecay
