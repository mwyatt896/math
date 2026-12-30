import WyattRecover

/-! Local certificates for the eight-color decoder.
A pair of local tests only needs to control the symmetric sum of its two
ordered contributions. An antisymmetric response incurs no loss.
Only tests assigned the same color incur a joint Gram cost. -/

open scoped RealInnerProductSpace
open Finset
noncomputable section
namespace WyattRecover
variable {I : Type*} [Fintype I]

/-- Charge a signed matrix to local squared size budgets. -/
theorem budget (a M : I → I → ℝ) (u : I → ℝ) (B : ℝ)
    (entry : ∀ i j, a i j + a j i ≤ M i j * u i ^ 2 + M j i * u j ^ 2)
    (row : ∀ i, ∑ j, M i j ≤ B) :
    (∑ i, ∑ j, a i j) ≤ B * ∑ i, u i ^ 2 := by
  have H := sum_le_sum (s:=univ) fun i _ =>
    sum_le_sum (s:=univ) fun j _ => entry i j
  simp_rw [sum_add_distrib] at H
  rw [show (∑ i, ∑ j, a j i) = ∑ i, ∑ j, a i j from sum_comm,
      show (∑ i, ∑ j, M j i * u j ^ 2) = ∑ i, ∑ j, M i j * u i ^ 2 from sum_comm] at H
  have G : (∑ i, ∑ j, M i j * u i ^ 2) ≤ B * ∑ i, u i ^ 2 := by
    rw [mul_sum]
    refine sum_le_sum fun i _ => ?_
    rw [← sum_mul]
    exact mul_le_mul_of_nonneg_right (row i) (sq_nonneg _)
  linarith only [H,G]

/-- A local geometric-mean estimate may be split with any positive weights. -/
theorem weighted {a h x y u v : ℝ} (hh : 0 ≤ h) (hu : 0 < u) (hv : 0 < v)
    (pair : a ≤ 2*h*x*y) :
    a ≤ (h*v/u)*x^2 + (h*u/v)*y^2 := by
  refine pair.trans ?_
  field_simp
  linarith only [mul_nonneg hh (sq_nonneg (v*x-u*y))]

variable {E F : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
    [NormedAddCommGroup F] [InnerProductSpace ℝ F]
    (color : I → Fin 8) (W : I → E →L[ℝ] F)

def grouped (c : Fin 8) : E →L[ℝ] F :=
  ∑ i, if color i = c then W i else 0

theorem groupPair (x : E) (y : Fin 8 → F) :
    (∑ c, ⟪y c, grouped color W c x⟫) = ∑ i, ⟪y (color i),W i x⟫ := by
  unfold grouped
  simp_rw [_root_.sum_apply,inner_sum]
  rw [sum_comm]
  refine sum_congr rfl fun i _ => ?_
  rw [sum_eq_single (color i)]
  · simp
  · intro c _ ne
    simp [Ne.symm ne]
  · simp

theorem groupGram (x : E) :
    energy (fun c => grouped color W c x) =
      ∑ i, ∑ j, if color i = color j then ⟪W i x,W j x⟫ else 0 := by
  unfold energy
  simp_rw [← real_inner_self_eq_norm_sq]
  rw [groupPair]
  refine sum_congr rfl fun i _ => ?_
  unfold grouped
  rw [_root_.sum_apply, sum_inner]
  refine sum_congr rfl fun j _ => ?_
  by_cases h : color i = color j
  · simp [h,real_inner_comm]
  · simp [h,Ne.symm h]

theorem witnessGram (x : E) (M : I → I → ℝ) (u : I → ℝ) (B : ℝ)
    (same : ∀ i j, color i = color j →
      2*⟪W i x,W j x⟫ ≤ M i j * u i ^ 2 + M j i * u j ^ 2)
    (diff : ∀ i j, color i ≠ color j → M i j = 0)
    (row : ∀ i, ∑ j, M i j ≤ B) :
    energy (fun c => grouped color W c x) ≤ B * ∑ i, u i ^ 2 := by
  rw [groupGram]
  refine budget _ M u B ?_ row
  intro i j
  by_cases h : color i = color j
  · rw [if_pos h,if_pos h.symm,real_inner_comm (W i x) (W j x),←two_mul]
    exact same i j h
  · simp only [if_neg h,if_neg (Ne.symm h),diff i j h,diff j i (Ne.symm h),zero_mul,le_refl]

variable [DecidableEq I]
def deficit (R : E →L[ℝ] (Fin 8 → F)) (P : I → E →L[ℝ] E) (a : ℝ)
    (x : E) (i j : I) :=
  (if i=j then a * ‖P i x‖^2 else 0) - ⟪R (P j x) (color i),W i x⟫

theorem groupResponse (R : E →L[ℝ] (Fin 8 → F)) (P : I → E →L[ℝ] E)
    (x : E) (split : (∑ i, P i x) = x) (size : (∑ i, ‖P i x‖^2) = ‖x‖^2)
    (a q : ℝ) (M : I → I → ℝ)
    (entry : ∀ i j, deficit color W R P a x i j + deficit color W R P a x j i ≤
      M i j * ‖P i x‖^2 + M j i * ‖P j x‖^2)
    (row : ∀ i, ∑ j, M i j ≤ q) :
    (a-q)*‖x‖^2 ≤ ∑ c, ⟪R x c, grouped color W c x⟫ := by
  have h := budget (deficit color W R P a x) M (fun i => ‖P i x‖) q entry row
  have aux (i : I) : (∑ j, deficit color W R P a x i j) =
      a * ‖P i x‖^2 - ⟪R x (color i),W i x⟫ := by
    unfold deficit
    rw [sum_sub_distrib,sum_ite_eq,if_pos (mem_univ i),←sum_inner]
    have h' : (∑ j, R (P j x) (color i)) = R x (color i) := by
      rw [←Finset.sum_apply,←map_sum,split]
    rw [h']
  simp_rw [aux,sum_sub_distrib,←mul_sum,size] at h
  rw [groupPair]
  linarith only [h]

/-- Independent local pair budgets. W i may be chosen before R is analyzed.
No row sum grows with the number of pieces when the interactions are summable. -/
structure Local (R : E →L[ℝ] (Fin 8 → F)) (P : I → E →L[ℝ] E)
    (M N : I → I → ℝ) (a q B : ℝ) : Prop where
  split (x : E) : (∑ i, P i x) = x
  size (x : E) : (∑ i, ‖P i x‖^2) = ‖x‖^2
  same (x : E) (i j : I) : color i = color j →
      2*⟪W i x,W j x⟫ ≤ M i j * ‖P i x‖^2 + M j i * ‖P j x‖^2
  diff (i j : I) : color i ≠ color j → M i j = 0
  gramRow (i : I) : ∑ j, M i j ≤ B
  entry (x : E) (i j : I) : deficit color W R P a x i j + deficit color W R P a x j i ≤
      N i j * ‖P i x‖^2 + N j i * ‖P j x‖^2
  lossRow (i : I) : ∑ j, N i j ≤ q

variable {color W} {R : E →L[ℝ] (Fin 8 → F)} {P : I → E →L[ℝ] E}
    {M N : I → I → ℝ} {a q B : ℝ}

theorem Local.gram (h : Local color W R P M N a q B) (x : E) :
    energy (fun c => grouped color W c x) ≤ B * ‖x‖^2 := by
  have b := witnessGram color W x M (fun i => ‖P i x‖) B (h.same x) h.diff h.gramRow
  rwa [h.size] at b

theorem Local.response (h : Local color W R P M N a q B) (x : E) :
    (a-q) * ‖x‖^2 ≤ ∑ c, ⟪R x c,grouped color W c x⟫ :=
  groupResponse color W R P x (h.split x) (h.size x) a q N (h.entry x) h.lossRow

theorem Local.price (h : Local color W R P M N a q B) (hq : q < a) (hB : 0 < B)
    (x : E) (price : Fin 8 → ℝ) (hp : ∀ c, ‖R x c‖^2 ≤ price c ^ 2) :
    ((a-q)^2 / B) * ‖x‖^2 ≤ ∑ c, price c ^ 2 := by
  have h' := cost (sub_pos.mpr hq) hB.le (h.response x) (h.gram x)
  rw [div_mul_eq_mul_div,div_le_iff₀ hB,mul_comm _ B]
  exact h'.trans (mul_le_mul_of_nonneg_left (sum_le_sum (fun c _ => hp c)) hB.le)

theorem Local.recover [CompleteSpace E] [CompleteSpace F]
    (h : Local color W R P M N a q B) (hq : q < a) (hB : 0 < B) :
    ∃ D : (Fin 8 → F) →L[ℝ] E, (∀ x, D (R x) = x) ∧
      ∀ x noise, (a-q)^2 * ‖D (R x + noise) - x‖^2 ≤ B * energy noise := by
  obtain ⟨D,left,bound⟩ := decoder R (grouped color W) (sub_pos.mpr hq) hB.le h.response h.gram
  refine ⟨D,left,fun x noise => ?_⟩
  rw [map_add,left,add_sub_cancel_left]
  exact bound noise

#print axioms Local.gram
#print axioms Local.response
#print axioms Local.price
#print axioms Local.recover

#print axioms budget
#print axioms weighted
#print axioms groupPair
#print axioms groupGram
#print axioms witnessGram
#print axioms groupResponse
end WyattRecover
