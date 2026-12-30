import Mathlib.MeasureTheory.Integral.Prod
import YMColumn
import YMRectangle

/-! Conditionally freeze the exterior of i,j. Write ν = μ ⊗ μ with μ the
one-link Haar probability, and p for the joint density of (i,j) relative
to ν. Group replicas by coordinate ((x,x'),(y,y')). The symmetric weighting
uses the minimum of the direct and crossed densities, avoiding division.
All integrations are Bochner integrals over compact spaces. -/
open MeasureTheory
noncomputable section
namespace YMSwap
variable {X : Type}
abbrev Quad (X : Type) := (X × X) × (X × X)
def first (z : Quad X) : X × X := (z.1.1,z.2.1)
def second (z : Quad X) : X × X := (z.1.2,z.2.2)
def cross (z : Quad X) : Quad X := (z.1,z.2.swap)
def pair (p : X × X → ℝ) (z : Quad X) := p (first z) * p (second z)
def symm (p : X × X → ℝ) (z : Quad X) := min (pair p z) (pair p (cross z))
def diag (h : X × X → ℝ) (z : Quad X) := h (first z) + h (second z)
def curl (h : X × X → ℝ) (z : Quad X) := diag h z - diag h (cross z)

theorem zero (f : X × X → ℝ) (p q : X → ℝ) (z : Quad X) :
    curl (fun x => (f x - p x.2) - (f x - q x.1)) z = 0 := by
  unfold curl diag first second cross
  simp only [Prod.fst_swap, Prod.snd_swap]
  ring

variable [TopologicalSpace X] [CompactSpace X] [MeasurableSpace X]
    [BorelSpace X] [SecondCountableTopology X] (μ : Measure X) [IsProbabilityMeasure μ]
abbrev two {Y : Type} [MeasurableSpace Y] (ν : Measure Y) := ν.prod ν

private theorem int {Y : Type} [TopologicalSpace Y] [CompactSpace Y]
    [MeasurableSpace Y] [BorelSpace Y] (ν : Measure Y) [IsFiniteMeasure ν]
    {f : Y → ℝ} (hf : Continuous f) : Integrable f ν :=
  hf.integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _)

theorem flip (F : Quad X → ℝ) (hf : Continuous F) :
    (∫ z, F (cross z) ∂two (two μ)) = ∫ z, F z ∂two (two μ) := by
  have hc : Continuous (fun z : Quad X => F (cross z)) := by
    unfold cross
    fun_prop
  rw [integral_prod _ (int _ hc), integral_prod _ (int _ hf)]
  apply integral_congr_ae
  filter_upwards with x
  exact integral_prod_swap (μ := μ) (ν := μ) (fun y => F (x,y))

theorem split (a b : X × X → ℝ) (ha : Continuous a) (hb : Continuous b) :
    (∫ z, a (first z) * b (second z) ∂two (two μ)) =
      (∫ x, a x ∂two μ) * (∫ x, b x ∂two μ) := by
  have hc : Continuous (fun z : Quad X => a (first z) * b (second z)) := by
    unfold first second
    fun_prop
  rw [integral_prod _ (int _ hc), integral_prod _ (int _ ha), integral_prod _ (int _ hb),
    ← integral_prod_mul]
  apply integral_congr_ae
  filter_upwards with x
  exact integral_prod_mul (μ := μ) (ν := μ) (fun y => a (x.1,y)) (fun y => b (x.2,y))

theorem diagSecond (p g : X × X → ℝ) (hp : Continuous p) (hg : Continuous g)
    (mass : (∫ x, p x ∂two μ) = 1) (mean : (∫ x, p x * g x ∂two μ) = 0) :
    (∫ z, pair p z * diag g z ^ 2 ∂two (two μ)) =
    2 * (∫ x, p x * g x ^ 2 ∂two μ) := by
  let a := fun x => p x * g x ^ 2
  let b := fun x => p x * g x
  have ha : Continuous a := hp.mul (hg.pow 2)
  have hb : Continuous b := hp.mul hg
  let A := fun z : Quad X => a (first z) * p (second z)
  let B := fun z : Quad X => p (first z) * a (second z)
  let C := fun z : Quad X => b (first z) * b (second z)
  have hA : Continuous A := by unfold A first second; fun_prop
  have hB : Continuous B := by unfold B first second; fun_prop
  have hC : Continuous C := by unfold C first second; fun_prop
  have eq : (fun z => pair p z * diag g z ^ 2) = fun z => A z + B z + 2 * C z := by
    funext z
    unfold A B C a b pair diag
    ring
  have hi : Integrable (fun z => A z + B z) (two (two μ)) := int _ (hA.add hB)
  have hj : Integrable (fun z => 2 * C z) (two (two μ)) := int _ (continuous_const.mul hC)
  rw [eq, integral_add hi hj,
      integral_add (int _ hA) (int _ hB), integral_const_mul]
  unfold A B C
  rw [split μ a p ha hp, split μ p a hp ha, split μ b b hb hb, mass]
  change (∫ x, b x ∂two μ) = 0 at mean
  rw [mean]
  unfold a
  ring

theorem symmCentered (p g : X × X → ℝ) (hp : Continuous p) (hg : Continuous g)
    (hpos : ∀ x, 0 ≤ p x) (mass : (∫ x, p x ∂two μ) = 1)
    (mean : (∫ x, p x * g x ∂two μ) = 0) :
    (∫ z, symm p z * curl g z ^ 2 ∂two (two μ)) ≤
    8 * (∫ x, p x * g x ^ 2 ∂two μ) := by
  let F := fun z => pair p z * diag g z ^ 2
  have hF : Continuous F := by unfold F pair diag first second; fun_prop
  have hG : Continuous (fun z => F (cross z)) := by unfold cross; fun_prop
  have ht : Continuous (fun z => symm p z * curl g z ^ 2) := by
    unfold curl symm pair diag first second cross
    fun_prop
  have pt (z : Quad X) : symm p z * curl g z ^ 2 ≤ 2 * (F z + F (cross z)) := by
    have pp (t) : 0 ≤ pair p t := mul_nonneg (hpos _) (hpos _)
    have hs : 0 ≤ symm p z := le_min (pp z) (pp _)
    have h1 : symm p z ≤ pair p z := min_le_left _ _
    have h2 : symm p z ≤ pair p (cross z) := min_le_right _ _
    unfold curl F
    linarith [mul_nonneg hs (sq_nonneg (diag g z + diag g (cross z))),
      mul_le_mul_of_nonneg_right h1 (sq_nonneg (diag g z)),
      mul_le_mul_of_nonneg_right h2 (sq_nonneg (diag g (cross z)))]
  have hh := integral_mono (int (two (two μ)) ht)
    (int _ (continuous_const.mul (hF.add hG))) pt
  simp only [Pi.mul_apply, Pi.add_apply] at hh
  rw [integral_const_mul, integral_add (int _ hF) (int _ hG), flip μ F hF] at hh
  unfold F at hh
  rw [diagSecond μ p g hp hg mass mean] at hh
  linarith

def density (S : X × X → ℝ) (x : X × X) := Real.exp (S x) / ∫ y, Real.exp (S y) ∂two μ

theorem densityInt (S h : X × X → ℝ) (hs : Continuous S) :
    (∫ x, density μ S x * h x ∂two μ) = ∫ x, h x ∂YMMeasure.law (two μ) S := by
  rw [YMLaw.integral_law (two μ) S hs h, ← integral_div]
  apply integral_congr_ae
  filter_upwards with x
  unfold density
  rw [div_mul_eq_mul_div, mul_comm (Real.exp _)]

/-- An independent-replica estimate, with centering. This improves the
four-term Cauchy estimate by a factor of two even for interacting laws. -/
theorem variance (S h : X × X → ℝ) (hs : Continuous S) (hh : Continuous h) :
    (∫ z, symm (density μ S) z * curl h z ^ 2 ∂two (two μ)) ≤
    8 * ((∫ x, h x ^ 2 ∂YMMeasure.law (two μ) S) -
      (∫ x, h x ∂YMMeasure.law (two μ) S)^2) := by
  let ν := YMMeasure.law (two μ) S
  letI : IsProbabilityMeasure ν := YMMeasure.probability (two μ) S hs
  let g := YMCov.center ν h
  have hg : Continuous g := hh.sub continuous_const
  have hp : Continuous (density μ S) := hs.rexp.div_const _
  have hpos (x) : 0 ≤ density μ S x :=
    div_nonneg (Real.exp_pos _).le (YMWeight.partition_pos (two μ) S hs).le
  have mass : (∫ x, density μ S x ∂two μ) = 1 := by
    unfold density
    rw [integral_div, div_self (YMWeight.partition_pos (two μ) S hs).ne']
  have mean : (∫ x, density μ S x * g x ∂two μ) = 0 := by
    rw [densityInt μ S g hs]
    change (∫ x, g x ∂ν) = 0
    unfold g YMCov.center
    rw [integral_sub (int ν hh) (integrable_const _)]
    simp
  have eq (z) : curl g z = curl h z := by
    unfold curl diag g YMCov.center
    ring
  have est := symmCentered μ _ _ hp hg hpos mass mean
  simp_rw [eq] at est
  rw [densityInt μ S (fun x => g x ^ 2) hs] at est
  have cv := YMCov.centeredProduct ν h h hh hh
  simp only [← sq] at cv
  change (∫ x, g x ^ 2 ∂ν) = _ at cv
  exact est.trans_eq (congrArg (fun t : ℝ => 8 * t) cv)

theorem pairEnergy (S r s : X × X → ℝ) (hs : Continuous S)
    (hr : Continuous r) (ht : Continuous s) :
    (∫ z, symm (density μ S) z * curl (r-s) z ^ 2 ∂two (two μ)) ≤
    16 * ((∫ x, r x ^ 2 ∂YMMeasure.law (two μ) S) +
      (∫ x, s x ^ 2 ∂YMMeasure.law (two μ) S)) := by
  let ν := YMMeasure.law (two μ) S
  letI : IsProbabilityMeasure ν := YMMeasure.probability (two μ) S hs
  have hi : Integrable (fun x => 2 * (r x ^ 2 + s x ^ 2)) ν :=
    int _ (continuous_const.mul ((hr.pow 2).add (ht.pow 2)))
  have hj : Integrable (fun x => (r-s) x ^ 2) ν := int _ ((hr.sub ht).pow 2)
  have H := integral_mono hj hi (fun x => by
    simp only [Pi.sub_apply]
    linarith [sq_nonneg (r x + s x)])
  have ir : Integrable (fun x => r x ^ 2) ν := int _ (hr.pow 2)
  have is : Integrable (fun x => s x ^ 2) ν := int _ (ht.pow 2)
  rw [integral_const_mul, integral_add ir is] at H
  refine (variance μ S (r-s) hs (hr.sub ht)).trans ?_
  unfold ν at H
  linarith [sq_nonneg (∫ x, (r-s) x ∂YMMeasure.law (two μ) S)]

#print axioms zero
#print axioms flip
#print axioms split
#print axioms diagSecond
#print axioms symmCentered
#print axioms densityInt
#print axioms variance
#print axioms pairEnergy
#print axioms int
end YMSwap
end
