import YMSectorTime

/-! Kernel-checked rational witnesses for the temporal term in the Wilson
scripts 1070–1076, 1119–1125 and 1126–1132. The spatial bounds remain inputs.
The symmetric exponential error bound replaces the original cosh tail. -/
noncomputable section
namespace YMSectorTime
set_option maxHeartbeats 1200000

theorem mean443 : Chain 0.443 (G 2.401500563) := by
  refine ⟨5.592612018, 0.504168648, 5.571506662, 0.502900993, 5.570368923, 0.502832523, 5.570307463, 0.502828823, 5.570304142, 2.401500563, ?_⟩
  norm_num [Next, Round, G, H]

#print axioms mean443

theorem base443 (S : ℝ) (hs : S ≤ 2.25627) : Pass 0.443 0 S := by
  apply certify (c := 0.16058738) (X := 0.443) (mean443) (by norm_num) _ _ hs
  · norm_num [Feasible, D, V, G]
  · norm_num

#print axioms base443

theorem weight443 : 0.443 * Real.cosh 0.145 ≤ 0.447665203 := by
  have h := (abs_le.mp (Real.exp_bound (x := 0.145) (n := 7) (by norm_num) (by decide))).2
  have g := (abs_le.mp (Real.exp_bound (x := -0.145) (n := 7) (by norm_num) (by decide))).2
  norm_num [Finset.sum_range_succ, Nat.factorial] at h g
  rw [Real.cosh_eq]
  linarith

#print axioms weight443

theorem weighted443 (S : ℝ) (hs : S ≤ 2.24829) : Pass 0.443 0.145 S := by
  apply certify (c := 0.16042095) (X := 0.447665203) (mean443) weight443 _ _ hs
  · norm_num [Feasible, D, V, G]
  · norm_num

#print axioms weighted443

theorem mean444 : Chain 0.444 (G 2.407216535) := by
  refine ⟨5.593286404, 0.504965086, 5.572221358, 0.503699967, 5.571086041, 0.503631649, 5.571024726, 0.503627959, 5.571021414, 2.407216535, ?_⟩
  norm_num [Next, Round, G, H]

#print axioms mean444

theorem base444 (S : ℝ) (hs : S ≤ 2.2544) : Pass 0.444 0 S := by
  apply certify (c := 0.16037394) (X := 0.444) (mean444) (by norm_num) _ _ hs
  · norm_num [Feasible, D, V, G]
  · norm_num

#print axioms base444

theorem mean445 : Chain 0.445 (G 2.412933439) := by
  refine ⟨5.593959078, 0.505759736, 5.572934359, 0.504497162, 5.57180147, 0.504428996, 5.5717403, 0.504425315, 5.571736996, 2.412933439, ?_⟩
  norm_num [Next, Round, G, H]

#print axioms mean445

theorem base445 (S : ℝ) (hs : S ≤ 2.25253) : Pass 0.445 0 S := by
  apply certify (c := 0.1601607) (X := 0.445) (mean445) (by norm_num) _ _ hs
  · norm_num [Feasible, D, V, G]
  · norm_num

#print axioms base445

theorem weight445 : 0.445 * Real.cosh 0.13 ≤ 0.448765549 := by
  have h := (abs_le.mp (Real.exp_bound (x := 0.13) (n := 7) (by norm_num) (by decide))).2
  have g := (abs_le.mp (Real.exp_bound (x := -0.13) (n := 7) (by norm_num) (by decide))).2
  norm_num [Finset.sum_range_succ, Nat.factorial] at h g
  rw [Real.cosh_eq]
  linarith

#print axioms weight445

theorem weighted445 (S : ℝ) (hs : S ≤ 2.24609) : Pass 0.445 0.13 S := by
  apply certify (c := 0.16002679) (X := 0.448765549) (mean445) weight445 _ _ hs
  · norm_num [Feasible, D, V, G]
  · norm_num

#print axioms weighted445

theorem mean446 : Chain 0.446 (G 2.418651273) := by
  refine ⟨5.594630043, 0.5065526, 5.573645666, 0.505292579, 5.572515213, 0.505224567, 5.572454188, 0.505220895, 5.572450893, 2.418651273, ?_⟩
  norm_num [Next, Round, G, H]

#print axioms mean446

theorem base446 (S : ℝ) (hs : S ≤ 2.25066) : Pass 0.446 0 S := by
  apply certify (c := 0.15994764) (X := 0.446) (mean446) (by norm_num) _ _ hs
  · norm_num [Feasible, D, V, G]
  · norm_num

#print axioms base446

theorem weight446 : 0.446 * Real.cosh 0.14 ≤ 0.450377944 := by
  have h := (abs_le.mp (Real.exp_bound (x := 0.14) (n := 7) (by norm_num) (by decide))).2
  have g := (abs_le.mp (Real.exp_bound (x := -0.14) (n := 7) (by norm_num) (by decide))).2
  norm_num [Finset.sum_range_succ, Nat.factorial] at h g
  rw [Real.cosh_eq]
  linarith

#print axioms weight446

theorem weighted446 (S : ℝ) (hs : S ≤ 2.24317) : Pass 0.446 0.14 S := by
  apply certify (c := 0.15979224) (X := 0.450377944) (mean446) weight446 _ _ hs
  · norm_num [Feasible, D, V, G]
  · norm_num

#print axioms weighted446

end YMSectorTime
