import Mathlib.Analysis.Complex.Trigonometric
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity

/-! Arithmetic backfill of the temporal test of §§1047 and 1063–1069,
with the global p as in §§1070, 1119 and 1126. The spatial cost S is an
input. Only the second (quadratic) temporal certificate is needed. -/
noncomputable section
namespace YMSectorTime

def G (t : ℝ) := t/(4+t^2/(6+t^2/(8+t^2/(10+t^2/12))))
def H (t : ℝ) := t/(6+t^2/(8+t^2/(10+t^2/(12+t^2/14))))

/-- A strict upper rounding of a square root at resolution 10⁻⁹. -/
def Round (u r : ℝ) : Prop :=
  0 ≤ r - 0.000000001 ∧ (r - 0.000000001)^2 ≤ u ∧ u < r^2

def Next (b a s t : ℝ) : Prop :=
  Round (26+10*a) s ∧ t-0.000000001 ≤ G (b*s) ∧ G (b*s) < t

def Chain (b p : ℝ) : Prop :=
  ∃ s₁ a₁ s₂ a₂ s₃ a₃ s₄ a₄ s₅ y : ℝ,
    Next b (G (6*b)) s₁ a₁ ∧ Next b a₁ s₂ a₂ ∧ Next b a₂ s₃ a₃ ∧ Next b a₃ s₄ a₄ ∧
    Round (26+10*a₄) s₅ ∧ Round (b^2*(26-2/(6+36*b^2/8)+10*H (b*s₅))) y ∧
    p = G y ∧ b/2 ≤ p ∧ p < 11/20

def V (b : ℝ) := 1/(4+36*b^2/(6+36*b^2/(8+36*b^2/10)))
def D (b p : ℝ) :=
  let u := b^2*(26+10*p)
  (1-0.289*b)/(4+u/(6+u/(8+36*b^2/10)))

def Feasible (k d v c : ℝ) : Prop :=
  0 < d ∧ 0 < v ∧ 0 < c ∧ c ≤ 1 ∧ c ≤ d ∧ c < k ∧
  (k+2-c)*d ≥ 2*v ∧ c*(k+2-v/d-c) ≤ k*d

theorem extend {k K d v c : ℝ} (le : k ≤ K) (ok : Feasible k d v c) :
    Feasible K d v c := by
  obtain ⟨hd,hv,hc,h1,hcd,hk,hv',hk'⟩ := ok
  exact ⟨hd,hv,hc,h1,hcd,hk.trans_le le,
    by nlinarith [mul_le_mul_of_nonneg_right le hd.le],
    by nlinarith [mul_nonneg (sub_nonneg.mpr le) (sub_nonneg.mpr hcd)]⟩

def Pass (b α S : ℝ) : Prop :=
  ∃ p c : ℝ, Chain b p ∧
    ∀ x : ℝ, 0 < x → x ≤ b * Real.cosh α →
      Feasible (3/x) (D b p) (V b) c ∧ S+2*x*(1-c)<3

theorem certify {b α S p c X s : ℝ}
    (mean : Chain b p) (upper : b * Real.cosh α ≤ X)
    (temporal : Feasible (3/X) (D b p) (V b) c)
    (total : s+2*X*(1-c) < 3) (hs : S ≤ s) : Pass b α S := by
  refine ⟨p,c,mean,fun x hx h => ?_⟩
  have hxX := h.trans upper
  have fe := extend (div_le_div_of_nonneg_left (by norm_num : (0:ℝ) ≤ 3) hx hxX) temporal
  have hc : c ≤ 1 := fe.2.2.2.1
  exact ⟨fe, by nlinarith [mul_nonneg (sub_nonneg.mpr hxX) (sub_nonneg.mpr hc)]⟩

#print axioms extend
#print axioms certify
end YMSectorTime
