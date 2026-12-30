import YMReference

open MeasureTheory TopologicalSpace Function
noncomputable section
namespace YMReference
variable {G : Type} [TopologicalSpace G] [CompactSpace G] [MeasurableSpace G]
  [BorelSpace G] [SecondCountableTopology G] [T2Space G]

omit [SecondCountableTopology G] [T2Space G] in
theorem tiltZero (ρ : Measure G) [IsProbabilityMeasure ρ] (S f : G → ℝ)
    (hs : Continuous S) (hf : Continuous f) (c : ℝ)
    (hc : c = ∫ u, f u ∂YMMeasure.law ρ S) :
    (∫ u, (f u - c) * Real.exp (S u) ∂ρ) = 0 := by
  have he := hs.rexp
  simp only [sub_mul]
  erw [integral_sub (ic _ (hf.mul he)) ((ic _ he).const_mul _), integral_const_mul,
    hc, YMLaw.integral_law ρ S hs, div_mul_cancel₀ _ (YMWeight.partition_pos ρ S hs).ne',
    sub_self]

variable {n : ℕ} (μ : Fin (n+1) → Measure G) [∀ i, IsProbabilityMeasure (μ i)]
    (S f : (Fin (n+1) → G) → ℝ)

def predictor (i : Fin (n+1)) (x : Fin (n+1) → G) :=
  ∫ u, f (update x i u) ∂YMMeasure.law (μ i) (fun v => S (update x i v))

omit [TopologicalSpace G] [CompactSpace G] [BorelSpace G] [SecondCountableTopology G]
  [T2Space G] [∀ i, IsProbabilityMeasure (μ i)] in
theorem skip (i : Fin (n+1)) (x : Fin (n+1) → G) (u : G) :
    predictor μ S f i (update x i u) = predictor μ S f i x := by
  simp [predictor]

theorem contPredictor (hs : Continuous S) (hf : Continuous f) (i : Fin (n+1)) :
    Continuous (predictor μ S f i) := by
  let U := fun p : (Fin (n+1) → G) × G => update p.1 i p.2
  have hu : Continuous U := continuous_fst.update i continuous_snd
  have he := (hs.comp hu).rexp
  have e : predictor μ S f i = fun x =>
      (∫ u, f (U (x,u)) * Real.exp (S (U (x,u))) ∂μ i) /
      (∫ u, Real.exp (S (U (x,u))) ∂μ i) := by
    funext x
    exact YMLaw.integral_law _ _ (hs.comp (continuous_const.update i continuous_id)) _
  rw [e]
  refine (YMTensor.avg (μ i) _ ((hf.comp hu).mul he)).div (YMTensor.avg (μ i) _ he) ?_
  intro x
  exact (YMWeight.partition_pos (μ i) (fun u => S (update x i u))
    (hs.comp (continuous_const.update i continuous_id))).ne'

/-- Orthogonality under the tilted joint law, with an arbitrary test omitting i. -/
theorem orth (hs : Continuous S) (hf : Continuous f) (i : Fin (n+1))
    (t : (Fin (n+1) → G) → ℝ) (ht : Continuous t)
    (h : ∀ x u, t (update x i u) = t x) :
    (∫ x, t x * (f x - predictor μ S f i x) ∂YMMeasure.law (Measure.pi μ) S) = 0 := by
  rw [YMLaw.integral_law _ S hs, split μ i]
  let L := fun p : G × (Fin n → G) => t (atLink i p) *
    (f (atLink i p) - predictor μ S f i (atLink i p)) * Real.exp (S (atLink i p))
  have cl : Continuous L :=
    ((ht.mul (hf.sub (contPredictor μ S f hs hf i))).mul hs.rexp).comp (contAt i)
  rw [integral_prod_symm L (ic _ cl)]
  suffices e : (fun y => ∫ x, L (x,y) ∂μ i) = fun _ => (0:ℝ) by rw [e]; simp
  funext y
  let v := fun u => atLink i (u,y)
  have cv : Continuous v := (contAt i).comp (continuous_id.prodMk continuous_const)
  have mean (a) : predictor μ S f i (v a) =
      ∫ u, f (v u) ∂YMMeasure.law (μ i) (fun u => S (v u)) := by
    simp [predictor, v, atLink]
  let c := ∫ u, f (v u) ∂YMMeasure.law (μ i) (fun u => S (v u))
  have hz := tiltZero (μ i) (fun u => S (v u)) (fun u => f (v u))
    (hs.comp cv) (hf.comp cv) c rfl
  let a := Classical.choice (show Nonempty G from
    by exact (MeasureTheory.nonempty_of_isProbabilityMeasure (μ i)))
  have ht0 (u) : t (v u) = t (v a) := by
    simpa only [v, atLink, Fin.update_insertNth] using h (v a) u
  have ee : (fun x => L (x,y)) = fun u => t (v a) * ((f (v u) - c) * Real.exp (S (v u))) := by
    funext u
    change t (v u) * (f (v u) - predictor μ S f i (v u)) * Real.exp (S (v u)) = _
    rw [ht0, mean, mul_assoc]
  rw [ee, integral_const_mul, hz, mul_zero]

theorem pairing (hs : Continuous S) (hf : Continuous f) (c : ℝ) (i : Fin (n+1)) :
    (∫ x, (f x - c) * (f x - predictor μ S f i x) ∂YMMeasure.law (Measure.pi μ) S) =
      ∫ x, (f x - predictor μ S f i x)^2 ∂YMMeasure.law (Measure.pi μ) S := by
  let ν := YMMeasure.law (Measure.pi μ) S
  letI : IsProbabilityMeasure ν := YMMeasure.probability _ _ hs
  let p := predictor μ S f i
  have cp : Continuous p := contPredictor μ S f hs hf i
  have ho := orth μ S f hs hf i (fun x => p x - c) (cp.sub continuous_const)
    (fun x u => by rw [show p (update x i u) = p x from skip μ S f i x u])
  have he : (fun x => (f x - c) * (f x - p x)) =
      fun x => (p x - c) * (f x - p x) + (f x - p x)^2 := by ext x; ring
  rw [he]
  erw [integral_add (ic ν ((cp.sub (continuous_const (y := c))).mul (hf.sub cp)))
    (ic ν ((hf.sub cp).pow 2)), ho, zero_add]
  rfl

/-- A product probability tilted by a bounded interaction has the indicated floor
for the actual sum of heat-bath residuals. No assumption of tilted commutation. -/
theorem localFloor [Nonempty G] (hs : Continuous S) (hf : Continuous f)
    (B : ℝ) (hB : ∀ x, |S x| ≤ B) :
    let ν := YMMeasure.law (Measure.pi μ) S
    let r := fun i x => f x - predictor μ S f i x
    Real.exp (-2*B) * (∫ x, ∑ i, (r i x)^2 ∂ν) ≤
      ∫ x, (∑ i, r i x)^2 ∂ν := by
  intro ν r
  letI : IsProbabilityMeasure ν := YMMeasure.probability _ _ hs
  let c := ∫ x, f x ∂Measure.pi μ
  let F := YMCov.center (Measure.pi μ) f
  have cf : Continuous F := hf.sub continuous_const
  have cr (i) : Continuous (r i) := hf.sub (contPredictor μ S f hs hf i)
  refine YMTiltGap.localGap (Measure.pi μ) S hs B hB F
    (fun x => ∑ i, r i x) (fun x => ∑ i, (r i x)^2) cf
    (continuous_finsetSum _ (fun i _ => cr i))
    (continuous_finsetSum _ (fun i _ => (cr i).pow 2))
    (fun _ => Finset.sum_nonneg (fun _ _ => sq_nonneg _)) ?_ ?_
  · rw [YMTensor.centered (Measure.pi μ) _ hf]
    exact predict (n+1) μ f hf (predictor μ S f) (contPredictor μ S f hs hf) (skip μ S f)
  · simp only [Finset.mul_sum]
    rw [integral_finsetSum _ (f := fun i x => F x * r i x)
        (fun i _ => ic ν (cf.mul (cr i))),
      integral_finsetSum _ (f := fun i x => (r i x)^2)
        (fun i _ => ic ν ((cr i).pow 2))]
    exact Finset.sum_congr rfl fun i _ => pairing μ S f hs hf c i

#print axioms tiltZero
#print axioms skip
#print axioms contPredictor
#print axioms orth
#print axioms pairing
#print axioms localFloor
end YMReference
