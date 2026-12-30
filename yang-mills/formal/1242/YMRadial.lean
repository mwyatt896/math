import YMMoment
import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus
import Mathlib.Analysis.SpecialFunctions.Sqrt
import Mathlib.Analysis.SpecialFunctions.ExpDeriv
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

noncomputable section
open MeasureTheory
namespace YMRadial
def density (t : ℝ) (k : ℕ) (x : ℝ) := x^k * Real.exp (t*x) * Real.sqrt (1-x^2)
def moment (t : ℝ) (k : ℕ) := ∫ x in (-1:ℝ)..1, density t k x
def prim (t : ℝ) (k : ℕ) (x : ℝ) := x^k * Real.exp (t*x) * Real.sqrt (1-x^2)^3
def rhs (t : ℝ) (k : ℕ) (x : ℝ) :=
  t * (density t k x - density t (k+2) x) + (k:ℝ)*density t (k-1) x -
    ((k:ℝ)+3)*density t (k+1) x

theorem derivative (t : ℝ) (k : ℕ) (x : ℝ) (hx : x ∈ Set.Ioo (-1:ℝ) 1) :
    HasDerivAt (prim t k) (rhs t k x) x := by
  have ha : 0 < 1-x^2 := by nlinarith [hx.1,hx.2]
  have hs := Real.sqrt_pos.mpr ha
  have h : HasDerivAt (fun y : ℝ => Real.sqrt (1-y^2)^3)
      (-3*x*Real.sqrt (1-x^2)) x := by
    have h0 := ((((hasDerivAt_id' x).pow 2).const_sub (1:ℝ)).sqrt ha.ne').pow 3
    convert h0 using 1 <;> try rfl
    norm_num
    field_simp
  have he := ((hasDerivAt_id' x).const_mul t).exp
  unfold prim
  convert (((hasDerivAt_id' x).pow k).mul he).mul h using 1 <;> try rfl
  unfold rhs density
  rw [show Real.sqrt (1-x^2)^3 = Real.sqrt (1-x^2)*(1-x^2) by
        rw [pow_succ, Real.sq_sqrt ha.le, mul_comm]]
  cases k with
  | zero => norm_num; ring
  | succ k => simp only [Pi.mul_apply, Pi.pow_apply, Nat.succ_sub_one, pow_succ, Nat.cast_succ]; ring

theorem recurrence (t : ℝ) (k : ℕ) :
    t*(moment t k - moment t (k+2)) + (k:ℝ)*moment t (k-1) =
      ((k:ℝ)+3)*moment t (k+1) := by
  have hi (n : ℕ) : IntervalIntegrable (density t n) volume (-1:ℝ) 1 :=
    (show Continuous (density t n) by unfold density; fun_prop).intervalIntegrable _ _
  have hp : Continuous (prim t k) := by unfold prim; fun_prop
  have hr : Continuous (rhs t k) := by unfold rhs density; fun_prop
  have eq := intervalIntegral.integral_eq_sub_of_hasDerivAt_of_le
    (show (-1:ℝ) ≤ 1 by norm_num) hp.continuousOn (derivative t k)
    (hr.intervalIntegrable _ _)
  have ends : prim t k 1 - prim t k (-1) = 0 := by norm_num [prim]
  rw [ends] at eq
  unfold rhs at eq
  have hs := (hi k).sub (hi (k+2))
  rw [intervalIntegral.integral_sub ((hs.const_mul t).add ((hi (k-1)).const_mul (k:ℝ)))
        ((hi (k+1)).const_mul ((k:ℝ)+3)),
      intervalIntegral.integral_add (hs.const_mul t) ((hi (k-1)).const_mul (k:ℝ)),
      intervalIntegral.integral_const_mul, intervalIntegral.integral_sub (hi k) (hi (k+2)),
      intervalIntegral.integral_const_mul, intervalIntegral.integral_const_mul] at eq
  exact sub_eq_zero.mp eq

#print axioms derivative
#print axioms recurrence

theorem integrable (t : ℝ) (k : ℕ) : IntervalIntegrable (density t k) volume (-1:ℝ) 1 :=
  (show Continuous (density t k) by unfold density; fun_prop).intervalIntegrable _ _

theorem mass_pos (t : ℝ) : 0 < moment t 0 := by
  refine intervalIntegral.intervalIntegral_pos_of_pos_on (integrable t 0) ?_ (by norm_num)
  intro x hx
  have ha : 0 < 1 - x^2 := by nlinarith [hx.1,hx.2]
  simp only [density, pow_zero, one_mul]
  exact mul_pos (Real.exp_pos _) (Real.sqrt_pos.mpr ha)

def normalized (t : ℝ) (k : ℕ) := moment t k / moment t 0

theorem valid (t : ℝ) : YMMoment.Valid t (normalized t) := by
  have hm := mass_pos t
  refine ⟨div_self hm.ne', div_nonneg ?_ hm.le, (div_le_one hm).mpr ?_, ?_⟩
  · apply intervalIntegral.integral_nonneg (by norm_num)
    intro x _
    unfold density
    positivity
  · apply intervalIntegral.integral_mono_on (by norm_num) (integrable t 16) (integrable t 0)
    intro x hx
    have h : x^16 ≤ (1:ℝ) := by
      calc
        _ ≤ |x|^16 := by rw [← abs_pow]; exact le_abs_self _
        _ ≤ 1 := pow_le_one₀ (abs_nonneg _) (abs_le.mpr hx)
    simp only [density, pow_zero]
    exact mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_right h (Real.exp_pos _).le)
      (Real.sqrt_nonneg _)
  · intro k _
    unfold normalized
    rw [← sub_div, ← mul_div_assoc, ← mul_div_assoc, ← mul_div_assoc, ← add_div,
        recurrence]

#print axioms integrable
#print axioms mass_pos
#print axioms valid
end YMRadial
