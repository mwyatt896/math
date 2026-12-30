import YMEntries
import Mathlib.MeasureTheory.Integral.Bochner.ContinuousLinearMap

open MeasureTheory YMEntries
namespace YMNoise
variable {Ω : Type*} [MeasurableSpace Ω] (μ : Measure Ω) (N : Ω → Mat)
  (α : ℝ) (hi : ∀ i j, Integrable (fun x => N x i j) μ)
  (hm : ∀ i j, (∫ x, N x i j ∂μ) = if i = j then (α : ℂ) else 0)

include hi hm in
theorem contract (A : Mat) :
    (∫ x, reading (N x * A) ∂μ) = α * reading A := by
  have h : Integrable (fun x => YMLoop.normalized (N x * A)) μ := by
    simp only [YMLoop.normalized, Matrix.trace_fin_two, Matrix.mul_apply, Fin.sum_univ_two]
    exact (((hi 0 0).mul_const _ |>.add ((hi 0 1).mul_const _)).add
      ((hi 1 0).mul_const _ |>.add ((hi 1 1).mul_const _))).div_const _
  unfold reading
  refine (integral_re h).trans ?_
  have eq : (∫ x, YMLoop.normalized (N x * A) ∂μ) = (α : ℂ) * YMLoop.normalized A := by
    simp only [YMLoop.normalized, Matrix.trace_fin_two, Matrix.mul_apply, Fin.sum_univ_two]
    erw [integral_div, integral_add (((hi 0 0).mul_const (A 0 0)).add ((hi 0 1).mul_const (A 1 0)))
      (((hi 1 0).mul_const (A 0 1)).add ((hi 1 1).mul_const (A 1 1))),
      integral_add ((hi 0 0).mul_const _) ((hi 0 1).mul_const _),
      integral_add ((hi 1 0).mul_const _) ((hi 1 1).mul_const _)]
    simp [integral_mul_const, hm]
    ring
  rw [eq]
  simp

include hi hm in
theorem word (l r : List Mat) (U : Mat) :
    (∫ x, reading ((l ++ (N x * U) :: r).prod) ∂μ) =
      α * reading ((l ++ U :: r).prod) := by
  have rot (X : Mat) : reading (l.prod * X) = reading (X * l.prod) := by
    unfold reading YMLoop.normalized
    rw [Matrix.trace_mul_comm]
  simp only [List.prod_append, List.prod_cons, rot, mul_assoc]
  exact contract μ N α hi hm _

#print axioms contract
#print axioms word
end YMNoise
