import YMWitness18
import YMSpectatorCost
open YMFlip
noncomputable section
namespace YMWitness18
set_option maxHeartbeats 1000000

abbrev I := ↥neighbors.toFinset
abbrev J := ↥supports.toFinset

def tickets (e j : Link) := (outer e).count j * units j
def weight (i : I) (j : J) : ℝ := (tickets i.val j.val : ℝ) / 6

theorem tickets_sum (l : List Link) (j : Link) :
    (l.map fun e => tickets e j).sum = (l.flatMap outer).count j * units j := by
  induction l with
  | nil => simp
  | cons x xs ih =>
    rw [List.map_cons, List.sum_cons, ih, List.flatMap_cons, List.count_append,
        Nat.add_mul]
    rfl

theorem tickets_col (j : J) : (∑ i : I, tickets i.val j.val) ≤ 6 := by
  change (∑ i ∈ neighbors.toFinset.attach, tickets i.val j.val) ≤ 6
  rw [Finset.sum_attach (f := fun i => tickets i j.val)]
  rw [List.sum_toFinset _ YMFlip.geometry.2.2.1, tickets_sum]
  exact columns _ (List.mem_toFinset.mp j.property)

theorem tickets_row (i : I) : 13 ≤ (∑ j : J, tickets i.val j.val) := by
  have hi := List.mem_toFinset.mp i.property
  change 13 ≤ ∑ j ∈ supports.toFinset.attach, tickets i.val j.val
  rw [Finset.sum_attach (f := fun j => tickets i.val j)]
  have hsub : (outer i.val).toFinset ⊆ supports.toFinset := by
    intro x hx
    exact List.mem_toFinset.mpr (List.mem_flatMap.mpr ⟨i.val,hi,List.mem_toFinset.mp hx⟩)
  refine le_trans ?_ (Finset.sum_le_sum_of_subset hsub)
  obtain ⟨h₁,h₂,h₃,_⟩ := separated hi
  have hd : (outer i.val).Nodup := by simp [outer,h₁,h₂,h₃]
  have hw : ∀ j ∈ (outer i.val).toFinset, tickets i.val j = units j := by
    intro j hj
    rw [tickets, List.count_eq_one_of_mem hd (List.mem_toFinset.mp hj), one_mul]
  rw [Finset.sum_congr rfl hw, List.sum_toFinset _ hd]
  simp only [outer, List.map_cons, List.sum_cons, List.map_nil, List.sum_nil,
    Nat.add_zero, ← Nat.add_assoc]
  exact allocation _ hi

theorem nonneg (i : I) (j : J) : 0 ≤ weight i j :=
  div_nonneg (Nat.cast_nonneg _) (by norm_num)

theorem row (i : I) : 2 + (1:ℝ)/6 ≤ ∑ j : J, weight i j := by
  unfold weight
  rw [← Finset.sum_div, ← Nat.cast_sum]
  have h : (13:ℝ) ≤ ↑(∑ j : J, tickets i.val j.val) := by exact_mod_cast tickets_row i
  linarith

theorem budget (j : J) : ∑ i : I, weight i j ≤ 1 := by
  unfold weight
  rw [← Finset.sum_div, ← Nat.cast_sum]
  have h : (↑(∑ i : I, tickets i.val j.val) : ℝ) ≤ 6 := by exact_mod_cast tickets_col j
  linarith

theorem charged {i : I} {j : J} (hw : 0 < weight i j) : j.val ∈ outer i.val := by
  by_contra h
  simp [weight,tickets,List.count_eq_zero_of_not_mem h] at hw

open scoped RealInnerProductSpace
variable {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℝ H]

theorem fraction18 (h : I → H) (r : Link → H)
    (unit : ∀ i, ‖h i‖ = 1)
    (agree : ∀ i : I, ∀ j ∈ outer i.val, ⟪h i, r i.val⟫ = ⟪h i, r j⟫)
    (D : ℝ) (total : (∑ i : I, ‖r i.val‖ ^ 2) + (∑ j : J, ‖r j.val‖ ^ 2) ≤ D) :
    (∑ i : I, ⟪h i, r i.val⟫ ^ 2) ≤ 6 / 19 * D :=
  YMSpectatorCost.fraction h (fun i => r i.val) (fun j : J => r j.val)
    weight unit nonneg budget row (fun i j hw => agree i j.val (charged hw)) D total

#print axioms tickets_sum
#print axioms tickets_col
#print axioms tickets_row
#print axioms nonneg
#print axioms row
#print axioms budget
#print axioms charged
#print axioms fraction18
end YMWitness18
