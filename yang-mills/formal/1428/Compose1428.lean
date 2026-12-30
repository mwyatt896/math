import Recur1416
set_option autoImplicit false
open scoped RealInnerProductSpace
namespace Compose1428
variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]

theorem twoProjections (x y z f p : E) (hy : ⟪x-y,y⟫ = 0)
    (hp : ⟪x-y,p⟫ = 0) (hz : ⟪y-z,z⟫ = 0) (hf : ⟪y-z,f⟫ = 0) :
    (‖x‖^2 - ‖z‖^2) + 2*‖z-f‖^2 ≤ 2*‖x-f‖^2 + 4*‖f-p‖^2 := by
  have h := Recur1416.sweepStep x y f hy p hp
  have u := Recur1416.sweepStep y z f hz f hf
  rw [sub_self, norm_zero] at u
  linarith

theorem nine (a b d r : ℝ) (t : ℕ → ℝ)
    (ha : (1-r)*a ≤ b)
    (hb : b ≤ 4 * ∑ i ∈ Finset.range 9, t i)
    (ht : ∀ i, t i ≤ d) (hr : r < 1) : a ≤ 36*d/(1-r) := by
  have u : (∑ i ∈ Finset.range 9, t i) ≤ ∑ _i ∈ Finset.range 9, d :=
    Finset.sum_le_sum fun i _ => ht i
  simp at u
  apply (le_div_iff₀ (by linarith : 0 < 1-r)).mpr
  linarith

#print axioms twoProjections
#print axioms nine
end Compose1428
