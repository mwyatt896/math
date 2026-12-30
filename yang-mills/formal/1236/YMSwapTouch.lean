import YMLiftCost
import YMOrbitLaw

/-! A volume-independent estimate for deleting all action terms touching
a chosen square. Counting faces in the union only once gives at most 24. -/
open Finset YMLiftCost YMRotations
namespace YMSwapTouch
variable {E P : Type} [DecidableEq E] [Fintype P]
variable (A B C D : P → E) (β : ℝ) (S : Square E)
variable (deg : ∀ j, (univ.filter fun p => j ∈ YMColumn.faces A B C D p).card ≤ 6)
include deg

theorem count :
    (univ.filter (fun p => ¬ Disjoint (YMColumn.faces A B C D p) (edges S))).card ≤ 24 := by
  classical
  let F := YMColumn.faces A B C D
  let N := fun j => univ.filter fun p => j ∈ F p
  have hn (j) : (N j).card ≤ 6 := deg j
  have sub : (univ.filter fun p => ¬ Disjoint (F p) (edges S)) ⊆
      (N S.a ∪ N S.b) ∪ (N S.c ∪ N S.d) := by
    intro p hp
    obtain ⟨j, hj, he⟩ := not_disjoint_iff.mp (mem_filter.mp hp).2
    simp only [edges, mem_insert, mem_singleton] at he
    simp only [N, mem_union, mem_filter, mem_univ, true_and]
    rcases he with rfl | rfl | rfl | rfl <;> tauto
  refine (card_le_card sub).trans ((card_union_le _ _).trans ?_)
  have left := (card_union_le _ _).trans (Nat.add_le_add (hn S.a) (hn S.b))
  have right := (card_union_le _ _).trans (Nat.add_le_add (hn S.c) (hn S.d))
  exact Nat.add_le_add left right

theorem bound (U : E → Q) :
    |outside A B C D β S U - score A B C D β U| ≤ 24 * |β| := by
  let F := YMColumn.faces A B C D
  let f := fun p => YMProbeGauge.probe (A p) (B p) (C p) (D p) U
  let touch := univ.filter fun p => ¬ Disjoint (F p) (edges S)
  have hb (p) : |f p| ≤ 1 := abs_le.mpr (YMOrbitLaw.bounds _)
  have hc : (touch.card : ℝ) ≤ 24 := by exact_mod_cast count A B C D S deg
  have h : |∑ p ∈ touch, f p| ≤ 24 := by
    refine (abs_sum_le_sum_abs _ _).trans ((sum_le_sum (fun p _ => hb p)).trans ?_)
    simpa only [sum_const, nsmul_eq_mul, mul_one] using hc
  have eq : outside A B C D β S U - score A B C D β U = - (β * ∑ p ∈ touch, f p) := by
    change β * (∑ p ∈ univ.filter (fun p => Disjoint (F p) (edges S)), f p) -
      β * (∑ p, f p) = _
    rw [← sum_filter_add_sum_filter_not univ (fun p => Disjoint (F p) (edges S)) f]
    unfold touch
    ring
  rw [eq, abs_neg, abs_mul, mul_comm]
  exact mul_le_mul_of_nonneg_right h (abs_nonneg _)

#print axioms count
#print axioms bound
end YMSwapTouch
