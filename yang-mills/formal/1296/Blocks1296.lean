import Join1284
set_option autoImplicit false
namespace Blocks1296

theorem update {ι : Type} (I : Finset ι) (c x : ι → ℝ) {a b e : ℝ}
    (hc : ∀ i ∈ I, 0 ≤ c i) (hr : ∑ i ∈ I, c i ≤ a)
    (hx : ∀ i ∈ I, x i ≤ b + e) (h : 0 ≤ b+e) :
    (∑ i ∈ I, c i * x i) ≤ a*b + a*e := by
  rw [← mul_add]
  calc
    _ ≤ ∑ i ∈ I, c i * (b+e) :=
      Finset.sum_le_sum fun i hi => mul_le_mul_of_nonneg_left (hx i hi) (hc i hi)
    _ ≤ _ := by rw [← Finset.sum_mul]; exact mul_le_mul_of_nonneg_right hr h

theorem sweepBarrier {a b x : ℝ} (ha : 0 < a) (hu : a < 1)
    (bound : ∀ n : ℕ, x ≤ b + a^n) : x ≤ b := by
  by_contra! h
  obtain ⟨k,hk⟩ := pow_unbounded_of_one_lt ((x-b)⁻¹) (one_lt_inv₀ ha |>.mpr hu)
  rw [inv_pow, inv_lt_inv₀ (by linarith) (by positivity)] at hk
  linarith [bound k]

theorem singular {r a C : ℝ} (ha : 0 < a)
    (bound : ∀ n : ℕ, r^n ≤ C * a^n) : r ≤ a := by
  by_contra! h
  obtain ⟨k,hk⟩ := pow_unbounded_of_one_lt C ((one_lt_div ha).mpr h)
  rw [div_pow, lt_div_iff₀ (by positivity)] at hk
  exact (bound k).not_gt hk

theorem separated {α f y o c e : ℝ} (h d : ℕ)
    (hy : 0 ≤ y)
    (near : f^2 ≤ (α^(2*h) * f) * y)
    (far : e ≤ α^(2*d)*o) (split : c = f + e) :
    c ≤ α^(2*h)*y + α^(2*d)*o := by
  have hpos : 0 ≤ α^(2*h) := by rw [pow_mul]; positivity
  rw [split]
  exact add_le_add (Uniform1284.overlap hy hpos near le_rfl) far

#print axioms update
#print axioms sweepBarrier
#print axioms singular
#print axioms separated
end Blocks1296
