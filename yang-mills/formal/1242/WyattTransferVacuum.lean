import WyattTransferPhysical
import WyattTraceEnergy

noncomputable section
open YangMills WyattYM MeasureTheory
open scoped InnerProductSpace
namespace WyattTransfer

variable {H : YangMills.HilbertSpace} {L : FieldLabels} {V : WightmanTheory H L}

/-- Spectral law of the normalized invariant vacuum. -/
theorem vacuumMeasure (w : V.Axioms) :
    V.energyMomentum.diagonal V.fields.vacuum.1 = Measure.dirac (0 : Spacetime) := by
  apply Measure.ext_of_charFun
  funext t
  rw [w.w0.spectralRepresentation, ← V.translationCompatibility, w.w2.vacuumInvariant,
    inner_self_eq_norm_sq_to_K, w.w1.domain.normalizedVacuum]
  simp

theorem vacuumFixed (w : V.Axioms) {h : ℝ} {S : H.Operator}
    (contract : ∀ x, ‖S x‖ ≤ ‖x‖)
    (law : ∀ x, (∫ p, Real.exp (-h * time p) ∂V.energyMomentum.diagonal x) = (⟪S x,x⟫_ℂ).re) :
    S V.fields.vacuum.1 = V.fields.vacuum.1 := by
  have a := law V.fields.vacuum.1
  rw [vacuumMeasure w,integral_dirac] at a
  have b := pow_le_pow_left₀ (norm_nonneg _) (contract V.fields.vacuum.1) 2
  have t : time 0 = 0 := rfl
  rw [t,mul_zero,Real.exp_zero] at a
  apply sub_eq_zero.mp
  apply norm_eq_zero.mp
  apply sq_eq_zero_iff.mp
  apply le_antisymm _ (sq_nonneg _)
  rw [norm_sub_sq (𝕜 := ℂ)]
  rw [w.w1.domain.normalizedVacuum] at b ⊢
  change _ - 2 * (⟪S V.fields.vacuum.1,V.fields.vacuum.1⟫_ℂ).re + _ ≤ _
  linarith

theorem centerIff (w : V.Axioms) {h : ℝ} (hh : 0 < h) {S : H.Operator}
    (contract : ∀ x, ‖S x‖ ≤ ‖x‖)
    (law : ∀ x, (∫ p, Real.exp (-h * time p) ∂V.energyMomentum.diagonal x) = (⟪S x,x⟫_ℂ).re)
    (x : H.carrier) : Center S x ↔ ⟪V.fields.vacuum.1,x⟫_ℂ = 0 := by
  constructor
  · exact fun hc => hc _ (vacuumFixed w contract law)
  intro hx y hy
  obtain ⟨c,hc⟩ := fixedVacuum w.w0 hh S law y hy
  rw [← hc,inner_smul_left,hx,mul_zero]

#print axioms vacuumMeasure
#print axioms vacuumFixed
#print axioms centerIff
end WyattTransfer
