import YMTensor
import YMTiltGap
import Mathlib.MeasureTheory.Constructions.Pi

open MeasureTheory TopologicalSpace Function
noncomputable section
namespace YMReference
variable {G : Type} [TopologicalSpace G] [CompactSpace G] [MeasurableSpace G]
  [BorelSpace G] [SecondCountableTopology G] [T2Space G]

theorem ic {X : Type} [TopologicalSpace X] [CompactSpace X] [MeasurableSpace X]
    [BorelSpace X] (ρ : Measure X) [IsFiniteMeasure ρ] {a : X → ℝ}
    (ha : Continuous a) : Integrable a ρ :=
  ha.integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _)

omit [SecondCountableTopology G] [T2Space G] in
theorem constFit (μ : Measure G) [IsProbabilityMeasure μ]
    (f : G → ℝ) (hf : Continuous f) (c : ℝ) :
    YMTensor.variance μ f ≤ ∫ x, (f x - c)^2 ∂μ := by
  have e : (fun x => (f x - c)^2) = fun x => (f x)^2 - (2*c)*f x + c^2 := by
    ext x
    ring
  unfold YMTensor.variance
  erw [e, integral_add ((ic μ (hf.pow 2)).sub ((ic μ hf).const_mul _)) (integrable_const _),
    integral_sub (ic μ (hf.pow 2)) ((ic μ hf).const_mul _), integral_const_mul,
    integral_const, probReal_univ, one_smul]
  simp only [Pi.pow_apply]
  nlinarith [sq_nonneg ((∫ x, f x ∂μ) - c)]

omit [SecondCountableTopology G] [T2Space G] in
theorem contVar {X : Type} [TopologicalSpace X] [CompactSpace X]
    [SecondCountableTopology X] [T2Space X]
    (μ : Measure G) [IsProbabilityMeasure μ] (f : X × G → ℝ) (hf : Continuous f) :
    Continuous (fun x => YMTensor.variance μ (fun y => f (x,y))) :=
  (YMTensor.avg μ _ (hf.pow 2)).sub ((YMTensor.avg μ _ hf).pow 2)

abbrev atLink {n : ℕ} (i : Fin (n+1)) (p : G × (Fin n → G)) : Fin (n+1) → G :=
  Fin.insertNth (α := fun _ => G) i p.1 p.2

omit [CompactSpace G] [MeasurableSpace G] [BorelSpace G] [SecondCountableTopology G]
  [T2Space G] in
theorem contAt {n : ℕ} (i : Fin (n+1)) : Continuous (atLink (G := G) i) := by
  apply continuous_pi
  rw [i.forall_iff_succAbove]
  refine ⟨?_, fun j => ?_⟩
  · simpa [atLink] using (continuous_fst : Continuous (fun p : G × (Fin n → G) => p.1))
  · simpa [atLink, Function.comp_def] using ((continuous_apply j).comp
      (continuous_snd : Continuous (fun p : G × (Fin n → G) => p.2)))

omit [TopologicalSpace G] [CompactSpace G] [BorelSpace G] [SecondCountableTopology G]
  [T2Space G] in
theorem split {n : ℕ} (μ : Fin (n+1) → Measure G) [∀ i, IsProbabilityMeasure (μ i)]
    (i : Fin (n+1)) (f : (Fin (n+1) → G) → ℝ) :
    (∫ x, f x ∂Measure.pi μ) = ∫ p, f (atLink i p)
        ∂(μ i).prod (Measure.pi fun j => μ (i.succAbove j)) :=
  ((measurePreserving_piFinSuccAbove μ i).symm.integral_comp' f).symm

/-- Efron–Stein bound for arbitrary continuous predictors missing their own coordinate. -/
theorem predict [Nonempty G] (n : ℕ) (μ : Fin n → Measure G) [∀ i, IsProbabilityMeasure (μ i)]
    (f : (Fin n → G) → ℝ) (hf : Continuous f) (g : Fin n → (Fin n → G) → ℝ)
    (hg : ∀ i, Continuous (g i)) (skip : ∀ i x u, g i (update x i u) = g i x) :
    YMTensor.variance (Measure.pi μ) f ≤
      ∫ x, ∑ i, (f x - g i x)^2 ∂Measure.pi μ := by
  induction n with
  | zero =>
    let z : Fin 0 → G := Fin.elim0
    have c : f = fun _ => f z := funext fun x => congrArg f (Subsingleton.elim x z)
    unfold YMTensor.variance
    rw [c]
    simp
  | succ n ih =>
    let i : Fin (n+1) := 0
    let ν := fun j => μ (i.succAbove j)
    let F := fun p : G × (Fin n → G) => f (atLink i p)
    let W := fun k (p : G × (Fin n → G)) => g k (atLink i p)
    have cf : Continuous F := hf.comp (contAt i)
    have cw (k) : Continuous (W k) := (hg k).comp (contAt i)
    let A := fun p => ∑ j, (F p - W (i.succAbove j) p)^2
    let B := fun p => (F p - W i p)^2
    have ca : Continuous A := continuous_finsetSum _ fun j _ => (cf.sub (cw _)).pow 2
    have cb : Continuous B := (cf.sub (cw _)).pow 2
    have hvar : YMTensor.variance (Measure.pi μ) f =
        YMTensor.variance ((μ i).prod (Measure.pi ν)) F := by
      unfold YMTensor.variance
      rw [split μ i (fun x => f x ^ 2), split μ i f]
    have hs : (fun p => ∑ k, (f (atLink i p) - g k (atLink i p))^2) =
        fun p => A p + B p := by
      funext p
      rw [Fin.sum_univ_succAbove _ i, add_comm]
    rw [hvar, split μ i, hs, integral_add (ic _ ca) (ic _ cb)]
    refine le_trans (YMTensor.tensor _ _ F cf) (add_le_add ?_ ?_)
    · rw [integral_prod A (ic _ ca)]
      apply integral_mono (ic _ (contVar _ F cf)) (ic _ (YMTensor.avg _ _ ca))
      intro x
      apply ih ν (fun y => F (x,y)) (cf.comp (continuous_const.prodMk continuous_id))
        (fun j y => W (i.succAbove j) (x,y))
        (fun j => (cw _).comp (continuous_const.prodMk continuous_id))
      intro j y u
      simp only [W, atLink, Fin.insertNth_update, skip]
    · rw [integral_prod_symm B (ic _ cb)]
      apply integral_mono (ic _ (contVar _ _ (cf.comp continuous_swap)))
        (ic _ (YMTensor.avg _ _ (cb.comp continuous_swap)))
      intro y
      let x₀ := Classical.choice (inferInstance : Nonempty G)
      have hc : ∀ x, W i (x, y) = W i (x₀,y) := by
        intro x
        simpa only [W, atLink, Fin.update_insertNth] using skip i (atLink i (x₀,y)) x
      change YMTensor.variance (μ i) (fun x => F (x,y)) ≤ ∫ x, (F (x,y) - W i (x,y))^2 ∂μ i
      simp_rw [hc]
      exact constFit _ _ (cf.comp (continuous_id.prodMk continuous_const)) _
#print axioms constFit
#print axioms contVar
#print axioms contAt
#print axioms split
#print axioms predict
#print axioms ic
end YMReference
