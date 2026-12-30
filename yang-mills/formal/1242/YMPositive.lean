import Mathlib.LinearAlgebra.Matrix.PosDef
import Mathlib.LinearAlgebra.Matrix.Rank
import Mathlib.LinearAlgebra.Matrix.Trace
import Mathlib.Analysis.Real.Sqrt
import Mathlib.Algebra.Order.Star.Real
import Mathlib.Tactic.Linarith

namespace YMPositive
open Matrix
abbrev Mat := Matrix (Fin 4) (Fin 4) ℝ

theorem lower (A : Mat) (c : ℝ) (hp : A.PosSemidef)
    (h : ∀ i j, i ≠ j → A i j = c) : 4*c ≤ A.trace := by
  have h1 := hp.dotProduct_mulVec_nonneg ![1,-1,0,0]
  have h2 := hp.dotProduct_mulVec_nonneg ![0,0,1,-1]
  simp [dotProduct, mulVec, Fin.sum_univ_succ, trace] at h1 h2 ⊢
  linarith [h 0 1 (by decide), h 1 0 (by decide), h 2 3 (by decide), h 3 2 (by decide)]

theorem attained (c : ℝ) (hc : 0 < c) :
    ∃ A : Mat, A.PosSemidef ∧ (∀ i j, A i j = c) ∧ A.trace = 4*c ∧ A.rank = 1 := by
  classical
  let v := fun _ : Fin 4 => Real.sqrt c
  let A := vecMulVec v (star v)
  have he : ∀ i j, A i j = c := by
    intro i j
    simp [A, vecMulVec, v, Real.mul_self_sqrt hc.le]
  refine ⟨A, posSemidef_vecMulVec_self_star v, he, ?_, le_antisymm (rank_vecMulVec_le _ _) ?_⟩
  · simp [trace, he]
  · let f : Unit → Fin 4 := fun _ => 0
    have sub := rank_submatrix_le A f f
    have eq : A.submatrix f f = diagonal (fun _ : Unit => c) := by
      ext i j
      cases i; cases j
      simp [he]
    rw [eq, rank_diagonal] at sub
    simpa [hc.ne'] using sub

#print axioms lower
#print axioms attained
end YMPositive
