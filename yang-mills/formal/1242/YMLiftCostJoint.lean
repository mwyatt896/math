import YMLiftCost18
open YMWitness18 YMRotations Function Finset
noncomputable section
namespace YMLiftCost
set_option maxHeartbeats 1500000
set_option maxRecDepth 8000

theorem countWeight (i : I) (j : J) (q : ℝ) :
    6 * (weight i j * q) =
      (units j.val : ℝ) * (if j.val ∈ outer i.val then q else 0) := by
  obtain ⟨h₁,h₂,h₃,_⟩ := separated (List.mem_toFinset.mp i.property)
  have hd : (outer i.val).Nodup := by simp [outer,h₁,h₂,h₃]
  by_cases h : j.val ∈ outer i.val
  · rw [if_pos h, weight, tickets, List.count_eq_one_of_mem hd h, one_mul]
    ring
  · simp [weight,tickets,h,List.count_eq_zero_of_not_mem h]

theorem count3 (i : I) (q : ℝ) :
    (∑ j : J, if j.val ∈ outer i.val then q else 0) = 3 * q := by
  have hi := List.mem_toFinset.mp i.property
  change (∑ j ∈ supports.toFinset.attach, if j.val ∈ outer i.val then q else 0) = _
  rw [Finset.sum_attach (f := fun j => if j ∈ outer i.val then q else 0), ← Finset.sum_filter]
  have he : supports.toFinset.filter (fun j => j ∈ outer i.val) = (outer i.val).toFinset := by
    ext x
    simp only [Finset.mem_filter,List.mem_toFinset]
    exact ⟨fun h => h.2, fun h => ⟨List.mem_flatMap.mpr ⟨i.val,hi,h⟩,h⟩⟩
  obtain ⟨h₁,h₂,h₃,_⟩ := separated hi
  have hd : (outer i.val).Nodup := by simp [outer,h₁,h₂,h₃]
  rw [he,Finset.sum_const,List.toFinset_card_of_nodup hd]
  simp [outer]

def tariff (ρ : ℝ) (i : I) (j : J) (q : ℝ) :=
  (ρ-1) * (6 * (weight i j * q)) +
    (6-ρ) * (if j.val ∈ outer i.val then q else 0)

theorem tariffRow (ρ : ℝ) (hρ : 1 ≤ ρ) (i : I) (q : ℝ) (hq : 0 ≤ q) :
    5 * (2*ρ + 1) * q ≤ ∑ j : J, tariff ρ i j q := by
  unfold tariff
  rw [sum_add_distrib, ← mul_sum, ← mul_sum, ← sum_mul, ← mul_sum, count3]
  have h := mul_le_mul_of_nonneg_left
    (mul_le_mul_of_nonneg_right (row i) hq) (sub_nonneg.mpr hρ)
  linarith

theorem tariffCol (ρ : ℝ) (hρ : 1 ≤ ρ) (q : I → ℝ) (M : ℝ) (hm : 0 ≤ M)
    (j : J) (small : ∀ i, 0 < weight i j → q i ≤ M)
    (large : YMWitness18.multiplicity j.val ≠ 1 →
      (∑ i : I, if j.val ∈ outer i.val then q i else 0) ≤ ρ * M) :
    (∑ i : I, tariff ρ i j (q i)) ≤ 5 * ρ * M := by
  have ht : (∑ i : I, weight i j * q i) ≤ M := by
    calc
      _ ≤ ∑ i : I, weight i j * M := by
        refine sum_le_sum fun i _ => ?_
        rcases (nonneg i j).eq_or_lt with hz | hp
        · simp [← hz]
        exact mul_le_mul_of_nonneg_left (small i hp) hp.le
      _ ≤ M := by rw [← sum_mul]; exact mul_le_of_le_one_left hm (budget j)
  have he : 6 * (∑ i : I, weight i j * q i) =
      (units j.val : ℝ) * (∑ i : I, if j.val ∈ outer i.val then q i else 0) := by
    rw [mul_sum,mul_sum]
    exact sum_congr rfl fun i _ => countWeight i j (q i)
  unfold tariff
  rw [sum_add_distrib, ← mul_sum, ← mul_sum, ← mul_sum]
  by_cases hu : YMWitness18.multiplicity j.val = 1
  · simp only [units, if_pos hu, Nat.cast_ofNat] at he
    rw [← mul_left_cancel₀ (show (6:ℝ) ≠ 0 by norm_num) he]
    nlinarith [mul_le_mul_of_nonneg_left ht (show 0 ≤ ρ by linarith)]
  · simp only [units, if_neg hu, Nat.cast_one, one_mul] at he
    rw [he]
    linarith [large hu]

variable {L P : Type} [DecidableEq L] [Fintype L] [Fintype P]
variable (e : E ↪ L) (A B C D : P → L) (β : ℝ)

theorem joint18 (f : (L → Q) → ℝ) (hf : Continuous f)
    (ρ : ℝ) (hρ : 1 ≤ ρ)
    (hjoint : ∀ j : J, YMWitness18.multiplicity j.val ≠ 1 →
      (∑ i : I, if j.val ∈ outer i.val then coeffSq A B C D β (embedded e i) f else 0) ≤
        ρ * energy A B C D β (e (κ j)) f) :
    (2*ρ + 1) * (∑ i, coeffSq A B C D β (embedded e i) f) ≤
        ρ * ∑ j, energy A B C D β (e (κ j)) f ∧
    (∑ i, coeffSq A B C D β (embedded e i) f) ≤
        ρ / (3*ρ + 1) * ∑ j, energy A B C D β j f := by
  let q := fun i => coeffSq A B C D β (embedded e i) f
  let m := fun j => energy A B C D β j f
  have he : (2*ρ + 1) * (∑ i, q i) ≤ ρ * ∑ j, m (e (κ j)) := by
    have h : 5 * (2*ρ + 1) * (∑ i, q i) ≤ 5 * ρ * (∑ j, m (e (κ j))) := by
      rw [mul_sum,mul_sum]
      calc
        _ ≤ ∑ i, ∑ j : J, tariff ρ i j (q i) := by
          refine sum_le_sum fun i _ => tariffRow ρ hρ i (q i) ?_
          exact div_nonneg (sq_nonneg _) (mass_pos A B C D β (embedded e i)).le
        _ ≤ _ := by
          rw [sum_comm]
          refine sum_le_sum fun j _ => tariffCol ρ hρ q (m (e (κ j)))
            (energy_nonneg _ _ _ _ _ _ _) j ?_ (hjoint j)
          intro i hij
          exact coefficientBound A B C D β _ _ (edgeMap e i _ (edgeJ i j hij)) f hf
    linarith
  refine ⟨he, ?_⟩
  have hv : (∑ i, q i) ≤ ∑ i, m (e (ι i)) :=
    sum_le_sum fun i _ => coefficientBound A B C D β _ _ (edgeMap e i _ (edgeI i)) f hf
  have hd : Disjoint (univ.image (e ∘ ι)) (univ.image (e ∘ κ)) := by
    refine Finset.disjoint_left.mpr ?_
    intro x hx hy
    obtain ⟨i,_,rfl⟩ := mem_image.mp hx
    obtain ⟨j,_,h⟩ := mem_image.mp hy
    exact YMWitness18.disjoint i j (e.injective h.symm)
  have ht : (∑ i, m (e (ι i))) + (∑ j, m (e (κ j))) ≤ ∑ j, m j := by
    have h := Finset.sum_le_sum_of_subset_of_nonneg
      (Finset.subset_univ (univ.image (e ∘ ι) ∪ univ.image (e ∘ κ)))
      (fun j _ _ => energy_nonneg A B C D β j f)
    rw [sum_union hd, sum_image (e.injective.comp injι).injOn,
      sum_image (e.injective.comp injκ).injOn] at h
    exact h
  change (∑ i, q i) ≤ ρ / (3*ρ + 1) * ∑ j, m j
  rw [div_mul_eq_mul_div, le_div_iff₀ (by linarith : 0 < 3*ρ + 1)]
  have hp : 0 ≤ ρ := by linarith
  linarith [mul_le_mul_of_nonneg_left hv hp,mul_le_mul_of_nonneg_left ht hp]

#print axioms countWeight
#print axioms count3
#print axioms tariffRow
#print axioms tariffCol
#print axioms joint18
end YMLiftCost
