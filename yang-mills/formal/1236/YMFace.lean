import YMAssembly
namespace YMFace
open scoped RealInnerProductSpace
open Finset
variable {H V I P : Type} [NormedAddCommGroup H] [InnerProductSpace ℝ H]
  [NormedAddCommGroup V] [InnerProductSpace ℝ V]
  [Fintype I] [DecidableEq I] [Fintype P]
theorem gram (v : I → V) :
    -(∑ i, ‖v i‖^2) ≤ ∑ i, ∑ j ∈ univ.erase i, ⟪v i,v j⟫ := by
  have h := sq_nonneg ‖∑ i, v i‖
  have row (i : I) : ⟪v i, ∑ j, v j⟫ =
      (∑ j ∈ univ.erase i, ⟪v i, v j⟫) + ‖v i‖ ^ 2 := by
    rw [inner_sum, ← real_inner_self_eq_norm_sq]
    exact (sum_erase_add _ _ (mem_univ i)).symm
  rw [← real_inner_self_eq_norm_sq, sum_inner] at h
  simp_rw [row] at h
  rw [sum_add_distrib] at h
  linarith
theorem certificate (Q : I → H →ₗ[ℝ] H) (L : H →ₗ[ℝ] H)
    (total : ∀ x, L x = ∑ i, Q i x)
    (symm : ∀ i, (Q i).IsSymmetric)
    (idem : ∀ i x, Q i (Q i x) = Q i x) (w : P → I → ℝ) (a : P → I → I → ℝ)
    (ρ ε : ℝ) (hr : 0 ≤ ρ) (he : 0 ≤ ε) (small : (ρ+ε)*6 < 1)
    (cover : ∀ i, ∑ p, w p i ≤ 6)
    (pairs : ∀ f i j, i ≠ j → (∑ p, a p i j) * ⟪Q i f,Q j f⟫ ≤ ⟪Q i f,Q j f⟫)
    (v : H → P → I → V)
    (budget : ∀ f p, (∑ i, ‖v f p i‖^2) ≤ ρ * ∑ i, w p i * ‖Q i f‖^2)
    (err : ∀ f p, -ε * (∑ i, w p i * ‖Q i f‖^2) ≤
      ∑ i, ∑ j ∈ univ.erase i, (a p i j * ⟪Q i f,Q j f⟫ - ⟪v f p i,v f p j⟫))
    (x : H) (hx : x ∈ LinearMap.range L) :
    (1-(ρ+ε)*6)*‖x‖^2 ≤ ∑ i, ‖Q i x‖^2 := by
  refine YMAssembly.gap Q L total symm idem w a 6 (ρ+ε) (add_nonneg hr he) small cover pairs ?_ x hx
  intro f p
  have h := err f p
  simp_rw [sum_sub_distrib] at h
  linarith [gram (v f p), budget f p]
#print axioms gram
#print axioms certificate
end YMFace
