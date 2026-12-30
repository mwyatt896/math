import Persist1308
set_option autoImplicit false
namespace Cov1320

def den (a b x : ℝ) := a^2+b^2-2*a*b*x

/-- u,v are kernel eigenvalues a,b raised to the temporal period.
Use u=aU, v=bV to allow vanishing eigenvalues. -/
def top (a b U V x : ℝ) := (a*U+b*V)*x - a*V - b*U

theorem transferMono (a b U V x y : ℝ) (h : x ≤ y)
    (order : 0 ≤ (a^2-b^2)*(a*U-b*V))
    (dx : 0 < den a b x) (dy : 0 < den a b y) :
    top a b U V x / den a b x ≤ top a b U V y / den a b y := by
  apply (div_le_div_iff₀ dx dy).mpr
  unfold top den
  linarith only [mul_nonneg (sub_nonneg.mpr h) order]

theorem orderedPowers (a b : ℝ) (ha : 0 ≤ a) (hb : 0 ≤ b) (n : ℕ) :
    0 ≤ (a^2-b^2)*(a*a^n-b*b^n) := by
  rw [← pow_succ',← pow_succ']
  rcases le_total a b with le|le
  · exact mul_nonneg_of_nonpos_of_nonpos
      (sub_nonpos.mpr (pow_le_pow_left₀ ha le _)) (sub_nonpos.mpr (pow_le_pow_left₀ ha le _))
  exact mul_nonneg (sub_nonneg.mpr (pow_le_pow_left₀ hb le _))
    (sub_nonneg.mpr (pow_le_pow_left₀ hb le _))

theorem boxBound {ι : Type} (I : Finset ι) (S : ι → ℝ) {v C : ℝ}
    (dom : ∀ i ∈ I, v ≤ S i) (budget : ∑ i ∈ I, S i ≤ C) :
    (I.card:ℝ)*v ≤ C := by
  have t := Finset.sum_le_sum dom
  rw [Finset.sum_const,nsmul_eq_mul] at t
  exact t.trans budget

theorem selectedLoss {loss total A B r χ δ : ℝ} (h : 0 < δ)
    (hne : 0 ≤ total)
    (residual : 16*r^2*total ≤ 13*loss) (hz : loss ≤ A-B)
    (var : A ≤ χ*total) (selected : δ*χ ≤ 12) :
    16*r^2*δ*A ≤ 156*(A-B) := by
  have v : δ*A ≤ 12*total := by
    linarith only [mul_le_mul_of_nonneg_left var h.le, mul_le_mul_of_nonneg_right selected hne]
  linarith only [mul_le_mul_of_nonneg_left v (sq_nonneg r), residual, hz]

#print axioms transferMono
#print axioms orderedPowers
#print axioms boxBound
#print axioms selectedLoss
end Cov1320
