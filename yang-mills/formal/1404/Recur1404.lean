import Backfill1320
set_option autoImplicit false
open scoped RealInnerProductSpace
namespace Recur1404
variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
variable {ι : Type} [LinearOrder ι]

theorem within (P Q : E →ₗ[ℝ] E) (x y : E)
    (adj : ∀ a b, ⟪P a,b⟫ = ⟪a,P b⟫)
    (comm : P (Q y) = Q (P y)) (fix : P y = y) :
    ⟪x-P x,y-Q y⟫ = 0 := by
  rw [inner_sub_left, adj, map_sub, comm, fix, sub_self]

theorem nine (I : Fin 9 → Finset ι) (P : ι → E →ₗ[ℝ] E) (v : ι → E) (f g : E)
    (adj : ∀ i a b, ⟪P i a,b⟫ = ⟪a,P i b⟫)
    (comm : ∀ c, ∀ i ∈ I c, ∀ j ∈ I c, i < j → P i (P j (v j)) = P j (P i (v j)))
    (fix : ∀ i j, i < j → P i (v j) = v j)
    (hold : ∀ i, P i g = g)
    (cost : ∀ i, ‖v i-P i (v i)‖^2 ≤ 1) :
    (∑ c : Fin 9, ∑ i ∈ I c, ⟪v i-P i (v i),f⟫^2) ≤ 9 * ‖f-g‖^2 := by
  let w := fun i => v i-P i (v i)
  have each (i : ι) : ⟪w i,f-g⟫ = 1 * ⟪w i,f⟫ := by
    have z : ⟪w i,g⟫ = 0 := by
      unfold w
      rw [inner_sub_left, adj, hold, sub_self]
    rw [inner_sub_right,z, sub_zero, one_mul]
  have orth (c : Fin 9) (_ : c ∈ Finset.univ) (i : ι) (hi : i ∈ I c)
      (j : ι) (hj : j ∈ I c) (ne : i ≠ j) : ⟪w i,w j⟫ = 0 := by
    rcases lt_or_gt_of_ne ne with h | h
    · exact within _ _ _ _ (adj i) (comm c i hi j hj h) (fix i j h)
    · rw [real_inner_comm]
      exact within _ _ _ _ (adj j) (comm c j hj i hi h) (fix j i h)
  simpa [w] using Backfill1320.colors Finset.univ I w (f-g) (fun i => ⟪w i,f⟫)
    (z:=1) (B:=1) (by norm_num) (by norm_num) each orth (by simpa [w] using cost)

#print axioms within
#print axioms nine
end Recur1404

namespace Recur1404
variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
theorem leakage (P Q : E →ₗ[ℝ] E) (x y : E)
    (adjP : ∀ a b, ⟪P a,b⟫ = ⟪a,P b⟫)
    (adjQ : ∀ a b, ⟪Q a,b⟫ = ⟪a,Q b⟫)
    (comm : P (Q y) = Q (P y)) (fix : P y = y)
    (rev : Q x = x) (orth : ⟪x,y⟫ = 0) :
    ⟪P x,Q y⟫ = 0 := by
  rw [adjP, comm, fix, ← adjQ, rev, orth]
#print axioms leakage
end Recur1404
