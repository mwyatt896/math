import WyattScaleNest
import Mathlib.Analysis.InnerProductSpace.Basic

/- A multiscale sufficient condition for positive erasure energy. Only the
first positive scale requires a direct lower bound on all centered signals.
At every later step, bound the new directions and their interaction with the
coarse part. The squared cross error can be of order one mesh spacing. -/
set_option autoImplicit false
noncomputable section
open YangMills
open scoped RealInnerProductSpace
namespace WyattYM.Scale
variable {g : GaugeGroup} (A : Selection g)

def budget (N : ℕ) (c L : ℝ) := c - L/6 + L/(2*(width A N:ℝ))

theorem initial (c L : ℝ) (hL : 0 ≤ L) : budget A 1 c L ≤ c := by
  have hb : (3 : ℝ) ≤ width A 1 := by exact_mod_cast widthLarge A 1 (by decide)
  have h : L/(2*(width A 1:ℝ)) ≤ L/6 := by
    gcongr
    linarith
  unfold budget
  linarith

theorem pays (N : ℕ) (c L : ℝ) (hL : 0 ≤ L) :
    budget A (N+1) c L + L*A.C.mesh (N+1) ≤ budget A N c L := by
  have hb : (0:ℝ) < width A N := by exact_mod_cast positive A N
  have hn : (0:ℝ) < width A (N+1) := by exact_mod_cast positive A (N+1)
  have hs : 3 * (width A N:ℝ) ≤ width A (N+1) := by exact_mod_cast growth A N
  have hm : A.C.mesh (N+1) = (width A (N+1):ℝ)⁻¹ := rfl
  unfold budget
  rw [hm]
  field_simp
  linarith only [mul_le_mul_of_nonneg_left hs hL]

theorem upper (N : ℕ) (hn : 0 < N) (c L : ℝ) (hL : 0 ≤ L) :
    budget A N c L ≤ c := by
  have hb : (3:ℝ) ≤ width A N := by exact_mod_cast widthLarge A N hn
  have h : L/(2*(width A N:ℝ)) ≤ L/6 := by
    gcongr
    linarith
  unfold budget
  linarith

theorem absorb {v e cross : ℝ} (hv : 0 ≤ v) (he : 0 ≤ e)
    (hc : cross^2 ≤ v*e) :
    -(v+e) ≤ 2*cross := by
  by_contra! z
  have h := pow_lt_pow_left₀ (show v+e < -(2*cross) by linarith)
    (add_nonneg hv he) (by decide : 2 ≠ 0)
  nlinarith only [h,hc,sq_nonneg (v-e)]

variable {G : Type*} [NormedAddCommGroup G]

def energy (U : Color → G) := ∑ i, ‖U i‖^2

variable [InnerProductSpace ℝ G]
def mixed (U V : Color → G) := ∑ i, ⟪U i, V i⟫

theorem split (U V : Color → G) :
    energy (U+V) = energy U + energy V + 2 * mixed U V := by
  simp only [energy,mixed,Pi.add_apply,norm_add_sq_real,Finset.sum_add_distrib,
    ← Finset.mul_sum]
  ring

/-- A first-scale estimate, two one-sided block comparisons, and control of
the mixed term. The fine and coarse spaces may differ. -/
theorem uniform {H F : ℕ → Type*} [∀ n, NormedAddCommGroup (H n)]
    [∀ n, NormedAddCommGroup (F n)] [∀ n, InnerProductSpace ℝ (F n)]
    (R : ∀ n, H n → Color → F n) (c D K σ : ℝ) (hD : 0 ≤ D) (hK : 0 ≤ K)
    (hσ : 0 ≤ σ) (start : ∀ x, c * ‖x‖^2 ≤ energy (R 1 x))
    (compare : ∀ n, 0 < n → ∀ x : H (n+1),
      ∃ (y : H n) (U V : Color → F (n+1)) (w : ℝ), 0 ≤ w ∧
        ‖x‖^2 = ‖y‖^2 + w ∧ R (n+1) x = U+V ∧
        energy (R n y) - D*A.C.mesh (n+1)*‖y‖^2 ≤ energy U ∧
        (c+σ)*w ≤ energy V ∧
        (mixed U V)^2 ≤ (σ*w) * (K*A.C.mesh (n+1)*‖y‖^2))
    (N : ℕ) (hn : 1 ≤ N) (x : H N) :
    (c - (D+K)/6) * ‖x‖^2 ≤ energy (R N x) := by
  have hL := add_nonneg hD hK
  have claim (m : ℕ) (hm : 1 ≤ m) (z : H m) :
      budget A m c (D+K) * ‖z‖^2 ≤ energy (R m z) := by
    induction m, hm using Nat.le_induction with
    | base =>
      exact (mul_le_mul_of_nonneg_right (initial A c _ hL) (sq_nonneg _)).trans (start z)
    | succ n pos ih =>
      obtain ⟨y,U,V,w,hw,dist,eq,low,high,gram⟩ := compare n pos z
      have mesh : 0 ≤ A.C.mesh (n+1) := by unfold WilsonFamily.mesh; positivity
      have h := absorb (mul_nonneg hσ hw) (mul_nonneg (mul_nonneg hK mesh) (sq_nonneg _)) gram
      have coarse := mul_le_mul_of_nonneg_right (pays A n c _ hL) (sq_nonneg ‖y‖)
      have fine := mul_le_mul_of_nonneg_right (upper A (n+1) (by omega) c _ hL) hw
      rw [dist,eq,split]
      linarith only [coarse,fine,low,high,h,ih y]
  have hp : 0 ≤ (D+K)/(2*(width A N:ℝ)) := by positivity
  exact (mul_le_mul_of_nonneg_right (le_add_of_nonneg_right hp)
    (sq_nonneg ‖x‖)).trans (claim N hn x)

#print axioms initial
#print axioms pays
#print axioms upper
#print axioms absorb
#print axioms split
#print axioms uniform
end WyattYM.Scale
