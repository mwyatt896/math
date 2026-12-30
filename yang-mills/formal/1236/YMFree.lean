import YMAssembly

namespace YMFree
open scoped RealInnerProductSpace
open Finset
variable {H : Type} [NormedAddCommGroup H] [InnerProductSpace ℝ H]

theorem cross (Q : Fin 4 → H →ₗ[ℝ] H)
    (symm : ∀ i, (Q i).IsSymmetric)
    (idem : ∀ i x, Q i (Q i x) = Q i x)
    (comm : ∀ i j, i ≠ j → ∀ x, Q i (Q j x) = Q j (Q i x))
    (a : Fin 4 → Fin 4 → ℝ) (ha : ∀ i j, i ≠ j → 0 ≤ a i j) (f : H) :
    0 ≤ ∑ i, ∑ j ∈ univ.erase i, a i j * ⟪Q i f, Q j f⟫ := by
  apply sum_nonneg
  intro i _
  apply sum_nonneg
  intro j hj
  have h : i ≠ j := (mem_erase.mp hj).1.symm
  exact mul_nonneg (ha i j h) (YMAssembly.commute (Q i) (Q j)
    (symm i) (symm j) (idem i) (idem j) (comm i j h) f)

theorem zeroDeficit (Q : Fin 4 → H →ₗ[ℝ] H)
    (symm : ∀ i, (Q i).IsSymmetric)
    (idem : ∀ i x, Q i (Q i x) = Q i x)
    (comm : ∀ i j, i ≠ j → ∀ x, Q i (Q j x) = Q j (Q i x)) (f : H) :
    ⟪∑ i, Q i f, f⟫ ≤ ‖∑ i, Q i f‖ ^ 2 := by
  have h := cross Q symm idem comm (fun _ _ => 1) (fun _ _ _ => zero_le_one) f
  simpa using YMBochner.coercivity (fun i => Q i) symm idem 0 f (by simpa using h)

/-- A one-coordinate mode attains equality. -/
theorem sharp (Q : Fin 4 → H →ₗ[ℝ] H) (f : H) (hf : f ≠ 0)
    (i : Fin 4) (active : Q i f = f) (rest : ∀ j, j ≠ i → Q j f = 0)
    (c : ℝ) (test : c * ⟪∑ j, Q j f, f⟫ ≤ ‖∑ j, Q j f‖ ^ 2) : c ≤ 1 := by
  have h : ∑ j, Q j f = f := by
    rw [sum_eq_single_of_mem i (mem_univ i) (fun j _ hj => rest j hj), active]
  rw [h, real_inner_self_eq_norm_sq] at test
  exact le_of_mul_le_mul_right (by simpa using test) (sq_pos_of_pos (norm_pos_iff.mpr hf))

#print axioms cross
#print axioms zeroDeficit
#print axioms sharp
end YMFree
