import Mathlib.MeasureTheory.Integral.Bochner.Set
import Mathlib.Analysis.SpecificLimits.Basic
set_option autoImplicit false
noncomputable section
open MeasureTheory Filter
open scoped Topology
namespace Physical1368

theorem lowBand {X : Type*} [MeasurableSpace X] (ν : Measure X) [IsFiniteMeasure ν]
    (u : X → ℝ) (s : Set X) (hm : MeasurableSet s) (n : ℕ) (r : ℝ) (hr : 0 ≤ r)
    (hu : ∀ x, 0 ≤ u x) (hs : ∀ x ∈ s, r ≤ u x)
    (hi : Integrable (fun x => u x ^ n) ν) :
    ν.real s * r ^ n ≤ ∫ x, u x ^ n ∂ν := by
  calc
    _ = ∫ _ in s, r ^ n ∂ν := by rw [setIntegral_const, smul_eq_mul]
    _ ≤ ∫ x in s, u x ^ n ∂ν := by
      apply setIntegral_mono_on (integrable_const _) hi.integrableOn
      · exact hm
      · exact fun x hx => pow_le_pow_left₀ hr (hs x hx) n
    _ ≤ _ := setIntegral_le_integral hi (Eventually.of_forall fun x => pow_nonneg (hu x) n)

theorem suppression {M : ℕ → ℕ → ℝ} {m : ℕ → ℝ} {s C r q : ℝ}
    (hr : 0 < r) (hq : 0 ≤ q) (hqr : q < r) (hs : 0 ≤ s)
    (hlim : ∀ n, Tendsto (M n) atTop (𝓝 (m n)))
    (hup : ∀ n, m n ≤ C*q^n)
    (hlow : ∀ n, ∀ᶠ j in atTop, s*r^n ≤ M n j) : s = 0 := by
  have hp := (tendsto_pow_atTop_nhds_zero_of_lt_one (div_nonneg hq hr.le)
    ((div_lt_one hr).mpr hqr)).const_mul C
  rw [mul_zero] at hp
  refine le_antisymm (ge_of_tendsto hp (Eventually.of_forall fun n => ?_)) hs
  rw [div_pow, ← mul_div_assoc, le_div_iff₀ (pow_pos hr n)]
  exact (ge_of_tendsto (hlim n) (hlow n)).trans (hup n)
#print axioms lowBand
#print axioms suppression

theorem discard {X : Type*} [MeasurableSpace X] (ν : Measure X) [IsFiniteMeasure ν]
    (u : X → ℝ) (s : Set X) (hm : MeasurableSet s) (n : ℕ) (q : ℝ)
    (hu : ∀ x, 0 ≤ u x ∧ u x ≤ 1) (hs : ∀ x ∉ s, u x ≤ q)
    (hi : Integrable (fun x => u x ^ n) ν) :
    (∫ x, u x ^ n ∂ν) ≤ ν.real s + ν.real sᶜ * q ^ n := by
  rw [← integral_add_compl hm hi]
  apply add_le_add
  · have b : (∫ x in s, u x ^ n ∂ν) ≤ ∫ _ in s, (1:ℝ) ∂ν :=
      setIntegral_mono_on hi.integrableOn (integrable_const _) hm
        (fun x _ => pow_le_one₀ (hu x).1 (hu x).2)
    simpa [setIntegral_const] using b
  · have b : (∫ x in sᶜ, u x ^ n ∂ν) ≤ ∫ _ in sᶜ, q ^ n ∂ν :=
      setIntegral_mono_on hi.integrableOn (integrable_const _) hm.compl
        (fun x hx => pow_le_pow_left₀ (hu x).1 (hs x hx) n)
    simpa [setIntegral_const] using b
#print axioms discard
end Physical1368
