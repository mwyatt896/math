import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

namespace YMNegative

/-- Symmetric 4 by 4 form with every off-diagonal entry equal to -a. -/
def form (a d₁ d₂ d₃ d₄ x y z w : ℝ) : ℝ :=
  d₁*x^2 + d₂*y^2 + d₃*z^2 + d₄*w^2 -
  2*a*(x*y+x*z+x*w+y*z+y*w+z*w)

def PSD (a d₁ d₂ d₃ d₄ : ℝ) : Prop :=
  ∀ x y z w, 0 ≤ form a d₁ d₂ d₃ d₄ x y z w

theorem trace_floor {a d₁ d₂ d₃ d₄ : ℝ} (h : PSD a d₁ d₂ d₃ d₄) :
    12*a ≤ d₁+d₂+d₃+d₄ := by
  have test := h 1 1 1 1
  unfold form at test
  linarith

theorem simplex_identity (a x y z w : ℝ) :
    form a (3*a) (3*a) (3*a) (3*a) x y z w =
      a*((x-y)^2+(x-z)^2+(x-w)^2+(y-z)^2+(y-w)^2+(z-w)^2) := by
  unfold form
  ring

theorem simplex_psd {a : ℝ} (ha : 0 ≤ a) : PSD a (3*a) (3*a) (3*a) (3*a) := by
  intro x y z w
  rw [simplex_identity]
  apply mul_nonneg ha
  linarith [sq_nonneg (x-y), sq_nonneg (x-z), sq_nonneg (x-w),
    sq_nonneg (y-z), sq_nonneg (y-w), sq_nonneg (z-w)]

theorem attain {a : ℝ} (ha : 0 ≤ a) :
    ∃ d₁ d₂ d₃ d₄, PSD a d₁ d₂ d₃ d₄ ∧ d₁+d₂+d₃+d₄ = 12*a := by
  exact ⟨3*a, 3*a, 3*a, 3*a, simplex_psd ha, by ring⟩

#print axioms trace_floor
#print axioms simplex_identity
#print axioms simplex_psd
#print axioms attain
end YMNegative
