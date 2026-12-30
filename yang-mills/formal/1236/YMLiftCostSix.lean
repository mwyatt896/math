import YMLiftCostJoint
import Mathlib.Analysis.Complex.Trigonometric
open YMWitness18 YMRotations Function Finset Real
noncomputable section
namespace YMLiftCost
set_option maxHeartbeats 7000000
set_option maxRecDepth 12000

def sharing (j : J) := univ.filter (fun i : I => j.val ∈ outer i.val)

theorem sixCount : ∀ j ∈ supports, YMWitness18.multiplicity j ≠ 1 →
    (YMFlip.neighbors.map fun i => if j ∈ outer i then 1 else (0:ℕ)).sum = 6 := by
  decide +kernel

theorem six (j : J) (hj : YMWitness18.multiplicity j.val ≠ 1) :
    Fintype.card ↥(sharing j) = 6 := by
  rw [Fintype.card_coe, sharing, Finset.card_eq_sum_ones, Finset.sum_filter]
  change (∑ i ∈ YMFlip.neighbors.toFinset.attach, if j.val ∈ outer i.val then 1 else (0:ℕ)) = 6
  rw [Finset.sum_attach (f := fun i => if j.val ∈ outer i then 1 else (0:ℕ))]
  rw [List.sum_toFinset _ YMFlip.geometry.2.2.1]
  exact sixCount _ (List.mem_toFinset.mp j.property) hj

theorem sixSum (j : J) (g : Fin 6 ≃ ↥(sharing j)) (q : I → ℝ) :
    (∑ i : I, if j.val ∈ outer i.val then q i else 0) =
      ∑ k, q (g k).val := by
  rw [← sum_filter]
  change (∑ i ∈ sharing j, q i) = _
  rw [← Finset.sum_attach (s := sharing j) (f := q)]
  exact (Equiv.sum_comp g fun i => q i.val).symm

theorem outerEdge (e : E ↪ L) [DecidableEq L] (j : J) (i : I)
    (hj : j.val ∈ outer i.val) : e (κ j) ∈ edges (embedded e i) := by
  apply edgeMap
  apply edgeJ
  obtain ⟨h₁,h₂,h₃,_⟩ := separated (List.mem_toFinset.mp i.property)
  have hd : (outer i.val).Nodup := by simp [outer,h₁,h₂,h₃]
  rw [weight, tickets, List.count_eq_one_of_mem hd hj, one_mul]
  apply div_pos _ (by norm_num)
  unfold units
  split <;> norm_num

def rho (β : ℝ) := 1 + 5 * tanh |β| ^ 2

theorem rho_lower (β : ℝ) : 1 ≤ rho β := by
  unfold rho
  nlinarith [sq_nonneg (tanh |β|)]

theorem rho_447 : rho 0.447 < 1.8797 := by
  have h := Real.exp_bound' (x := 0.894) (by norm_num) (by norm_num) (n := 10) (by decide)
  have hu : Real.exp 0.894 < 2.4449 :=
    lt_of_le_of_lt h (by norm_num [Finset.sum_range_succ, Nat.factorial])
  have ha : 0 ≤ tanh 0.447 := by
    rw [tanh_eq]
    exact div_nonneg (sub_nonneg.mpr (Real.exp_le_exp.mpr (by norm_num))) (add_pos (exp_pos _) (exp_pos _)).le
  have hb : tanh 0.447 < 0.41945 := by
    rw [tanh_eq, div_lt_iff₀ (add_pos (exp_pos _) (exp_pos _))]
    apply lt_of_mul_lt_mul_right _ (exp_pos 0.447).le
    rw [sub_mul, mul_assoc, add_mul, ← exp_add, ← exp_add, neg_add_cancel, exp_zero,
      show (0.447:ℝ)+0.447 = 0.894 by norm_num]
    linarith
  rw [rho, abs_of_pos (by norm_num : (0:ℝ) < 0.447)]
  nlinarith

theorem frac_447 : rho 0.447 / (3 * rho 0.447 + 1) < 0.28313 := by
  rw [div_lt_iff₀ (by linarith [rho_lower 0.447] : 0 < 3 * rho 0.447 + 1)]
  linarith [rho_447]

#print axioms sixCount
#print axioms six
#print axioms sixSum
#print axioms outerEdge
#print axioms rho_lower
#print axioms rho_447
#print axioms frac_447
end YMLiftCost
