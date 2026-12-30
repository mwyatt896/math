import Mathlib.Analysis.InnerProductSpace.Basic
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! Joint second moments for a finite family. All bounds concern one family at a
time. No average upper bound over exteriors or density of the family is assumed. -/
noncomputable section
namespace YMJoint
open scoped RealInnerProductSpace
open Finset
variable {I E : Type*} [Fintype I] [DecidableEq I]
  [NormedAddCommGroup E] [InnerProductSpace ℝ E]

def energy (x : I → ℝ) : ℝ := ∑ i, x i ^ 2

/-- Ordered off-diagonal entries. -/
def off (A : I → I → ℝ) (i j : I) : ℝ := if i = j then 0 else A i j

def second (A : I → I → ℝ) : ℝ := ∑ i, ∑ j, off A i j ^ 2
def corr (A : I → I → ℝ) (x : I → ℝ) : ℝ :=
  ∑ i, ∑ j, off A i j * (x i * x j)

def gram (v : I → E) (i j : I) := ⟪v i, v j⟫

/-- The diagonal accounts for at least 1 / card I of the squared rank-one matrix. -/
theorem dyadic (x : I → ℝ) :
    (Fintype.card I : ℝ) * (∑ i, ∑ j, off (fun i j => x i * x j) i j ^ 2) ≤
    ((Fintype.card I : ℝ) - 1) * (energy x)^2 := by
  have he (i j : I) :
      off (fun i j => x i * x j) i j ^ 2 =
        x i ^ 2 * x j ^ 2 - (if i = j then (x i ^ 2)^2 else 0) := by
    by_cases h : i = j
    · subst j
      simp [off, sq]
    · simp [off, h, mul_pow]
  have hc := sum_mul_sq_le_sq_mul_sq (univ : Finset I) (fun _ => (1:ℝ))
    (fun i => x i ^ 2)
  simp only [one_mul, one_pow, sum_const, card_univ, nsmul_eq_mul, mul_one] at hc
  unfold energy
  simp only [he, sum_sub_distrib, sum_ite_eq, mem_univ, if_true, ← mul_sum, ← sum_mul]
  linarith

/-- Directional deviation from the diagonal, valid simultaneously in every direction. -/
theorem moment (A : I → I → ℝ) (x : I → ℝ) :
    (Fintype.card I : ℝ) * (corr A x)^2 ≤
      ((Fintype.card I : ℝ) - 1) * second A * (energy x)^2 := by
  let B : I → I → ℝ := fun i j => x i * x j
  have hc := sum_mul_sq_le_sq_mul_sq (univ : Finset (I × I))
    (fun p => off A p.1 p.2) (fun p => off B p.1 p.2)
  have hm (i j : I) : off A i j * off B i j = off A i j * (x i * x j) := by
    by_cases h : i = j <;> simp [off, B, h]
  simp only [Fintype.sum_prod_type, hm] at hc
  have hp : 0 ≤ second A := sum_nonneg fun _ _ => sum_nonneg fun _ _ => sq_nonneg _
  calc
    _ ≤ (Fintype.card I : ℝ) * (second A * ∑ i, ∑ j, off B i j ^ 2) :=
      mul_le_mul_of_nonneg_left hc (Nat.cast_nonneg _)
    _ = second A * ((Fintype.card I : ℝ) * ∑ i, ∑ j, off B i j ^ 2) := by ring
    _ ≤ second A * (((Fintype.card I : ℝ) - 1) * (energy x)^2) :=
      mul_le_mul_of_nonneg_left (dyadic x) hp
    _ = _ := by ring

theorem radius [Nonempty I] (A : I → I → ℝ) (ρ : ℝ) (hρ : 0 ≤ ρ)
    (bound : ((Fintype.card I : ℝ) - 1) * second A ≤ (Fintype.card I : ℝ) * ρ^2)
    (x : I → ℝ) : |corr A x| ≤ ρ * energy x := by
  have hp : (0:ℝ) < Fintype.card I := Nat.cast_pos.mpr Fintype.card_pos
  have he : 0 ≤ energy x := sum_nonneg fun _ _ => sq_nonneg _
  have hh := (moment A x).trans (mul_le_mul_of_nonneg_right bound (sq_nonneg (energy x)))
  rw [mul_assoc (Fintype.card I : ℝ) (ρ^2), ← mul_pow] at hh
  exact abs_le_of_sq_le_sq (le_of_mul_le_mul_left hh hp) (mul_nonneg hρ he)

theorem expansion (v : I → E) (x : I → ℝ) :
    ‖∑ i, x i • v i‖ ^ 2 = (∑ i, x i ^ 2 * ‖v i‖ ^ 2) + corr (gram v) x := by
  rw [← real_inner_self_eq_norm_sq, sum_inner]
  unfold corr
  rw [← sum_add_distrib]
  apply sum_congr rfl
  intro i _
  rw [inner_sum]
  have ht (j : I) : ⟪x i • v i, x j • v j⟫ =
      (if i = j then x i^2 * ‖v i‖ ^ 2 else 0) + off (gram v) i j * (x i * x j) := by
    rw [real_inner_smul_left, real_inner_smul_right]
    by_cases h : i = j
    · subst j
      simp [off, sq, mul_assoc]
    · simp [off, gram, h]
      ring
  simp only [ht, sum_add_distrib, sum_ite_eq, mem_univ, if_true]

theorem spectral [Nonempty I] (v : I → E) (unit : ∀ i, ‖v i‖ = 1)
    (ρ : ℝ) (hρ : 0 ≤ ρ)
    (bound : ((Fintype.card I : ℝ) - 1) * second (gram v) ≤ (Fintype.card I : ℝ) * ρ^2)
    (x : I → ℝ) :
    (1 - ρ) * energy x ≤ ‖∑ i, x i • v i‖ ^ 2 ∧
    ‖∑ i, x i • v i‖ ^ 2 ≤ (1 + ρ) * energy x := by
  have hr := abs_le.mp (radius (gram v) ρ hρ bound x)
  have he := expansion v x
  simp only [unit, one_pow, mul_one] at he
  change ‖∑ i, x i • v i‖ ^ 2 = energy x + corr (gram v) x at he
  constructor <;> linarith

/-- Bound the energy in all readings of one shared exterior residual. -/
theorem shared [Nonempty I] (v : I → E) (unit : ∀ i, ‖v i‖ = 1)
    (ρ : ℝ) (hρ : 0 ≤ ρ)
    (bound : ((Fintype.card I : ℝ) - 1) * second (gram v) ≤ (Fintype.card I : ℝ) * ρ^2)
    (s : E) :
    (∑ i, ⟪v i,s⟫ ^ 2) ≤ (1+ρ) * ‖s‖ ^ 2 := by
  let x : I → ℝ := fun i => ⟪v i,s⟫
  let u := ∑ i, x i • v i
  have he : ⟪u,s⟫ = energy x := by
    simp only [u, sum_inner, real_inner_smul_left, energy, x, sq]
  have hs := (spectral v unit ρ hρ bound x).2
  have hh := pow_le_pow_left₀ (abs_nonneg _) (abs_real_inner_le_norm u s) 2
  rw [sq_abs, he, mul_pow] at hh
  have hi : energy x ^ 2 ≤ (1 + ρ) * energy x * ‖s‖ ^ 2 :=
    hh.trans (mul_le_mul_of_nonneg_right hs (sq_nonneg _))
  change energy x ≤ (1+ρ) * ‖s‖ ^ 2
  have hx : 0 ≤ energy x := sum_nonneg fun _ _ => sq_nonneg _
  rcases hx.eq_or_lt with hz | hp
  · rw [← hz]
    exact mul_nonneg (by linarith) (sq_nonneg _)
  apply le_of_mul_le_mul_left _ hp
  linarith

#print axioms dyadic
#print axioms moment
#print axioms radius
#print axioms expansion
#print axioms spectral
#print axioms shared
end YMJoint

namespace YMJoint
open scoped RealInnerProductSpace
open Finset
variable {I E : Type*} [Fintype I] [DecidableEq I]
  [NormedAddCommGroup E] [InnerProductSpace ℝ E]

/-- Off-diagonal coherence controls the full moment. -/
theorem second_le (A : I → I → ℝ) (b : ℝ)
    (coh : ∀ i j, i ≠ j → |A i j| ≤ b) :
    second A ≤ (Fintype.card I : ℝ) * (((Fintype.card I : ℝ)-1) * b ^ 2) := by
  have hr (i : I) :
      ∑ j, off A i j ^ 2 ≤ ((Fintype.card I : ℝ)-1) * b ^ 2 := by
    calc
      _ ≤ ∑ j, (b ^ 2 - if i = j then b ^ 2 else 0) := by
        refine sum_le_sum fun j _ => ?_
        by_cases h : i = j
        · simp [off, h]
        · simpa [off, h] using pow_le_pow_left₀ (abs_nonneg _) (coh i j h) 2
      _ = _ := by
        simp [sum_sub_distrib]
        ring
  simpa [second] using sum_le_sum (s := (univ : Finset I)) (fun i _ => hr i)

/-- Six transverse squares share a single exterior link. -/
theorem six (v : Fin 6 → E) (unit : ∀ i, ‖v i‖ = 1)
    (b : ℝ) (hb : 0 ≤ b)
    (coh : ∀ i j, i ≠ j → |⟪v i, v j⟫| ≤ b) (s : E) :
    (∑ i, ⟪v i,s⟫ ^ 2) ≤ (1 + 5*b) * ‖s‖ ^ 2 := by
  apply shared v unit (5*b) (mul_nonneg (by norm_num) hb) _ s
  have h := second_le (gram v) b coh
  norm_num at h ⊢
  linarith

/-- Two private exterior residuals per visible link and one shared residual.
The represented readings match on all four edges. -/
theorem fraction (v r u w : Fin 6 → E) (s : E) (unit : ∀ i, ‖v i‖ = 1)
    (b : ℝ) (hb : 0 ≤ b)
    (coh : ∀ i j, i ≠ j → |⟪v i, v j⟫| ≤ b)
    (hr : ∀ i, ⟪v i,r i⟫ = ⟪v i,s⟫)
    (hu : ∀ i, ⟪v i,u i⟫ = ⟪v i,s⟫)
    (hw : ∀ i, ⟪v i,w i⟫ = ⟪v i,s⟫) :
    (4 + 15*b) * (∑ i, ⟪v i,r i⟫^2) ≤
      (1 + 5*b) * ((∑ i, ‖r i‖^2) + (∑ i, ‖u i‖^2) + (∑ i, ‖w i‖^2) + ‖s‖^2) := by
  have h (x : Fin 6 → E) (hx : ∀ i, ⟪v i,x i⟫ = ⟪v i,s⟫) :
      ∑ i, ⟪v i,s⟫^2 ≤ ∑ i, ‖x i‖^2 := by
    refine sum_le_sum fun i _ => ?_
    rw [← hx i]
    simpa [unit] using pow_le_pow_left₀ (abs_nonneg _) (abs_real_inner_le_norm (v i) (x i)) 2
  have hs := six v unit b hb coh s
  have hp : 0 ≤ 1 + 5*b := by linarith
  simp only [hr]
  linarith [mul_le_mul_of_nonneg_left (h r hr) hp, mul_le_mul_of_nonneg_left (h u hu) hp,
    mul_le_mul_of_nonneg_left (h w hw) hp]

#print axioms second_le
#print axioms six
#print axioms fraction
end YMJoint
