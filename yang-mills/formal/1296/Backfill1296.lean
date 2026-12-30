import Cost1284
set_option autoImplicit false
open Finset
namespace Backfill1296
variable {ι : Type*} (I : Finset ι)

/-- Error bound for a symmetric perturbation of an arbitrary diagonal. -/
theorem defect (S : ι → ι → ℝ) (x : ι → ℝ) (symm : ∀ i j, S i j = S j i) :
    |∑ i ∈ I, ∑ j ∈ I, S i j * x i * x j| ≤
      ∑ i ∈ I, (∑ j ∈ I, |S i j|) * x i ^ 2 := by
  have h : ∀ i j, |S i j * x i * x j| ≤
      (|S i j| * x i ^ 2 + |S j i| * x j ^ 2) / 2 := by
    intro i j
    rw [abs_mul, abs_mul, ← symm i j]
    have a := mul_nonneg (abs_nonneg (S i j)) (sq_nonneg (|x i| - |x j|))
    rw [sub_sq, sq_abs, sq_abs] at a
    linarith
  calc
    _ ≤ ∑ i ∈ I, ∑ j ∈ I, (|S i j| * x i ^ 2 + |S j i| * x j ^ 2) / 2 := by
      apply (abs_sum_le_sum_abs _ _).trans
      refine sum_le_sum fun i _ => (abs_sum_le_sum_abs _ _).trans ?_
      exact sum_le_sum fun j _ => h i j
    _ = _ := by
      simp only [← sum_div, sum_add_distrib, sum_mul]
      rw [sum_comm (f := fun i j => |S j i| * x j ^ 2)]
      ring

theorem conditioning (S : ι → ι → ℝ) (d x : ι → ℝ) (ρ : ℝ)
    (symm : ∀ i j, S i j = S j i)
    (cap : ∀ i ∈ I, ∑ j ∈ I, |S i j| ≤ ρ * d i) :
    let D := ∑ i ∈ I, d i * x i ^ 2
    let Q := D + ∑ i ∈ I, ∑ j ∈ I, S i j * x i * x j
    (1-ρ)*D ≤ Q ∧ Q ≤ (1+ρ)*D := by
  have a := defect I S x symm
  have b : (∑ i ∈ I, (∑ j ∈ I, |S i j|) * x i ^ 2) ≤ ρ * (∑ i ∈ I, d i * x i ^ 2) := by
    rw [mul_sum]
    refine sum_le_sum fun i hi => ?_
    rw [← mul_assoc]
    exact mul_le_mul_of_nonneg_right (cap i hi) (sq_nonneg _)
  obtain ⟨lo,up⟩ := abs_le.mp (a.trans b)
  dsimp only
  constructor <;> linarith

/-- Coordinate stability with a rowwise residual. Symmetry is unnecessary. -/
theorem residual (S : ι → ι → ℝ) (d x : ι → ℝ) (ρ ε : ℝ)
    (hd : ∀ i ∈ I, 0 < d i)
    (cap : ∀ i ∈ I, ∑ j ∈ I, |S i j| ≤ ρ * d i)
    (hr : ∀ i ∈ I, |d i * x i + ∑ j ∈ I, S i j * x j| ≤ ε * d i)
    (hρ : ρ < 1) (i : ι) (hi : i ∈ I) :
    |x i| ≤ ε / (1-ρ) := by
  obtain ⟨k,hk,hm⟩ := exists_max_image I (fun j => |x j|) ⟨i,hi⟩
  have z := hd k hk
  have a : |∑ j ∈ I, S k j * x j| ≤ ρ * d k * |x k| := by
    apply (abs_sum_le_sum_abs _ _).trans
    apply le_trans _ (mul_le_mul_of_nonneg_right (cap k hk) (abs_nonneg (x k)))
    rw [sum_mul]
    refine sum_le_sum fun j hj => ?_
    rw [abs_mul]
    exact mul_le_mul_of_nonneg_left (hm j hj) (abs_nonneg _)
  have b := abs_sub (d k * x k + ∑ j ∈ I, S k j * x j) (∑ j ∈ I, S k j * x j)
  rw [add_sub_cancel_right, abs_mul, abs_of_pos z] at b
  apply (hm i hi).trans
  apply (le_div_iff₀ (sub_pos.mpr hρ)).mpr
  apply le_of_mul_le_mul_left _ z
  linarith only [b, a, hr k hk]

theorem isolate (a r x y : ℝ) :
    (a*x+a*r*y) - r*(a*r*x+a*y) = a*(1-r^2)*x := by ring

theorem pairBounds (a r : ℝ)
    (cases : (a = 49/782757789696 ∧ r = 1/20575296) ∨
             (a = 1/17179869184 ∧ r = 1/8503056)) :
    (1+r)/(1-r) ≤ 8503057/8503055 ∧
    1/18000000000 ≤ a*(1-r) ∧ 1/18000000000 ≤ a*(1-r^2) := by
  rcases cases with ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩ <;> norm_num

#print axioms defect
#print axioms conditioning
#print axioms residual
#print axioms isolate
#print axioms pairBounds
end Backfill1296
