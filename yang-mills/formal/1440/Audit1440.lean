import Gain1332
set_option autoImplicit false
open scoped RealInnerProductSpace
namespace Audit1440
variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
variable (B : E →ₗ[ℝ] E)
    (pos : ∀ z, 0 ≤ ⟪z,B z⟫)
    (sym : ∀ z w, ⟪z,B w⟫ = ⟪B z,w⟫)
include pos sym

theorem probe (v w : E) (a : ℝ) (ha : 0 < a)
    (hw : ⟪w,B w⟫ ≤ a * ⟪w,B v⟫) :
    ⟪w,B v⟫ ≤ a * ⟪v,B v⟫ := by
  have h := pos (w - a • v)
  rw [map_sub, map_smul, inner_sub_left, inner_sub_right, real_inner_smul_right,
    real_inner_smul_left, inner_sub_right, real_inner_smul_right, sym v w,
    real_inner_comm w (B v)] at h
  apply le_of_mul_le_mul_left _ ha
  nlinarith only [hw,h]

theorem gap (V : Submodule ℝ E) [V.HasOrthogonalProjection]
    (q t : ℝ) (hq : 0 < q) (ht : 0 < t) (ht' : t ≤ 1)
    (core : ∀ p ∈ V, ⟪p,B p⟫ ≤ q * ⟪p,p⟫)
    (dom : ∀ p ∈ V, ∀ r ∈ Vᗮ,
       ⟪p+r,B (p+r)⟫ ≤ ⟪p,p⟫ + t * ⟪r,r⟫)
    (v : E) :
    ⟪v,B v⟫ ≤ (t+(1-t)*q) * ⟪v,v⟫ := by
  let p := V.starProjection (B v)
  let r := B v - p
  have hp : p ∈ V := V.starProjection_apply_mem _
  have hr : r ∈ Vᗮ := Submodule.sub_starProjection_mem_orthogonal (K:=V) _
  have o : ⟪p,r⟫ = 0 := (Submodule.mem_orthogonal V _).mp hr _ hp
  have o' : ⟪r,p⟫ = 0 := by rw [real_inner_comm, o]
  have add : B v = p+r := by dsimp [r]; abel
  have h1 : ⟪p,B v⟫ = ⟪p,p⟫ := by rw [add,inner_add_right,o,add_zero]
  have h2 : ⟪r,B v⟫ = ⟪r,r⟫ := by rw [add,inner_add_right,o',zero_add]
  have a := probe B pos sym v p q hq (by rw [h1]; exact core p hp)
  have b := probe B pos sym v (t • p+r) t ht (by
    apply (dom _ (V.smul_mem t hp) r hr).trans
    rw [inner_add_left,real_inner_smul_left,real_inner_smul_left,
      real_inner_smul_right,h1,h2]
    exact le_of_eq (by ring))
  rw [inner_add_left,real_inner_smul_left] at b
  have c : ⟪B v,B v⟫ ≤ (t+(1-t)*q)*⟪v,B v⟫ := by
    conv_lhs => lhs; rw [add]
    rw [inner_add_left]
    nlinarith only [mul_le_mul_of_nonneg_left a (sub_nonneg.mpr ht'), b]
  have d := real_inner_self_nonneg (x := B v - (t+(1-t)*q) • v)
  rw [inner_sub_left,inner_sub_right,real_inner_smul_right,real_inner_smul_left,
    inner_sub_right,real_inner_smul_right,real_inner_comm v (B v)] at d
  apply le_of_mul_le_mul_left _ (show 0 < t+(1-t)*q from
    add_pos_of_pos_of_nonneg ht (mul_nonneg (sub_nonneg.mpr ht') hq.le))
  nlinarith only [c,d]
#print axioms probe
#print axioms gap
end Audit1440
