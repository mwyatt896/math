import Gain1332
open scoped RealInnerProductSpace
namespace Pair1344
variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
theorem strict (T : E →ₗ[ℝ] E) (sym : ∀ x y, ⟪x,T y⟫ = ⟪T x,y⟫)
    (pos : ∀ x, x ≠ 0 → 0 < ⟪x,T x⟫)
    (upper : ∀ x, ⟪x,T x⟫ ≤ ⟪x,x⟫) (r : E) (h : r ≠ T r) :
    0 < ⟪r,T r⟫ - ⟪T r,T (T r)⟫ := by
  have p := pos (r - T r) (sub_ne_zero.mpr h)
  rw [map_sub, inner_sub_left, inner_sub_right, inner_sub_right, sym r (T r)] at p
  linarith [upper (T r)]
theorem score (b d : ℝ) (hb : 0 < b) (hd : 0 < d) :
    0 < 2*(b/d)*b - (b/d)^2*d := by
  have e : 2*(b/d)*b - (b/d)^2*d = b^2/d := by field_simp; ring
  rw [e]
  positivity
#print axioms strict
#print axioms score
end Pair1344
