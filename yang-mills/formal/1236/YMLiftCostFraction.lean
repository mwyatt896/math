import YMLiftCostEnergy

open MeasureTheory Function Finset YMRotations Metric
open scoped Quaternion
noncomputable section
namespace YMLiftCost

variable {E P I J : Type} [DecidableEq E] [Fintype P] [Fintype E] [Fintype I] [Fintype J]
variable (a b c d : P → E) (β : ℝ)

theorem energy_nonneg (j : E) (f : (E → Q) → ℝ) :
    0 ≤ energy a b c d β j f := integral_nonneg fun _ => sq_nonneg _

theorem cost (S : I → Square E) (κ : J → E) (w : I → J → ℝ)
    (pos : ∀ i j, 0 ≤ w i j) (budget : ∀ j, ∑ i, w i j ≤ 1)
    (rows : ∀ i, 2 + (1:ℝ)/6 ≤ ∑ j, w i j)
    (touch : ∀ i j, 0 < w i j → κ j ∈ edges (S i))
    (f : (E → Q) → ℝ) (hf : Continuous f) :
    13 / 6 * (∑ i, coeffSq a b c d β (S i) f) ≤ ∑ j, energy a b c d β (κ j) f := by
  rw [Finset.mul_sum]
  calc
    _ ≤ ∑ i, (∑ j, w i j) * coeffSq a b c d β (S i) f := by
      refine Finset.sum_le_sum fun i _ => ?_
      exact mul_le_mul_of_nonneg_right (by linarith [rows i])
        (div_nonneg (sq_nonneg _) (mass_pos a b c d β (S i)).le)
    _ ≤ _ := by
      simp only [Finset.sum_mul]
      rw [Finset.sum_comm]
      refine Finset.sum_le_sum fun j _ => ?_
      calc
        _ ≤ ∑ i, w i j * energy a b c d β (κ j) f := by
          refine Finset.sum_le_sum fun i _ => ?_
          rcases (pos i j).eq_or_lt with hz | hw
          · simp [← hz]
          exact mul_le_mul_of_nonneg_left
            (coefficientBound a b c d β (S i) (κ j) (touch i j hw) f hf) hw.le
        _ ≤ _ := by
          rw [← Finset.sum_mul]
          exact mul_le_of_le_one_left (energy_nonneg a b c d β (κ j) f) (budget j)

theorem fraction (S : I → Square E) (ι : I → E) (κ : J → E) (w : I → J → ℝ)
    (iv : Injective ι) (ie : Injective κ) (sep : ∀ i j, ι i ≠ κ j)
    (pos : ∀ i j, 0 ≤ w i j) (budget : ∀ j, ∑ i, w i j ≤ 1)
    (rows : ∀ i, 2 + (1:ℝ)/6 ≤ ∑ j, w i j)
    (visible : ∀ i, ι i ∈ edges (S i))
    (touch : ∀ i j, 0 < w i j → κ j ∈ edges (S i))
    (f : (E → Q) → ℝ) (hf : Continuous f) :
    (∑ i, coeffSq a b c d β (S i) f) ≤ 6 / 19 * ∑ j, energy a b c d β j f := by
  have hv : (∑ i, coeffSq a b c d β (S i) f) ≤ ∑ i, energy a b c d β (ι i) f :=
    sum_le_sum fun i _ => coefficientBound a b c d β (S i) (ι i) (visible i) f hf
  have hd : Disjoint (univ.image ι) (univ.image κ) := by
    refine Finset.disjoint_left.mpr ?_
    intro x hx hy
    obtain ⟨i,_,rfl⟩ := mem_image.mp hx
    obtain ⟨j,_,h⟩ := mem_image.mp hy
    exact sep i j h.symm
  have ht : (∑ i, energy a b c d β (ι i) f) + (∑ j, energy a b c d β (κ j) f)
      ≤ ∑ j, energy a b c d β j f := by
    have h := Finset.sum_le_sum_of_subset_of_nonneg
      (Finset.subset_univ (univ.image ι ∪ univ.image κ))
      (fun e _ _ => energy_nonneg a b c d β e f)
    rw [sum_union hd, sum_image iv.injOn, sum_image ie.injOn] at h
    exact h
  linarith [cost a b c d β S κ w pos budget rows touch f hf]

#print axioms energy_nonneg
#print axioms cost
#print axioms fraction
end YMLiftCost
