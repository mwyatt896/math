import YMSwapWilson

/-! The symmetric rectangle retains at least exp(−4 |β| m)
of the unswapped density, where m counts shared faces. -/
open MeasureTheory Function Finset
noncomputable section
namespace YMSwap
variable {E P X : Type} [DecidableEq E] [Fintype P]

theorem farZero (i j : E) (u : Config E X) (F : Finset E)
    (T : Config E X → ℝ)
    (loc : ∀ U V, (∀ e ∈ F, U e = V e) → T U = T V)
    (far : ¬ (i ∈ F ∧ j ∈ F)) (z : Quad X) :
    curl (frozen i j T u) z = 0 := by
  rcases z with ⟨⟨x,x'⟩,y,y'⟩
  let g := frozen i j T u
  change (g (x,y) + g (x',y')) - (g (x,y') + g (x',y)) = 0
  by_cases hi : i ∈ F
  · have inner (a b c : X) : g (a,b) = g (a,c) := by
      apply loc
      intro e he
      have hej : e ≠ j := fun eq => far ⟨hi,eq ▸ he⟩
      simp only [put,update_of_ne hej]
    rw [inner x y y', inner x' y' y, sub_self]
  · have inner (a b c : X) : g (a,c) = g (b,c) := by
      apply loc
      intro e he
      have hei : e ≠ i := fun eq => hi (eq ▸ he)
      by_cases hej : e = j
      · subst e; simp only [put,update_self]
      simp only [put,update_of_ne hej,update_of_ne hei]
    rw [inner x x' y, inner x x' y', add_comm, sub_self]

theorem shared (i j : E) (u : Config E X) (F : P → Finset E)
    (T : P → Config E X → ℝ)
    (loc : ∀ p U V, (∀ e ∈ F p, U e = V e) → T p U = T p V)
    (bd : ∀ p U, |T p U| ≤ 1)
    (β : ℝ) (z : Quad X) :
    |curl (frozen i j (fun U => β * ∑ p, T p U) u) z| ≤
    4 * |β| * ((univ.filter fun p => i ∈ F p ∧ j ∈ F p).card : ℝ) := by
  let f := fun p => curl (frozen i j (T p) u) z
  let A := univ.filter fun p => i ∈ F p ∧ j ∈ F p
  have hsum : (∑ p ∈ A, f p) = ∑ p, f p := by
    refine sum_subset (filter_subset _ _) ?_
    intro p hp h
    exact farZero i j u _ _ (loc p) (fun g => h (mem_filter.mpr ⟨hp,g⟩)) z
  have hb (p : P) : |f p| ≤ 4 := by
    have ha (w : Quad X) : |diag (frozen i j (T p) u) w| ≤ 2 :=
      (abs_add_le _ _).trans ((add_le_add (bd _ _) (bd _ _)).trans (by norm_num))
    exact (abs_sub _ _).trans ((add_le_add (ha z) (ha (cross z))).trans (by norm_num))
  have eq : curl (frozen i j (fun U => β * ∑ p, T p U) u) z = β * ∑ p, f p := by
    unfold f curl diag frozen
    simp only [sum_sub_distrib, sum_add_distrib, mul_sub, mul_add]
  rw [eq, ← hsum, abs_mul]
  calc
    _ ≤ |β| * (∑ _p ∈ A, (4:ℝ)) := mul_le_mul_of_nonneg_left
      ((abs_sum_le_sum_abs _ _).trans (sum_le_sum fun p _ => hb p)) (abs_nonneg _)
    _ = _ := by rw [sum_const, nsmul_eq_mul]; unfold A; ring

variable [TopologicalSpace X] [CompactSpace X] [MeasurableSpace X]
    [BorelSpace X]
omit [TopologicalSpace X] [CompactSpace X] [BorelSpace X] in
theorem lower (μ : Measure X) [IsProbabilityMeasure μ] (S : X × X → ℝ)
    (z : Quad X) (M : ℝ) (h : |curl S z| ≤ M) :
    Real.exp (-M) * pair (density μ S) z ≤ symm (density μ S) z := by
  let Z := ∫ v, Real.exp (S v) ∂two μ
  have eq (w : Quad X) : pair (density μ S) w = Real.exp (diag S w) / (Z * Z) := by
    unfold pair density diag Z
    rw [div_mul_div_comm,Real.exp_add]
  unfold symm
  rw [eq, eq, ← mul_div_assoc, ← Real.exp_add]
  have hn : 0 ≤ M := (abs_nonneg _).trans h
  have hm : diag S z - diag S (cross z) ≤ M := (le_abs_self _).trans h
  apply le_min <;> apply div_le_div_of_nonneg_right _ (mul_self_nonneg _) <;>
    apply Real.exp_le_exp.mpr <;> linarith

variable [Group X] [IsTopologicalGroup X]
theorem wilsonLower (a b c d : P → E) (tr : X → ℝ) (htr : ∀ x, |tr x| ≤ 1)
    (i j : E) (u : Config E X) (β : ℝ) (z : Quad X) :
    let m := ((univ.filter fun p => i ∈ YMColumn.faces a b c d p ∧
      j ∈ YMColumn.faces a b c d p).card : ℝ)
    let p := density (H X) (frozen i j (score a b c d tr β) u)
    Real.exp (-(4 * |β| * m)) * pair p z ≤ symm p z := by
  let F := YMColumn.faces a b c d
  let T := fun p (U : Config E X) => tr (U (a p)*U (b p)*(U (c p))⁻¹*(U (d p))⁻¹)
  have loc : ∀ p U V, (∀ e ∈ F p, U e = V e) → T p U = T p V := by
    intro p U V eq
    unfold T
    rw [eq (a p) (by simp [F,YMColumn.faces]), eq (b p) (by simp [F,YMColumn.faces]),
        eq (c p) (by simp [F,YMColumn.faces]), eq (d p) (by simp [F,YMColumn.faces])]
  exact lower _ _ _ _ (shared i j u F T loc (fun _ _ => htr _) β z)

#print axioms farZero
#print axioms shared
#print axioms lower
#print axioms wilsonLower
end YMSwap
end
