import Info1284
import Uniform1284
set_option autoImplicit false
namespace Join1284
theorem variableLoss (z r : ℕ → ℝ) (n : ℕ)
    (lo : ∀ i < n, 0 ≤ z i)
    (risk : ∀ i < n, r i * z i ≤ z i - z (i+1)) :
    z n ≤ Real.exp (-(∑ i ∈ Finset.range n, r i)) * z 0 := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [Finset.sum_range_succ, neg_add, Real.exp_add, mul_comm _ (Real.exp (-r n)), mul_assoc]
    have he := mul_le_mul_of_nonneg_right (Real.add_one_le_exp (-r n)) (lo n (by omega))
    apply le_trans _ (mul_le_mul_of_nonneg_left
      (ih (fun i h => lo i (by omega)) (fun i h => risk i (by omega))) (Real.exp_pos _).le)
    linarith only [he, risk n (by omega)]

theorem joint (z e : ℕ → ℝ) (h d : ℕ) {a f y c o : ℝ}
    (ha : 0 ≤ a) (hy : 0 ≤ y) (hz : z 0 = f) (he : e 0 ≤ o)
    (near : ∀ i < h, (1-a)*z i ≤ z i - z (i+1))
    (far : ∀ i < d, e (i+1) ≤ a * e i)
    (pair : f^2 ≤ z h * y) (split : c ≤ f + e d) :
    c ≤ a^h * y + a^d * o := by
  have p := Info1284.shells z h (δ:=1-a) (by linarith) near
  rw [sub_sub_cancel, hz] at p
  exact split.trans (add_le_add (Uniform1284.overlap hy (pow_nonneg ha _) pair p)
    ((Uniform1284.propagate e ha d far).trans (mul_le_mul_of_nonneg_left he (pow_nonneg ha _))))
#print axioms variableLoss
#print axioms joint
end Join1284
