import YMWitness18Geometry
import YMProbeGauge
open YMFlip YMRotations YMProbeGauge YMGauge
noncomputable section
namespace YMWitness18

theorem face {e : Link} (he : e ∈ neighbors) : Face src dst (a e) (b e) (c e) (d e) := by
  obtain ⟨h₁,h₂,h₃,h₄,_⟩ := squares e he
  exact ⟨h₁,h₂,h₃,h₄⟩

theorem separated {e : Link} (he : e ∈ neighbors) :
    other e ≠ c e ∧ other e ≠ d e ∧ c e ≠ d e ∧
    other e ≠ central ∧ other e ∉ neighbors ∧
    c e ≠ central ∧ c e ∉ neighbors ∧ d e ≠ central ∧ d e ∉ neighbors := by
  have h := exterior e he
  simp [outside] at h
  tauto

def read (e : Link) := probe (a e) (b e) (c e) (d e)
def observable (U : Link → Q) : ℝ :=
  (∑ e ∈ neighbors.toFinset, read e U) / 2

theorem invariant (g : Site → Q) (U : Link → Q) :
    observable (gauge src dst g U) = observable U := by
  unfold observable
  congr 1
  exact Finset.sum_congr rfl fun e he => closed (face (List.mem_toFinset.mp he)) g U

theorem continuousRead (i : Link) : Continuous (read i) := by
  have hx : Continuous (fun U : Link → Q =>
      U (a i) * U (b i) * (U (c i))⁻¹ * (U (d i))⁻¹) :=
    (((continuous_apply (a i)).mul (continuous_apply (b i))).mul
      (continuous_apply (c i)).inv).mul (continuous_apply (d i)).inv
  exact (continuous_coord 0).comp hx

theorem continuous : Continuous observable := by
  unfold observable
  apply Continuous.div_const
  apply continuous_finsetSum
  intro i _
  exact continuousRead i

/-- The simultaneous identity allows every neighbor and the central link
to vary freely as long as the three outside edges of every square are fixed. -/
theorem star (U : Link → Q) (h : ∀ j ∈ supports, U j = 1) :
    observable U = (∑ e ∈ neighbors.toFinset, coord 0 (U e)) / 2 := by
  unfold observable
  congr 1
  refine Finset.sum_congr rfl fun e he => ?_
  have hm := List.mem_toFinset.mp he
  have hu : ∀ j ∈ outer e, U j = 1 := fun j hj =>
    h j (List.mem_flatMap.mpr ⟨e, hm, hj⟩)
  have h₁ := hu (other e) (by simp [outer])
  have h₂ := hu (c e) (by simp [outer])
  have h₃ := hu (d e) (by simp [outer])
  rcases (squares e hm).2.2.2.2.2 with ⟨ha,hb⟩ | ⟨hb,ha⟩ <;>
    simp [read, probe, ha, hb, h₁, h₂, h₃]

theorem outsideStar {j : Link} (hj : j ∈ supports) : j ≠ central ∧ j ∉ neighbors := by
  obtain ⟨e, he, hj⟩ := List.mem_flatMap.mp hj
  obtain ⟨_,_,_,h₁,h₂,h₃,h₄,h₅,h₆⟩ := separated he
  simp only [outer,List.mem_cons,List.not_mem_nil,or_false] at hj
  rcases hj with rfl | rfl | rfl
  · exact ⟨h₁,h₂⟩
  · exact ⟨h₃,h₄⟩
  · exact ⟨h₅,h₆⟩

theorem cardinal : neighbors.toFinset.card = 18 := by
  rw [List.toFinset_card_of_nodup YMFlip.geometry.2.2.1, YMFlip.geometry.2.1]

/-- Single-observable simultaneous readings, including both central signs. -/
theorem simultaneous {i : Link} (hi : i ∈ neighbors) (U : Link → Q)
    (hu : ∀ j, j ≠ central → j ≠ i → U j = 1) :
    observable U = 17 / 2 + coord 0 (U i) / 2 := by
  rw [star U (fun j hj => hu j (outsideStar hj).1 (fun hj' =>
    (outsideStar hj).2 (hj'.symm ▸ hi)))]
  have hmem := List.mem_toFinset.mpr hi
  rw [← Finset.add_sum_erase _ _ hmem]
  have hrest : (∑ j ∈ neighbors.toFinset.erase i, coord 0 (U j)) = 17 := by
    have hcard : (neighbors.toFinset.erase i).card = 17 := by
      rw [Finset.card_erase_of_mem hmem, cardinal]
    calc
      _ = ∑ _j ∈ neighbors.toFinset.erase i, (1 : ℝ) := by
        refine Finset.sum_congr rfl fun j hj => ?_
        obtain ⟨hne,hm⟩ := Finset.mem_erase.mp hj
        have hc : j ≠ central := fun hh => YMFlip.geometry.2.2.2
          (hh ▸ List.mem_toFinset.mp hm)
        rw [hu j hc hne]
        rfl
      _ = 17 := by simp [hcard]
  rw [hrest]
  ring

#print axioms face
#print axioms separated
#print axioms invariant
#print axioms continuousRead
#print axioms continuous
#print axioms star
#print axioms outsideStar
#print axioms cardinal
#print axioms simultaneous
end YMWitness18
