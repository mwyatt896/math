import WyattTraceExcite
import WyattPhysical

/- The forward cone contains only the origin at zero energy. Hence
invariance and W0 uniqueness identify the zero-energy subspace. -/
set_option autoImplicit false
noncomputable section
open YangMills MeasureTheory Filter
open scoped InnerProductSpace
namespace WyattYM

theorem zeroTimeOrigin (p : Spacetime) (hc : p ∈ forwardCone) (hle : time p ≤ 0) :
    p = 0 := by
  have ht : time p = 0 := le_antisymm hle (nonneg p hc)
  have hs := norm_le_zero_iff.mp ((show ‖spatial p‖ ≤ time p from hc).trans hle)
  ext i
  refine Fin.lastCases ?_ (fun j => ?_) i
  · exact ht
  · exact congrArg (fun x : Space => x j) hs

variable {H : YangMills.HilbertSpace} {labels : FieldLabels}
  {V : WightmanTheory H labels}

theorem onCone (h : V.W0) (x : H.carrier) :
    ∀ᵐ p ∂V.energyMomentum.diagonal x, p ∈ forwardCone := by
  have z : V.energyMomentum.diagonal x forwardConeᶜ = 0 :=
    (YMSectorPVM.zeroMass (resolution V.energyMomentum) coneMeasurable.compl x).mpr
      (by change V.energyMomentum.projection _ x = 0; rw [h.positiveEnergy]; rfl)
  filter_upwards [measure_eq_zero_iff_ae_notMem.mp z] with p hp
  simpa using hp

theorem zeroEnergyVacuum (h : V.W0) (x : H.carrier)
    (hz : ∀ᵐ p ∂V.energyMomentum.diagonal x, time p ≤ 0) :
    ∃ c : ℂ, c • V.fields.vacuum.1 = x := by
  apply h.uniqueVacuum
  intro t
  have he : charFun (V.energyMomentum.diagonal x) t = charFun (V.energyMomentum.diagonal x) 0 := by
    rw [charFun_apply,charFun_apply]
    apply integral_congr_ae
    filter_upwards [onCone h x,hz] with p hc hp
    simp [zeroTimeOrigin p hc hp]
  rw [h.spectralRepresentation,h.spectralRepresentation,V.translations.identity,
    ContinuousLinearMap.id_apply] at he
  have nn : ‖x - V.translations.operator t x‖^2 = 0 := by
    rw [norm_sub_sq (𝕜:=ℂ), V.translations.unitary, he, ← norm_sq_eq_re_inner]
    ring
  exact (sub_eq_zero.mp (norm_eq_zero.mp (sq_eq_zero_iff.mp nn))).symm

theorem fixedVacuum (h : V.W0) {b : ℝ} (hb : 0 < b) (S : H.Operator)
    (law : ∀ x, (∫ p, Real.exp (-b * time p) ∂V.energyMomentum.diagonal x) = (⟪S x,x⟫_ℂ).re)
    (z : H.carrier) (eq : S z = z) : ∃ c : ℂ, c • V.fields.vacuum.1 = z := by
  let D := resolution V.energyMomentum
  have tr := YMSectorPVM.support D forwardCone coneMeasurable h.positiveEnergy time nonneg
  have ez := YMSectorPVM.fixedSupport D hb time timeContinuous.measurable tr law z eq
  exact zeroEnergyVacuum h z (ez.mono fun _ e => e.le)

theorem strictEnergy (h : V.W0) (x : H.carrier)
    (orth : ⟪V.fields.vacuum.1,x⟫_ℂ = 0) :
    ∀ᵐ p ∂V.energyMomentum.diagonal x, 0 < time p := by
  let D := resolution V.energyMomentum
  let s := {p : Spacetime | time p ≤ 0}
  have hs : MeasurableSet s := measurableSet_le timeContinuous.measurable measurable_const
  obtain ⟨c,hc⟩ := zeroEnergyVacuum h (D.projection s x) (YMSectorPVM.localized D hs x)
  have z : D.diagonal x s = 0 := by
    rw [← measureReal_eq_zero_iff, ← Complex.ofReal_eq_zero, D.diagonalIdentity hs, ← hc,
      inner_smul_right, ← inner_conj_symm, orth]
    simp
  filter_upwards [measure_eq_zero_iff_ae_notMem.mp z] with p hp
  exact lt_of_not_ge hp

namespace Selection
variable {g : GaugeGroup} (A : Selection g)

theorem positiveExcitation :
    ∃ x : A.T.H.carrier, x ≠ 0 ∧ ⟪A.T.theory.fields.vacuum.1,x⟫_ℂ = 0 ∧
      (∀ᵐ p ∂A.T.theory.energyMomentum.diagonal x, 0 < time p) ∧
      0 < (A.T.theory.energyMomentum.diagonal x).real {p | 0 < time p} := by
  obtain ⟨v,f,c,nz,orth⟩ := A.tokenExcitation
  let u := A.T.project v
  let F := A.T.theory.fields
  let x := (F.field (A.T.toLabel u.1 u.2) f F.vacuum).1 - c • F.vacuum.1
  have he := strictEnergy A.limit.reconstruction.axioms.w0 x orth
  refine ⟨x,nz,orth,he,?_⟩
  have hu : A.T.theory.energyMomentum.diagonal x {p | 0 < time p} =
      A.T.theory.energyMomentum.diagonal x Set.univ := by
    apply measure_congr
    filter_upwards [he] with p hp
    exact propext (iff_of_true hp (Set.mem_univ p))
  unfold Measure.real
  rw [hu]
  change 0 < ((resolution A.T.theory.energyMomentum).diagonal x).real Set.univ
  rw [YMSectorPVM.mass]
  exact sq_pos_of_ne_zero (norm_ne_zero_iff.mpr nz)

theorem physicalDifference {b : ℝ} (hb : 0 < b) (S : A.T.H.Operator)
    (law : ∀ x, (∫ p, Real.exp (-b * time p) ∂A.T.theory.energyMomentum.diagonal x) =
      (⟪S x,x⟫_ℂ).re) :
    ∃ x : A.T.H.carrier, ⟪A.T.theory.fields.vacuum.1,x⟫_ℂ = 0 ∧ x - S x ≠ 0 := by
  obtain ⟨x,nz,orth,_,_⟩ := A.positiveExcitation
  refine ⟨x,orth,?_⟩
  intro hx
  obtain ⟨c,hc⟩ := fixedVacuum A.limit.reconstruction.axioms.w0 hb S law x
    (sub_eq_zero.mp hx).symm
  exact nz (inner_self_eq_zero.mp (by
    conv_lhs => rw [← hc]
    rw [inner_smul_left,hc,orth,mul_zero]))

end Selection
#print axioms zeroTimeOrigin
#print axioms onCone
#print axioms zeroEnergyVacuum
#print axioms fixedVacuum
#print axioms strictEnergy
#print axioms Selection.positiveExcitation
#print axioms Selection.physicalDifference
end WyattYM
