import YMRotations
import Mathlib.Analysis.Calculus.ParametricIntegral
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Deriv
import Mathlib.Tactic.Ring
open MeasureTheory Metric YMRotations
open scoped Quaternion Topology
noncomputable section
namespace YMOrbit
local instance : MeasurableSpace Q := borel Q
local instance : BorelSpace Q := ⟨rfl⟩
local instance : CompactSpace Q := isCompact_iff_compactSpace.mp (isCompact_sphere _ _)

abbrev μ := YMHaar.normalized Q

/-- Left multiplication rotates the real coordinate and the chosen imaginary coordinate. -/
def raw (i : Fin 3) (t : ℝ) : ℍ :=
  ⟨Real.cos t, if i = 0 then Real.sin t else 0,
     if i = 1 then Real.sin t else 0, if i = 2 then Real.sin t else 0⟩

def rot (i : Fin 3) (t : ℝ) : Q :=
  ⟨raw i t, by
    apply mem_sphere_zero_iff_norm.mpr
    suffices h : ∀ x : ℍ, Quaternion.normSq x = 1 → ‖x‖ = 1 by
      apply h
      rw [Quaternion.normSq_def']
      fin_cases i <;> simp [raw]
    intro x hx
    have := Quaternion.normSq_eq_norm_mul_self x
    nlinarith [norm_nonneg x]⟩

def X (i : Fin 3) (t : ℝ) (q : Q) :=
  Real.cos t * coord 0 q - Real.sin t * coord i.succ q
def V (i : Fin 3) (t : ℝ) (q : Q) :=
  Real.sin t * coord 0 q + Real.cos t * coord i.succ q

theorem action (i : Fin 3) (t : ℝ) (q : Q) :
    coord 0 (rot i t * q) = X i t q ∧ coord i.succ (rot i t * q) = V i t q := by
  change ((rot i t).val * q.val).re = _ ∧ _
  fin_cases i <;> simp [coord, X, V] <;> constructor
  all_goals simp [rot, raw] <;> ring

theorem dx (i : Fin 3) (t : ℝ) (q : Q) :
    HasDerivAt (fun s => X i s q) (-V i t q) t := by
  unfold X V
  convert ((Real.hasDerivAt_cos t).mul_const (coord 0 q)).sub
    ((Real.hasDerivAt_sin t).mul_const (coord i.succ q)) using 1 <;> first | rfl | ring

theorem dv (i : Fin 3) (t : ℝ) (q : Q) :
    HasDerivAt (fun s => V i s q) (X i t q) t := by
  unfold X V
  convert ((Real.hasDerivAt_sin t).mul_const (coord 0 q)).add
    ((Real.hasDerivAt_cos t).mul_const (coord i.succ q)) using 1 <;> first | rfl | ring

def F (i : Fin 3) (k : ℕ) (t : ℝ) (q : Q) := X i t q ^ k * V i t q
def dF (i : Fin 3) (k : ℕ) (t : ℝ) (q : Q) :=
  X i t q ^ (k+1) - k * X i t q ^ (k-1) * V i t q ^ 2

theorem diff (i : Fin 3) (k : ℕ) (t : ℝ) (q : Q) :
    HasDerivAt (fun s => F i k s q) (dF i k t q) t := by
  unfold F dF
  convert ((dx i t q).pow k).mul (dv i t q) using 1 <;> first | rfl | (simp only [Pi.pow_apply]; ring)

theorem continuousF (i : Fin 3) (k : ℕ) (t : ℝ) : Continuous (F i k t) := by
  have h := continuous_coord 0
  have g := continuous_coord i.succ
  unfold F X V
  fun_prop

theorem continuousD (i : Fin 3) (k : ℕ) :
    Continuous (fun z : ℝ × Q => dF i k z.1 z.2) := by
  have h := continuous_coord 0
  have g := continuous_coord i.succ
  unfold dF X V
  fun_prop

theorem compactDiff {B : Type} [TopologicalSpace B] [CompactSpace B]
    [MeasurableSpace B] [BorelSpace B] (ν : Measure B) [IsFiniteMeasure ν]
    (f g : ℝ → B → ℝ) (cf : ∀ t, Continuous (f t))
    (cg : Continuous (fun z : ℝ × B => g z.1 z.2))
    (der : ∀ t q, HasDerivAt (fun s => f s q) (g t q) t)
    (v : ℝ) (same : ∀ t, (∫ q, f t q ∂ν) = v) : (∫ q, g 0 q ∂ν) = 0 := by
  let S := Set.Icc (-1:ℝ) 1
  have hc : IsCompact (S ×ˢ (Set.univ : Set B)) := isCompact_Icc.prod isCompact_univ
  obtain ⟨C,hC⟩ := hc.exists_bound_of_continuousOn (cg).continuousOn
  have hc0 : Continuous (g 0) :=
    (cg).comp (show Continuous (fun q : B => ((0:ℝ),q)) from continuous_const.prodMk continuous_id)
  have hd : HasDerivAt (fun t => ∫ q, f t q ∂ν) (∫ q, g 0 q ∂ν) 0 := by
    refine (hasDerivAt_integral_of_dominated_loc_of_deriv_le
      (μ := ν) (F := f) (F' := g) (bound := fun _ => C)
      (show S ∈ 𝓝 (0 : ℝ) from Icc_mem_nhds (by norm_num) (by norm_num))
      (Filter.Eventually.of_forall fun t => (cf t).aestronglyMeasurable)
      ((cf 0).integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _))
      hc0.aestronglyMeasurable ?_ (integrable_const _) ?_).2
    · exact Filter.Eventually.of_forall fun q t ht => hC (t,q) ⟨ht,Set.mem_univ _⟩
    · exact Filter.Eventually.of_forall fun q t _ => der t q
  rw [show (fun t => ∫ q, f t q ∂ν) = (fun _ : ℝ => v) from funext same] at hd
  exact hd.unique (hasDerivAt_const _ _)

set_option maxHeartbeats 1400000 in
theorem vanishes (i : Fin 3) (k : ℕ) : (∫ q, dF i k 0 q ∂μ) = 0 := by
  have he (t : ℝ) : (∫ q, F i k t q ∂μ) = ∫ q, coord 0 q ^ k * coord i.succ q ∂μ := by
    refine Eq.trans ?_ (YMQuaternion.translated (rot i t) (fun q => coord 0 q ^ k * coord i.succ q)
      (((continuous_coord 0).pow k).mul (continuous_coord i.succ)))
    apply integral_congr_ae
    filter_upwards with q
    rw [(action i t q).1, (action i t q).2]
    rfl
  exact compactDiff μ (F i k) (dF i k) (continuousF i k) (continuousD i k)
    (diff i k) _ he

#print axioms compactDiff
#print axioms action
#print axioms dx
#print axioms dv
#print axioms diff
#print axioms continuousF
#print axioms continuousD
#print axioms vanishes
end YMOrbit
