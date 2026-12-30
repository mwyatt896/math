import Dual1320
set_option autoImplicit false
noncomputable section
open scoped RealInnerProductSpace
namespace Refine1332
variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]

def score (f x : E) := 2 * ⟪x,f⟫ - ‖x‖^2

theorem step (f x u : E) (a : ℝ) :
    score f (x + a • u) - score f x = 2*a*⟪u,f-x⟫ - a^2*‖u‖^2 := by
  unfold score
  rw [inner_add_left, real_inner_smul_left, norm_add_sq_real, real_inner_smul_right,
    real_inner_comm u x, norm_smul,mul_pow,Real.norm_eq_abs,sq_abs,inner_sub_right]
  ring

theorem line (f x u : E) (a : ℝ) (hu : 0 < ‖u‖^2) :
    score f (x + a • u) - score f x + (a*‖u‖^2-⟪u,f-x⟫)^2 / ‖u‖^2 =
    ⟪u,f-x⟫^2 / ‖u‖^2 := by
  rw [step]
  have h : ‖u‖ ≠ 0 := by intro h; rw [h] at hu; norm_num at hu
  field_simp
  ring

/-- Orient u so the observed correlation is nonnegative. -/
theorem safe (f x u : E) {m B : ℝ} (hm : 0 ≤ m) (hb : 0 < B)
    (lo : m ≤ ⟪u,f-x⟫) (up : ‖u‖^2 ≤ B) :
    m^2 ≤ B * (score f (x + (m/B) • u) - score f x) := by
  rw [step]
  field_simp
  linarith only [mul_le_mul_of_nonneg_left lo (mul_nonneg hm hb.le),
    mul_le_mul_of_nonneg_left up (sq_nonneg m)]

theorem comparator {ι : Type} (I : Finset ι) (U : ι → E) (w : ι → ℝ)
    (f x y : E) (hy : y-x = ∑ i ∈ I, w i • U i)
    {R M : ℝ} (hR : ∑ i ∈ I, |w i| ≤ R) (hM : 0 ≤ M)
    (cap : ∀ i ∈ I, |⟪U i,f-x⟫| ≤ M) :
    score f y - score f x ≤ 2*R*M := by
  have b : ⟪y-x,f-x⟫ ≤ R*M := by
    rw [hy,sum_inner]
    apply le_trans _ (mul_le_mul_of_nonneg_right hR hM)
    rw [Finset.sum_mul]
    apply Finset.sum_le_sum
    intro i hi
    rw [real_inner_smul_left]
    exact (le_abs_self _).trans (by rw [abs_mul]; exact mul_le_mul_of_nonneg_left (cap i hi) (abs_nonneg _))
  have e := step f x (y-x) 1
  rw [one_smul,show x + (y-x) = y by abel] at e
  linarith only [e,b,sq_nonneg ‖y-x‖]
#print axioms step
#print axioms line
#print axioms safe
#print axioms comparator


theorem stop (s m : ℕ → ℝ) (n : ℕ) (hn : 0 < n)
    {B R δ d T : ℝ} (hB : 0 < B) (hR : 0 ≤ R) (hd : 0 ≤ d)
    (gain : ∀ i < n, (m i)^2 ≤ B*(s (i+1)-s i))
    (compare : ∀ i < n, T-s i ≤ 2*R*(m i+δ))
    (budget : B*(s n-s 0) ≤ n*d^2) :
    T-s n ≤ 2*R*(d+δ) := by
  have mono : ∀ i ≤ n, s i ≤ s n := by
    intro i hi
    have aux : ∀ j, j ≤ n → i ≤ j → s i ≤ s j := by
      intro j h
      induction j with
      | zero =>
        intro ij
        have eq : i=0 := by omega
        rw [eq]
      | succ j ih =>
        intro ij
        by_cases eq : i = j+1
        · rw [eq]
        apply le_trans (ih (by omega) (by omega))
        apply le_of_mul_le_mul_left _ hB
        linarith only [sq_nonneg (m j),gain j (by omega)]
    exact aux n le_rfl hi
  by_contra! bad
  have large : ∀ i < n, d < m i := by
    intro i hi
    by_contra! tiny
    have p := mul_le_mul_of_nonneg_left (add_le_add_left tiny δ) (show 0 ≤ 2*R by positivity)
    linarith only [bad,compare i hi,mono i hi.le,p]
  have bound : ∀ k ≤ n, 0 < k → (k:ℝ)*d^2 < B*(s k-s 0) := by
    intro k
    induction k with
    | zero => simp
    | succ k ih =>
      intro hk _
      have hh : d^2 < (m k)^2 := by nlinarith [large k hk]
      have p := hh.trans_le (gain k hk)
      rw [Nat.cast_succ]
      by_cases h : k=0
      · subst k; simpa using p
      linarith only [ih (by omega) (by omega),p]
  exact (bound n le_rfl hn).not_ge budget
#print axioms stop
end Refine1332

