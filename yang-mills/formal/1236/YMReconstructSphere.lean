import Mathlib.Analysis.SpecialFunctions.Pow.Deriv
import Mathlib.Analysis.Calculus.Deriv.MeanValue
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! The weighted one-dimensional comparison from §1106.
A nonnegative derivative with two equal endpoint values gives the same
contradiction as integration by parts, without requiring a bound on the
unweighted derivative at either singular end. -/
noncomputable section
open Set Filter Topology
namespace YMSphereFlux

def a (z : ℝ) := 1 - z^2
def w (t z : ℝ) := Real.exp (t*z) * (a z) ^ (3/2 : ℝ)
def flux (t h : ℝ) (v d : ℝ → ℝ) (z : ℝ) :=
  (w t z * a z) * (d z + h*t*v z) * v z

theorem aPos {z : ℝ} (hz : z ∈ Ioo (-1 : ℝ) 1) : 0 < a z := by
  unfold a
  nlinarith [mul_pos (sub_pos.mpr hz.2) (sub_pos.mpr hz.1)]

theorem aCont : Continuous a :=
  continuous_const.sub (continuous_id.pow 2)

theorem wCont (t : ℝ) : Continuous (w t) :=
  (continuous_const.mul continuous_id).rexp.mul
    (aCont.rpow_const (fun _ => Or.inr (by norm_num : (0:ℝ) ≤ 3/2)))

theorem aDeriv (z : ℝ) : HasDerivAt a (-2*z) z := by
  convert! ((hasDerivAt_id' z).pow 2).const_sub 1 using 1
  norm_num

theorem waDeriv (t z : ℝ) : HasDerivAt (fun y => w t y * a y)
    (w t z * (t * a z - 5*z)) z := by
  have ident (x : ℝ) : w t x * a x = Real.exp (t*x) * a x ^ (5/2:ℝ) := by
    unfold w
    rw [mul_assoc]
    by_cases hz : a x = 0
    · rw [hz, mul_zero, Real.zero_rpow (by norm_num : (5/2:ℝ) ≠ 0)]
    · rw [show (5/2:ℝ) = 3/2+1 by norm_num, Real.rpow_add_one hz]
  have hw := (((hasDerivAt_id' z).const_mul t).exp).mul
    ((aDeriv z).rpow_const (Or.inr (by norm_num : (1:ℝ) ≤ 5/2)))
  simp_rw [ident]
  convert! hw using 1
  rw [show (5/2:ℝ)-1 = 3/2 by norm_num]
  have hp : a z ^ (5/2:ℝ) = a z ^ (3/2:ℝ) * a z := by
    by_cases hz : a z = 0
    · rw [hz, mul_zero, Real.zero_rpow (by norm_num : (5/2:ℝ) ≠ 0)]
    · rw [show (5/2:ℝ) = 3/2+1 by norm_num, Real.rpow_add_one hz]
  rw [hp]
  unfold w
  ring

theorem fluxContinuous (t h : ℝ) (v d : ℝ → ℝ)
    (cv : ContinuousOn v (Icc (-1) 1)) (cd : ContinuousOn (fun z => a z * d z) (Icc (-1) 1)) :
    ContinuousOn (flux t h v d) (Icc (-1) 1) := by
  have e : flux t h v d =
      fun z => w t z * (a z * d z + a z * (h*t*v z)) * v z := by
    funext z
    unfold flux
    ring
  rw [e]
  exact ((wCont t).continuousOn.mul (cd.add
    (aCont.continuousOn.mul (continuousOn_const.mul cv)))).mul cv

theorem fluxBoundary (t h : ℝ) (v d : ℝ → ℝ) :
    flux t h v d (-1) = 0 ∧ flux t h v d 1 = 0 := by
  norm_num [flux, a]

/-- Exact square completion at one interior point of an eigenmode.
The extra potential P can include an angular barrier. -/
theorem fluxDeriv (t h lam P z dd : ℝ) (v d : ℝ → ℝ)
    (hv : HasDerivAt v (d z) z) (hd : HasDerivAt d dd z)
    (eigen : -a z*dd + (5*z-t*a z)*d z + (3+5*h*t*z+P)*v z = lam*v z) :
    HasDerivAt (flux t h v d)
      (w t z * (a z * (d z+h*t*v z)^2 + (3-lam+P+a z*t^2*h*(1-h))*v z^2)) z := by
  have hz := (((waDeriv t z).mul (hd.add (hv.const_mul (h*t)))).mul hv)
  convert! hz using 1
  have hh := congrArg (fun c => w t z * v z * c) eigen
  simp only [Pi.add_apply, Pi.mul_apply]
  linarith only [hh]

theorem comparison (t h lam : ℝ) (P v d dd : ℝ → ℝ) (h0 : 0 ≤ h) (h1 : h ≤ 1)
    (cv : ContinuousOn v (Icc (-1) 1)) (cd : ContinuousOn (fun z => a z * d z) (Icc (-1) 1))
    (hv : ∀ z ∈ Ioo (-1 : ℝ) 1, HasDerivAt v (d z) z)
    (hd : ∀ z ∈ Ioo (-1 : ℝ) 1, HasDerivAt d (dd z) z)
    (hp : ∀ z ∈ Ioo (-1 : ℝ) 1, 0 ≤ P z)
    (eigen : ∀ z ∈ Ioo (-1 : ℝ) 1,
      -a z*dd z + (5*z-t*a z)*d z + (3+5*h*t*z+P z)*v z = lam*v z)
    (active : ∃ z ∈ Ioo (-1 : ℝ) 1, v z ≠ 0) : 3 ≤ lam := by
  by_contra! bad
  let F := flux t h v d
  let G := fun z => w t z * (a z * (d z+h*t*v z)^2 +
    (3-lam+P z+a z*t^2*h*(1-h))*v z^2)
  have dF (z) (hz : z ∈ Ioo (-1 : ℝ) 1) : HasDerivAt F (G z) z :=
    fluxDeriv t h lam (P z) z (dd z) v d (hv z hz) (hd z hz) (eigen z hz)
  have pos (z) (hz : z ∈ Ioo (-1 : ℝ) 1) :
      0 ≤ G z ∧ (v z ≠ 0 → 0 < G z) := by
    have ha := aPos hz
    have hw : 0 < w t z := mul_pos (Real.exp_pos _) (Real.rpow_pos_of_pos ha _)
    have hP := hp z hz
    have hlam : 0 < 3-lam := sub_pos.mpr bad
    have hbar : 0 ≤ 1-h := sub_nonneg.mpr h1
    unfold G
    constructor
    · positivity
    · intro nn
      positivity
  have mono : MonotoneOn F (Icc (-1 : ℝ) 1) := by
    apply monotoneOn_of_hasDerivWithinAt_nonneg (convex_Icc _ _) (fluxContinuous t h v d cv cd)
      (f' := G)
    · rw [interior_Icc]
      exact fun z hz => (dF z hz).hasDerivWithinAt
    · rw [interior_Icc]
      exact fun z hz => (pos z hz).1
  obtain ⟨q,hq,nn⟩ := active
  have same : F =ᶠ[𝓝 q] (fun _ => 0) := by
    filter_upwards [Ioo_mem_nhds hq.1 hq.2] with y hy
    have left := mono (left_mem_Icc.mpr (by norm_num)) (Ioo_subset_Icc_self hy) hy.1.le
    have right := mono (Ioo_subset_Icc_self hy) (right_mem_Icc.mpr (by norm_num)) hy.2.le
    have hfl : F (-1) = 0 := (fluxBoundary t h v d).1
    have hfr : F 1 = 0 := (fluxBoundary t h v d).2
    exact le_antisymm (right.trans hfr.le) (hfl.ge.trans left)
  have zero := (hasDerivAt_const q (0:ℝ)).congr_of_eventuallyEq same
  exact (pos q hq).2 nn |>.ne' <| (dF q hq).unique zero

#print axioms aPos
#print axioms aCont
#print axioms wCont
#print axioms aDeriv
#print axioms waDeriv
#print axioms fluxContinuous
#print axioms fluxBoundary
#print axioms fluxDeriv
#print axioms comparison
end YMSphereFlux
