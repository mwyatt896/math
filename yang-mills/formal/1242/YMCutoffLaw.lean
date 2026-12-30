import YMReferenceWilson
import YMTriangularHaar
import YMLiftCost
import Mathlib.Topology.Homeomorph.Lemmas

/-! The normalized finite Wilson law under the quaternion–special unitary identification.
The matrix action follows the ordering and additive constant of the November Wilson
lattice definition. Links and oriented faces are arbitrary finite types. -/
open MeasureTheory YMRotations YMTransport YMTriangularHaar
noncomputable section
namespace YMCutoff

theorem tiltTransfer {X Y : Type} [MeasurableSpace X] [MeasurableSpace Y]
    {μ : Measure X} {ν : Measure Y} {f : X → Y}
    (hp : MeasurePreserving f μ ν) (he : MeasurableEmbedding f)
    (A : X → ℝ) (B : Y → ℝ) (c : ℝ) (hc : ∀ x, B (f x) = c + A x) :
    MeasurePreserving f (YMMeasure.law μ A) (YMMeasure.law ν B) := by
  have z : (∫ y, Real.exp (B y) ∂ν) = Real.exp c * ∫ x, Real.exp (A x) ∂μ := by
    rw [← hp.integral_comp he (fun y => Real.exp (B y))]
    simp_rw [hc, Real.exp_add]
    rw [integral_const_mul]
  refine ⟨hp.measurable, ?_⟩
  ext s hs
  rw [Measure.map_apply hp.measurable hs, YMMeasure.law, YMMeasure.law,
    withDensity_apply _ (hp.measurable hs), withDensity_apply _ hs,
    ← hp.setLIntegral_comp_preimage_emb he _ s, z]
  simp_rw [hc, Real.exp_add, mul_div_mul_left _ _ (Real.exp_pos c).ne']

local instance : MeasurableSpace Q := borel Q
local instance : BorelSpace Q := ⟨rfl⟩
local instance : CompactSpace Q := isCompact_iff_compactSpace.mp (isCompact_sphere _ _)
local instance : CompactSpace SU := YMTransport.onto.compactSpace YMTransport.cont
local instance : IsTopologicalGroup SU where
  continuous_mul := by
    apply Continuous.subtype_mk
    exact (continuous_subtype_val.comp continuous_fst).mul (continuous_subtype_val.comp continuous_snd)
  continuous_inv := by
    apply Continuous.subtype_mk
    exact continuous_subtype_val.star
local instance : MeasurableSpace SU := borel SU
local instance : BorelSpace SU := ⟨rfl⟩

local instance : SecondCountableTopology SU := YMTransport.iso.toHomeomorph.symm.secondCountableTopology

variable {E P : Type} [Fintype P] (a b c d : P → E) (β : ℝ)
def config (U : E → Q) : E → SU := fun e => YMTransport.equiv (U e)

def energy (V : E → SU) : ℝ :=
  ∑ p, (1 - (V (a p) * (V (b p) * ((V (c p))⁻¹ * (V (d p))⁻¹))).val.trace.re / 2)

theorem traceRead (x : Q) : (YMTransport.equiv x).val.trace.re / 2 = coord 0 x := by
  change (YMTransport.lift x).val.trace.re / 2 = coord 0 x
  simpa [τ] using halfTrace x

theorem action (U : E → Q) :
    -β * energy a b c d (config U) = -β * Fintype.card P + YMLiftCost.score a b c d β U := by
  have e (p : P) :
      (config U (a p) * (config U (b p) * ((config U (c p))⁻¹ * (config U (d p))⁻¹))).val.trace.re / 2 =
      YMProbeGauge.probe (a p) (b p) (c p) (d p) U := by
    unfold config YMProbeGauge.probe
    rw [← traceRead]
    simp only [map_mul, map_inv, mul_assoc]
  unfold energy YMLiftCost.score
  simp_rw [e]
  rw [Finset.sum_sub_distrib]
  simp only [Finset.sum_const, Finset.card_univ, nsmul_eq_mul, mul_one]
  ring

variable [Fintype E]
theorem configEmbedding : MeasurableEmbedding (config (E := E)) :=
  (Homeomorph.piCongrRight (fun _ : E => YMTransport.iso.toHomeomorph)).toMeasurableEquiv.measurableEmbedding

theorem configHaar (haar : Measure SU) [IsProbabilityMeasure haar] [Measure.IsHaarMeasure haar] :
    MeasurePreserving (config (E := E)) (YMHaar.normalized (E → Q)) (Measure.pi fun _ => haar) := by
  have h : YMHaar.normalized SU = haar :=
    (Measure.haarMeasure_eq_iff (YMHaar.whole SU) _).mpr measure_univ
  rw [← h, YMReference.haarPi]
  let F : (E → Q) ≃* (E → SU) := MulEquiv.piCongrRight fun _ => YMTransport.equiv
  have contF : Continuous F := continuous_pi fun i => YMTransport.cont.comp (continuous_apply i)
  exact MonoidHom.measurePreserving (f := F.toMonoidHom) contF F.surjective
    (by rw [measure_univ, measure_univ])

def matrixLaw (haar : Measure SU) : Measure (E → SU) :=
  YMMeasure.law (Measure.pi fun _ => haar) (fun V => -β * energy a b c d V)

theorem transportLaw (haar : Measure SU) [IsProbabilityMeasure haar] [Measure.IsHaarMeasure haar] :
    MeasurePreserving config (YMLiftCost.μ a b c d β) (matrixLaw a b c d β haar) :=
  tiltTransfer (configHaar haar) configEmbedding (YMLiftCost.score a b c d β)
    (fun V => -β * energy a b c d V) (-β * Fintype.card P) (action a b c d β)

theorem finiteMoment (haar : Measure SU) [IsProbabilityMeasure haar] [Measure.IsHaarMeasure haar]
    {n : ℕ} (insertions : Fin n → (E → SU) → ℂ) :
    (∫ U, ∏ i, insertions i (config U) ∂YMLiftCost.μ a b c d β) =
      ∫ V, ∏ i, insertions i V ∂matrixLaw a b c d β haar :=
  (transportLaw a b c d β haar).integral_comp configEmbedding (fun V => ∏ i, insertions i V)

#print axioms tiltTransfer
#print axioms traceRead
#print axioms action
#print axioms configEmbedding
#print axioms configHaar
#print axioms transportLaw
#print axioms finiteMoment
end YMCutoff
