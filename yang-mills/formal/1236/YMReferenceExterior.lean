import YMReferenceWilson
open MeasureTheory TopologicalSpace Function Finset
noncomputable section
namespace YMReference
variable {Y X : Type} [TopologicalSpace Y] [CompactSpace Y] [MeasurableSpace Y]
  [BorelSpace Y] [SecondCountableTopology Y] [T2Space Y]
  [TopologicalSpace X] [CompactSpace X] [MeasurableSpace X]
  [BorelSpace X] [SecondCountableTopology X] [T2Space X]

omit [T2Space X] in
theorem integrateExterior (η : Measure Y) [IsProbabilityMeasure η]
    (ρ : Measure X) [IsProbabilityMeasure ρ]
    (A D R : Y × X → ℝ) (ha : Continuous A) (hd : Continuous D) (hr : Continuous R)
    (g : ℝ) (fiber : ∀ y, g * (∫ x, D (y,x) ∂YMMeasure.law ρ (fun x => A (y,x))) ≤
      ∫ x, R (y,x) ∂YMMeasure.law ρ (fun x => A (y,x))) :
    g * (∫ z, D z ∂YMMeasure.law (η.prod ρ) A) ≤ ∫ z, R z ∂YMMeasure.law (η.prod ρ) A := by
  rw [YMLaw.integral_law _ A ha, YMLaw.integral_law _ A ha, ← mul_div_assoc]
  apply div_le_div_of_nonneg_right _ (YMWeight.partition_pos _ _ ha).le
  let C := fun z => g * (D z * Real.exp (A z))
  let B := fun z => R z * Real.exp (A z)
  have cc : Continuous C := continuous_const.mul (hd.mul ha.rexp)
  have cb : Continuous B := hr.mul ha.rexp
  rw [← integral_const_mul, integral_prod C (ic _ cc), integral_prod B (ic _ cb)]
  apply integral_mono (ic _ (YMTensor.avg ρ C cc)) (ic _ (YMTensor.avg ρ B cb))
  intro y
  have hy : Continuous (fun x => A (y,x)) := ha.comp (continuous_const.prodMk continuous_id)
  have h := fiber y
  rw [YMLaw.integral_law _ _ hy, YMLaw.integral_law _ _ hy, ← mul_div_assoc,
    div_le_div_iff_of_pos_right (YMWeight.partition_pos ρ _ hy)] at h
  change (∫ x, g * (D (y,x) * Real.exp (A (y,x))) ∂ρ) ≤ _
  rw [integral_const_mul]
  exact h

variable {G : Type} [Group G] [TopologicalSpace G] [IsTopologicalGroup G]
  [CompactSpace G] [MeasurableSpace G] [BorelSpace G] [SecondCountableTopology G]
  [T2Space G]

omit [MeasurableSpace Y] [BorelSpace Y] in
theorem contResidual (A f : Y × (Fin 4 → G) → ℝ)
    (ha : Continuous A) (hf : Continuous f) (i : Fin 4) :
    Continuous (fun z : Y × (Fin 4 → G) =>
      faceResidual (fun x => A (z.1,x)) (fun x => f (z.1,x)) i z.2) := by
  let U := fun p : (Y × (Fin 4 → G)) × G => (p.1.1, update p.1.2 i p.2)
  have hu : Continuous U := continuous_fst.fst.prodMk
    (continuous_fst.snd.update i continuous_snd)
  let m := YMHaar.normalized G
  let F := fun z => (∫ u, f (U (z,u)) * Real.exp (A (U (z,u))) ∂m) /
      (∫ u, Real.exp (A (U (z,u))) ∂m)
  have he := (ha.comp hu).rexp
  have c (z) : Continuous (fun u => A (U (z,u))) :=
    (ha.comp hu).comp (continuous_const.prodMk continuous_id)
  have cf : Continuous F := (YMTensor.avg m _ ((hf.comp hu).mul he)).div
    (YMTensor.avg m _ he) (fun z => (YMWeight.partition_pos m _ (c z)).ne')
  refine (hf.sub cf).congr ?_
  intro z
  exact congrArg (f z - ·) (YMLaw.integral_law m _ (c z) (fun u => f (U (z,u)))).symm

/-- Integrate the four-link estimate against a joint tilted measure.
The exterior population η may be any probability on the stated compact space. -/
theorem integrated {P : Type} [Fintype P] (η : Measure Y) [IsProbabilityMeasure η]
    (tr : G → ℝ) (hc : Continuous tr) (bound : ∀ u, |tr u| ≤ 1) (β : ℝ)
    (T : P → Y × (Fin 4 → G) → ℝ) (ht : ∀ p, Continuous (T p)) (k : P → Fin 4)
    (one : ∀ p y x z, x (k p) = z (k p) → T p (y,x) = T p (y,z))
    (f : Y × (Fin 4 → G) → ℝ) (hf : Continuous f) :
    let A := fun z => faceS tr β z.2 + ∑ p, T p z
    let ν := YMMeasure.law (η.prod (YMHaar.normalized (Fin 4 → G))) A
    let r := fun i (z : Y × (Fin 4 → G)) =>
      faceResidual (fun x => A (z.1,x)) (fun x => f (z.1,x)) i z.2
    Real.exp (-2*|β|) * (∫ z, ∑ i, (r i z)^2 ∂ν) ≤
      ∫ z, (∑ i, r i z)^2 ∂ν := by
  intro A ν r
  have hs : Continuous (faceS tr β) := continuous_const.mul
    (hc.comp (YMAction.continuous_plaquette (0 : Fin 4) 1 2 3))
  have ha : Continuous A := (hs.comp continuous_snd).add
    (continuous_finsetSum _ fun p _ => ht p)
  have cr (i) : Continuous (r i) := contResidual _ _ ha hf i
  refine integrateExterior η _ A (fun z => ∑ i, (r i z)^2) (fun z => (∑ i, r i z)^2)
    ha (continuous_finsetSum _ fun i _ => (cr i).pow 2)
    ((continuous_finsetSum _ fun i _ => cr i).pow 2) _ ?_
  intro y
  exact frozen tr hc bound β (fun p x => T p (y,x))
    (fun p => (ht p).comp (continuous_const.prodMk continuous_id)) k (fun p => one p y)
    (fun x => f (y,x)) (hf.comp (continuous_const.prodMk continuous_id))

#print axioms integrateExterior
#print axioms contResidual
#print axioms integrated
end YMReference
