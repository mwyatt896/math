import YMPhasePilot
import Mathlib.Analysis.InnerProductSpace.Projection.Submodule

/-! Density and nontriviality checks for time differences in a reconstructed Hilbert space.
The identification of the physical word domain and the fixed vectors is an input.
The density lemma works over either ℝ or ℂ. -/
open scoped InnerProductSpace
namespace YMReconstruct

section Density

variable {𝕜 E : Type*} [RCLike 𝕜] [NormedAddCommGroup E] [InnerProductSpace 𝕜 E]
    [CompleteSpace E] {T : E →L[𝕜] E} {s : Set E}

/-- For a dense family of allowed words, the differences exhaust the orthogonal
complement of the fixed vectors after taking closure. No spectral floor is used. -/
theorem denseDifferences (hT : T.IsPositive) (hs : Dense s) (x : E) :
    x ∈ closure ((fun w => w - T w) '' s) ↔ ∀ y : E, T y = y → ⟪y,x⟫_𝕜 = 0 := by
  let D := (LinearMap.id : E →ₗ[𝕜] E) - T.toLinearMap
  have sym : D.IsSymmetric := LinearMap.IsSymmetric.id.sub hT.isSymmetric
  have hc : Continuous (fun w => w - T w) := continuous_id.sub T.continuous
  rw [← closure_image_closure hc, hs.closure_eq, Set.image_univ]
  change x ∈ closure (D.range : Set E) ↔ _
  rw [← Submodule.topologicalClosure_coe, SetLike.mem_coe,
    ← Submodule.orthogonal_orthogonal_eq_closure, sym.orthogonal_range,
    Submodule.mem_orthogonal]
  simp only [LinearMap.mem_ker, D, LinearMap.sub_apply, LinearMap.id_apply,
    ContinuousLinearMap.coe_coe, sub_eq_zero, eq_comm (a := T _) ]

omit [CompleteSpace E] in
/-- Detect a nonzero state outside the fixed subspace from a two-point
correlation that changes on a single time step. -/
theorem survivor (hT : T.IsPositive) (w : E) (n : ℕ)
    (changeTime : ⟪(T ^ n) w, w⟫_𝕜 ≠ ⟪(T ^ (n + 1)) w, w⟫_𝕜) :
    w - T w ≠ 0 ∧ ∀ y : E, T y = y → ⟪y, w - T w⟫_𝕜 = 0 := by
  constructor
  · intro h
    have eq : T w = w := (sub_eq_zero.mp h).symm
    apply changeTime
    rw [pow_succ, mul_apply_eq_comp, eq]
  · intro y hy
    rw [inner_sub_right, ← hT.inner_left_eq_inner_right, hy, sub_self]

end Density

open scoped RealInnerProductSpace
variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
    [CompleteSpace E] {T : E →L[ℝ] E} {s : Set E}

/-- A common quadratic upper bound on differences extends to the whole
complement. Density applies to the actual tested family. -/
theorem extend (hT : T.IsPositive) (hs : Dense s) (q : ℝ)
    (test : ∀ w ∈ s, ⟪T (w - T w), w - T w⟫ ≤ q * ‖w - T w‖^2)
    (x : E) (hx : ∀ y : E, T y = y → ⟪y,x⟫ = 0) :
    ⟪T x,x⟫ ≤ q * ‖x‖^2 := by
  apply YMPhasePilot.extendBound T q ((fun w => w - T w) '' s) _ x
    ((denseDifferences hT hs x).mpr hx)
  rintro _ ⟨w,hw,rfl⟩
  exact test w hw

#print axioms denseDifferences
#print axioms survivor
#print axioms extend
end YMReconstruct
