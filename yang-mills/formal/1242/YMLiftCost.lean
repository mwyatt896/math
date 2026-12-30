import YMProbeGauge
import YMColumn
import Mathlib.MeasureTheory.Group.Integral
import Mathlib.MeasureTheory.Integral.Bochner.Set

open MeasureTheory Function Finset YMRotations Metric
open scoped Quaternion
noncomputable section
namespace YMLiftCost

local instance : MeasurableSpace Q := borel Q
local instance : BorelSpace Q := ⟨rfl⟩
local instance : CompactSpace Q := isCompact_iff_compactSpace.mp (isCompact_sphere _ _)

def z : Q := ⟨-1, mem_sphere_zero_iff_norm.mpr (by simp)⟩
theorem zcomm (x : Q) : x * z = z * x := by
  apply Subtype.ext
  change x.val * (-1 : ℍ) = -1 * x.val
  simp
theorem zinv : z⁻¹ = z := by
  apply inv_eq_of_mul_eq_one_right
  apply Subtype.ext
  change (-1 : ℍ) * (-1) = 1
  simp
theorem zodd (x : Q) : coord 0 (z*x) = -coord 0 x := by
  change ((-1 : ℍ)*x.val).re = -x.val.re
  simp

variable {E P : Type} [DecidableEq E] [Fintype P]

structure Square (E : Type) where
  a : E
  b : E
  c : E
  d : E
  diff : a ≠ b ∧ a ≠ c ∧ a ≠ d ∧ b ≠ c ∧ b ≠ d ∧ c ≠ d

def edges (S : Square E) : Finset E := {S.a,S.b,S.c,S.d}
def trace (S : Square E) (U : E → Q) := YMProbeGauge.probe S.a S.b S.c S.d U

theorem flip (S : Square E) (j : E) (hj : j ∈ edges S) (U : E → Q) :
    trace S (update U j (z * U j)) = -trace S U := by
  obtain ⟨ab,ac,ad,bc,bd,cd⟩ := S.diff
  simp only [edges, mem_insert, mem_singleton] at hj
  unfold trace YMProbeGauge.probe
  rw [← zodd]
  apply congrArg (coord 0)
  rcases hj with rfl | rfl | rfl | rfl
  · simp only [update_self, update_of_ne ab.symm, update_of_ne ac.symm, update_of_ne ad.symm,
      mul_assoc]
  · simp only [update_self, update_of_ne ab, update_of_ne bc.symm, update_of_ne bd.symm]
    rw [← mul_assoc (U S.a) z, zcomm]
    simp only [mul_assoc]
  · simp only [update_self, update_of_ne ac, update_of_ne bc, update_of_ne cd.symm,
      mul_inv_rev, zinv]
    rw [← mul_assoc _ _ z, zcomm]
    simp only [mul_assoc]
  · simp only [update_self, update_of_ne ad, update_of_ne bd, update_of_ne cd,
      mul_inv_rev, zinv]
    rw [← mul_assoc _ _ z, zcomm]

variable (a b c d : P → E) (β : ℝ)

def score (U : E → Q) := β * ∑ p, YMProbeGauge.probe (a p) (b p) (c p) (d p) U
def outside (S : Square E) (U : E → Q) := β *
  ∑ p ∈ univ.filter (fun p => Disjoint (YMColumn.faces a b c d p) (edges S)),
    YMProbeGauge.probe (a p) (b p) (c p) (d p) U
def test (S : Square E) (U : E → Q) :=
  trace S U * Real.exp (outside a b c d β S U - score a b c d β U)

omit [DecidableEq E] in
theorem score_cont : Continuous (score a b c d β) :=
  continuous_const.mul (YMAction.continuous_action a b c d (coord 0) (continuous_coord 0))
theorem outside_cont (S : Square E) : Continuous (outside a b c d β S) := by
  unfold outside
  apply continuous_const.mul
  apply continuous_finsetSum
  intro p _
  exact (continuous_coord 0).comp (YMAction.continuous_plaquette (a p) (b p) (c p) (d p))
theorem test_cont (S : Square E) : Continuous (test a b c d β S) := by
  have hc : Continuous (trace S) :=
    (continuous_coord 0).comp (YMAction.continuous_plaquette S.a S.b S.c S.d)
  exact hc.mul ((outside_cont a b c d β S).sub (score_cont a b c d β)).rexp

theorem blind (S : Square E) (j : E) (hj : j ∈ edges S) (U : E → Q) (v : Q) :
    outside a b c d β S (update U j v) = outside a b c d β S U := by
  unfold outside
  congr 1
  apply sum_congr rfl
  intro p hp
  have hn : j ∉ YMColumn.faces a b c d p :=
    fun h => Finset.disjoint_left.mp (mem_filter.mp hp).2 h hj
  simp only [YMColumn.faces, mem_insert, mem_singleton, not_or] at hn
  simp only [YMProbeGauge.probe, update_of_ne (Ne.symm hn.1), update_of_ne (Ne.symm hn.2.1),
    update_of_ne (Ne.symm hn.2.2.1), update_of_ne (Ne.symm hn.2.2.2)]

theorem cancel (S : Square E) (U : E → Q) :
    test a b c d β S U * Real.exp (score a b c d β U) =
      trace S U * Real.exp (outside a b c d β S U) := by
  rw [test, mul_assoc, ← Real.exp_add, sub_add_cancel]

theorem linkZero (S : Square E) (j : E) (hj : j ∈ edges S) (U : E → Q) :
    (∫ v, test a b c d β S (update U j v) ∂YMColumn.link a b c d (coord 0) β j U) = 0 := by
  let F := fun v => score a b c d β (update U j v)
  have hc : Continuous F := (score_cont a b c d β).comp
    (continuous_const.update j continuous_id)
  change (∫ v, test a b c d β S (update U j v) ∂YMMeasure.law (YMHaar.normalized Q) F) = 0
  rw [YMLaw.integral_law _ _ hc]
  unfold F
  simp_rw [cancel, blind a b c d β S j hj]
  rw [integral_mul_const]
  have ht : Continuous (trace S) :=
    (continuous_coord 0).comp (YMAction.continuous_plaquette S.a S.b S.c S.d)
  have hz := YMQuaternion.odd z (fun v => trace S (update U j v))
    (ht.comp (continuous_const.update j continuous_id)) (fun v => by
      simpa only [update_self, update_idem] using flip S j hj (update U j v))
  rw [hz, zero_mul, zero_div]

variable [Fintype E]
def μ : Measure (E → Q) := YMMeasure.wilson a b c d (coord 0) β

theorem orthogonal (S : Square E) (j : E) (hj : j ∈ edges S)
    (g : (E → Q) → ℝ) (hg : ∀ U v, g (update U j v) = g U) :
    (∫ U, test a b c d β S U * g U ∂μ a b c d β) = 0 := by
  change (∫ U, test a b c d β S U * g U
    ∂YMMeasure.law (YMHaar.normalized (E → Q)) (score a b c d β)) = 0
  rw [YMLaw.integral_law _ _ (score_cont a b c d β)]
  let F := fun U => test a b c d β S U * g U * Real.exp (score a b c d β U)
  let L : E → Q := update (1 : E → Q) j z
  have he (U : E → Q) : L * U = update U j (z * U j) := by
    ext1 i
    by_cases h : i = j
    · subst i; simp [L]
    · simp [L,update_of_ne h]
  have ho (U : E → Q) : F (L * U) = - F U := by
    unfold F
    rw [he, mul_right_comm, cancel, flip S j hj, blind a b c d β S j hj, hg,
        mul_right_comm (test a b c d β S U), cancel]
    ring
  have h := integral_mul_left_eq_self (μ := YMHaar.normalized (E → Q)) F L
  simp_rw [ho, integral_neg] at h
  have hz : (∫ U, F U ∂YMHaar.normalized (E → Q)) = 0 := by linarith
  change (∫ U, F U ∂YMHaar.normalized (E → Q)) / _ = 0
  rw [hz, zero_div]

#print axioms zcomm
#print axioms zinv
#print axioms zodd
#print axioms score_cont
#print axioms outside_cont
#print axioms flip
#print axioms test_cont
#print axioms blind
#print axioms cancel
#print axioms linkZero
#print axioms orthogonal
end YMLiftCost
