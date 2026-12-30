import WyattColorGauss
noncomputable section
open MeasureTheory ProbabilityTheory
open scoped RealInnerProductSpace
namespace WyattColor

/-- Envelope for the running maximum m at fixed ultimate value u. -/
def budget (m u : ℝ) := u + |u-m|

theorem pair (m z u v : ℝ) (h : u + v = 2*z) :
    budget (max m z) u + budget (max m z) v ≤ budget m u + budget m v := by
  rcases le_total z m with e|e
  · rw [max_eq_left e]
  rw [max_eq_right e]
  unfold budget
  have hh := abs_add_le (u-m) (-(v-m))
  rw [abs_neg, show u-m + -(v-m) = u-v by ring] at hh
  have eq : |u-z|+|v-z|=|u-v| := by
    rw [show v-z=-(u-z) by linarith, abs_neg,
      show u-v=2*(u-z) by linarith,abs_mul,abs_of_nonneg (by norm_num : (0:ℝ)≤2)]
    ring
  linarith

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
  [FiniteDimensional ℝ E] [MeasurableSpace E] [BorelSpace E]

def peak (s : ℕ → E) : ℕ → E → ℝ
 | 0 => fun _ => 0
 | n+1 => fun g => max (peak s n g) ⟪s n,g⟫

omit [FiniteDimensional ℝ E] [MeasurableSpace E] [BorelSpace E] in
theorem peakNonneg (s : ℕ → E) (n : ℕ) (g : E) : 0 ≤ peak s n g := by
  induction n with
  | zero => exact le_rfl
  | succ n ih => exact ih.trans (le_max_left _ _)

theorem peakInt (s : ℕ → E) (n : ℕ) : Integrable (peak s n) (stdGaussian E) := by
  induction n with
  | zero => exact integrable_const _
  | succ n ih => exact ih.sup (IsGaussian.integrable_dual (stdGaussian E) (innerSL ℝ (s n)))

theorem budInt (s : ℕ → E) (n : ℕ) (z : E) :
    Integrable (fun g => budget (peak s n g) ⟪z,g⟫) (stdGaussian E) := by
  have u := IsGaussian.integrable_dual (stdGaussian E) (innerSL ℝ z)
  exact u.add (u.sub (peakInt s n)).abs

omit [FiniteDimensional ℝ E] [MeasurableSpace E] [BorelSpace E] in
theorem fixedPeak (s : ℕ → E) (n : ℕ) (R : E ≃ₗᵢ[ℝ] E)
    (h : ∀ i < n, R (s i) = s i) (g : E) :
    peak s n (R g) = peak s n g := by
  induction n with
  | zero => rfl
  | succ n ih =>
    have hx := R.inner_map_map (s n) g
    rw [h n n.lt_succ_self] at hx
    simp only [peak]
    rw [ih (fun i hi => h i (by omega)),hx]

theorem pairMean (R : E ≃ₗᵢ[ℝ] E) (f : E → ℝ) (hf : Integrable f (stdGaussian E)) :
    (∫ x, f x + f (R x) ∂stdGaussian E) = 2 * ∫ x, f x ∂stdGaussian E := by
  have mp : MeasurePreserving R (stdGaussian E) (stdGaussian E) :=
    ⟨R.continuous.measurable, stdGaussian_map R⟩
  have eq := integral_map mp.measurable.aemeasurable (show AEStronglyMeasurable f ((stdGaussian E).map R) by rw [mp.map_eq]; exact hf.aestronglyMeasurable)
  rw [mp.map_eq] at eq
  rw [integral_add hf (show Integrable (fun x => f (R x)) (stdGaussian E) from mp.integrable_comp_of_integrable hf),← eq,two_mul]

/-- Reflect Gaussian directions across the hyperplane orthogonal to the
unrevealed tail. Every earlier reading, including the newly offered one,
is fixed. The two ultimate readings average to that last offer. -/
theorem reflectStep (s : ℕ → E) (n : ℕ) (z : E)
    (orth : ∀ j ≤ n, ⟪z-s n,s j⟫ = 0) :
    (∫ g, budget (peak s (n+1) g) ⟪z,g⟫ ∂stdGaussian E) ≤
    ∫ g, budget (peak s n g) ⟪z,g⟫ ∂stdGaussian E := by
  let R := (Submodule.span ℝ ({z-s n} : Set E))ᗮ.reflection
  have fix : ∀ j < n+1, R (s j) = s j := fun j hj =>
    Submodule.reflection_mem_subspace_eq_self
      (Submodule.mem_orthogonal_singleton_iff_inner_right.mpr (orth j (by omega)))
  have neg : R (z-s n) = -(z-s n) :=
    Submodule.reflection_orthogonalComplement_singleton_eq_neg _
  let f := fun k g => budget (peak s k g) ⟪z,g⟫
  have hf (k : ℕ) : Integrable (fun g => f k g + f k (R g)) (stdGaussian E) :=
    (budInt s k z).add (MeasurePreserving.integrable_comp_of_integrable
      (show MeasurePreserving R (stdGaussian E) (stdGaussian E) from
        ⟨R.continuous.measurable,stdGaussian_map R⟩) (budInt s k z))
  apply le_of_mul_le_mul_left _ (by norm_num : (0:ℝ)<2)
  rw [← pairMean R (f (n+1)) (budInt s (n+1) z), ← pairMean R (f n) (budInt s n z)]
  apply integral_mono (hf _) (hf _)
  intro g
  dsimp only [f]
  rw [fixedPeak s _ _ fix, fixedPeak s n R (fun i hi => fix i (by omega)), peak]
  apply pair
  have u := R.inner_map_map (z-s n) g
  have w := R.inner_map_map (s n) g
  rw [neg,inner_neg_left,inner_sub_left,inner_sub_left] at u
  rw [fix n n.lt_succ_self] at w
  linarith only [u,w]

def width (s : ℕ → E) (n : ℕ) := scale * ∫ g, peak s n g ∂stdGaussian E

theorem widthBound (s : ℕ → E) (n : ℕ)
    (orth : ∀ i ≤ n, ∀ j ≤ i, ⟪s n - s i,s j⟫ = 0) :
    ‖s n‖ ≤ width s (n+1) ∧ width s (n+1) ≤ 2*‖s n‖ := by
  unfold width
  rw [← endpoint (s n)]
  constructor
  · apply mul_le_mul_of_nonneg_left _ scalePos.le
    have low := (integrable_const (μ:=stdGaussian E) (0:ℝ)).sup
      (IsGaussian.integrable_dual (stdGaussian E) (innerSL ℝ (s n)))
    exact integral_mono low (peakInt s (n+1))
      (fun g => max_le_max (peakNonneg s n g) le_rfl)
  have drop : ∀ i ≤ n+1,
      (∫ g, budget (peak s i g) ⟪s n,g⟫ ∂stdGaussian E) ≤
      ∫ g, budget 0 ⟪s n,g⟫ ∂stdGaussian E := by
    intro i
    induction i with
    | zero => exact fun _ => le_rfl
    | succ i ih =>
      intro hi
      exact (reflectStep s i (s n) (orth i (by omega))).trans (ih (by omega))
  rw [mul_left_comm]
  apply mul_le_mul_of_nonneg_left _ scalePos.le
  apply le_trans _ ((drop _ le_rfl).trans (le_of_eq ?_))
  · apply integral_mono (peakInt s (n+1)) (budInt s (n+1) (s n))
    intro g
    unfold budget
    linarith only [neg_le_abs (⟪s n,g⟫ - peak s (n+1) g)]
  · rw [← integral_const_mul]
    apply integral_congr_ae
    filter_upwards with g
    unfold budget
    rw [sub_zero]
    rcases le_total 0 ⟪s n,g⟫ with e|e
    · rw [abs_of_nonneg e,max_eq_right e,two_mul]
    · rw [abs_of_nonpos e,max_eq_left e]
      ring

#print axioms pair
#print axioms peakNonneg
#print axioms peakInt
#print axioms budInt
#print axioms fixedPeak
#print axioms pairMean
#print axioms reflectStep
#print axioms widthBound
end WyattColor
