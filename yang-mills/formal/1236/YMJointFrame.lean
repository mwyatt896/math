import YMJointPartition
import YMLiftCostRegular

/-! Energy coercivity restricted to the span of the 18 compensated tests. -/
open MeasureTheory Function Finset YMRotations Metric YMLiftCost Real YMWitness18
open scoped Quaternion
noncomputable section
namespace YMJointWilson

local instance : MeasurableSpace Q := borel Q
local instance : BorelSpace Q := ⟨rfl⟩
local instance : CompactSpace Q := isCompact_iff_compactSpace.mp (isCompact_sphere _ _)

variable {L P : Type} [DecidableEq L] [Fintype L] [Fintype P]
variable (e : E ↪ L) (A B C D : P → L) (β : ℝ)

def trial (x : I → ℝ) (U : L → Q) := ∑ i, x i * v A B C D β (embedded e i) U

theorem trial_cont (x : I → ℝ) : Continuous (trial e A B C D β x) :=
  continuous_finsetSum _ (fun i _ => continuous_const.mul (v_cont A B C D β (embedded e i)))

theorem capture (h : Regular e A B C D) (x : I → ℝ) :
    (1 - tanh |β| ^ 2) * (∫ U, trial e A B C D β x U ^ 2 ∂μ A B C D β) ≤
      ∑ i, coeffSq A B C D β (embedded e i) (trial e A B C D β x) := by
  letI : IsProbabilityMeasure (μ A B C D β) :=
    YMMeasure.wilsonProbability A B C D _ (continuous_coord 0) β
  let M := μ A B C D β
  let f := trial e A B C D β x
  let V := fun i => v A B C D β (embedded e i)
  let y := fun i => ∫ U, V i U * f U ∂M
  let N := ∫ U, f U ^ 2 ∂M
  have hi (i : I) : Integrable (fun U => x i * V i U * f U) M :=
    ((continuous_const.mul (v_cont A B C D β (embedded e i))).mul
      (trial_cont e A B C D β x)).integrable_of_hasCompactSupport
      (HasCompactSupport.of_compactSpace _)
  have he : N = ∑ i, x i * y i := by
    unfold N
    simp only [sq]
    change (∫ U, (∑ i, x i * V i U) * f U ∂M) = _
    simp only [Finset.sum_mul]
    rw [integral_finsetSum _ (fun i _ => hi i)]
    refine sum_congr rfl fun i _ => ?_
    simp only [mul_assoc, integral_const_mul]
    rfl
  have hy : (∑ i, coeffSq A B C D β (embedded e i) f) = ∑ i, y i ^ 2 := by
    refine sum_congr rfl fun i _ => ?_
    simp only [y, V, M, v, div_mul_eq_mul_div, integral_div, div_pow,
      sq_sqrt (mass_pos A B C D β (embedded e i)).le, coeffSq]
  have hn : 0 ≤ N := integral_nonneg fun _ => sq_nonneg _
  have hm : 0 ≤ ∑ i, y i ^ 2 := sum_nonneg fun _ _ => sq_nonneg _
  have hl : (1 - tanh |β| ^ 2) * (∑ i, x i ^ 2) ≤ N := lower18 e A B C D β h x
  have hc := sum_mul_sq_le_sq_mul_sq univ x y
  rw [← he] at hc
  rw [hy]
  change (1 - tanh |β| ^ 2) * N ≤ _
  rcases hn.eq_or_lt with hz | hp
  · rw [← hz,mul_zero]
    exact hm
  apply le_of_mul_le_mul_left _ hp
  linarith [mul_le_mul_of_nonneg_left hc (positive β).le, mul_le_mul_of_nonneg_right hl hm]

theorem spanEnergy (h : Regular e A B C D) (x : I → ℝ) :
    (1 - tanh |β| ^ 2) * (∫ U, trial e A B C D β x U ^ 2 ∂μ A B C D β) ≤
    rho β / (3*rho β + 1) * ∑ j, energy A B C D β j (trial e A B C D β x) :=
  (capture e A B C D β h x).trans (regular18 e A B C D β h _ (trial_cont e A B C D β x)).2

theorem span447 (h : Regular e A B C D) (x : I → ℝ) :
    2.9089 * (∫ U, trial e A B C D 0.447 x U ^ 2 ∂μ A B C D 0.447) ≤
    ∑ j, energy A B C D 0.447 j (trial e A B C D 0.447 x) := by
  have hc := (capture e A B C D 0.447 h x).trans
    (regular447 e A B C D h _ (trial_cont e A B C D 0.447 x))
  have hp : 0 ≤ ∫ U, trial e A B C D 0.447 x U ^ 2 ∂μ A B C D 0.447 :=
    integral_nonneg fun _ => sq_nonneg _
  linarith [mul_le_mul_of_nonneg_right lower447.le hp]

#print axioms trial_cont
#print axioms capture
#print axioms spanEnergy
#print axioms span447
end YMJointWilson
