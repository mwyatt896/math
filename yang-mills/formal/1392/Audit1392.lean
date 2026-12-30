import Gain1332
set_option autoImplicit false
open scoped RealInnerProductSpace
namespace Audit1392
variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E] [CompleteSpace E]

theorem trial (f p g : E) (h : ⟪p - g, f - p⟫ = 0) :
    ‖f - p‖ ^ 2 ≤ ‖f - g‖ ^ 2 := by
  have e : f - g = (p - g) + (f - p) := by abel
  rw [e, norm_add_sq_real, h]
  nlinarith [sq_nonneg ‖p-g‖]

theorem returnSlice (f g : E) (V : Submodule ℝ E) [V.HasOrthogonalProjection]
    (W : Submodule ℝ E) [W.HasOrthogonalProjection]
    (same : V.starProjection f = W.starProjection f) (hg : g ∈ W) :
    ⟪f, f - V.starProjection f⟫ ≤ ‖f - g‖ ^ 2 := by
  rw [same]
  have hp := W.starProjection_apply_mem f
  have o := Submodule.sub_starProjection_mem_orthogonal (K:=W) f
  have e : ⟪f, f - W.starProjection f⟫ = ‖f - W.starProjection f‖ ^ 2 := by
    have a := (Submodule.mem_orthogonal W _).mp o _ hp
    rw [← real_inner_self_eq_norm_sq, inner_sub_left, a, sub_zero]
  rw [e]
  exact trial _ _ _ ((Submodule.mem_orthogonal W _).mp o _ (W.sub_mem hp hg))

theorem comparison (f g : E) (V W : Fin 9 → Submodule ℝ E)
    [∀ i, (V i).HasOrthogonalProjection] [∀ i, (W i).HasOrthogonalProjection]
    (same : ∀ i, (V i).starProjection f = (W i).starProjection f)
    (hg : ∀ i, g ∈ W i) (b : ℝ)
    (gap : b * ‖f‖ ^ 2 ≤ ⟪f, ∑ i, (f - (V i).starProjection f)⟫) :
    b * ‖f‖ ^ 2 ≤ 9 * ‖f - g‖ ^ 2 := by
  rw [inner_sum] at gap
  have bound := Finset.sum_le_sum (s := Finset.univ) fun i _ =>
    returnSlice f g (V i) (W i) (same i) (hg i)
  exact gap.trans (by simpa using bound)
#print axioms trial
#print axioms returnSlice
#print axioms comparison
end Audit1392
