import Mathlib.Analysis.SpecialFunctions.Exp

open Filter
namespace YMPhysical
variable {ι : Type*} {l : Filter ι}
variable {m t G H C : ι → ℝ} {μ τ g h c : ℝ}

theorem factor_limit (hm : Tendsto m l (nhds μ)) (ht : Tendsto t l (nhds τ)) :
    Tendsto (fun i => Real.exp (-(m i) * t i)) l (nhds (Real.exp (-μ * τ))) :=
  Real.continuous_exp.continuousAt.tendsto.comp (hm.neg.mul ht)

variable [l.NeBot]

theorem gram_decay (hm : Tendsto m l (nhds μ)) (ht : Tendsto t l (nhds τ))
    (hG : Tendsto G l (nhds g)) (hH : Tendsto H l (nhds h))
    (bound : ∀ᶠ i in l, H i ≤ Real.exp (-(m i) * t i)^2 * G i) :
    h ≤ Real.exp (-μ * τ)^2 * g :=
  le_of_tendsto_of_tendsto hH (((factor_limit hm ht).pow 2).mul hG) bound

theorem correlation_decay (hm : Tendsto m l (nhds μ)) (ht : Tendsto t l (nhds τ))
    (hC : Tendsto C l (nhds c)) (hG : Tendsto G l (nhds g))
    (bound : ∀ᶠ i in l, |C i| ≤ Real.exp (-(m i) * t i) * G i) :
    |c| ≤ Real.exp (-μ * τ) * g :=
  le_of_tendsto_of_tendsto hC.abs ((factor_limit hm ht).mul hG) bound

/-- Only the mass per physical unit and physical separation must converge. -/
theorem lattice_decay {a gap : ι → ℝ} {n : ι → ℕ}
    (ha : ∀ᶠ i in l, 0 < a i)
    (hm : Tendsto (fun i => gap i / a i) l (nhds μ))
    (ht : Tendsto (fun i => a i * (n i : ℝ)) l (nhds τ))
    (hC : Tendsto C l (nhds c)) (hG : Tendsto G l (nhds g))
    (bound : ∀ᶠ i in l, |C i| ≤ Real.exp (-(gap i) * (n i : ℝ)) * G i) :
    |c| ≤ Real.exp (-μ * τ) * g := by
  apply correlation_decay hm ht hC hG
  filter_upwards [ha, bound] with i hi hb
  rw [neg_mul, ← mul_assoc, div_mul_cancel₀ _ hi.ne', ← neg_mul]
  exact hb

#print axioms factor_limit
#print axioms gram_decay
#print axioms correlation_decay
#print axioms lattice_decay
end YMPhysical
