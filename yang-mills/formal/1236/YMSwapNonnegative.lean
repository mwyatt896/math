import YMReferenceLink
open MeasureTheory Function Finset YMRotations Metric
open scoped Quaternion
noncomputable section
namespace YMLiftCost

local instance : MeasurableSpace Q := borel Q
local instance : BorelSpace Q := ⟨rfl⟩
local instance : CompactSpace Q := isCompact_iff_compactSpace.mp (isCompact_sphere _ _)

variable {E P : Type} [DecidableEq E] [Fintype P] [Fintype E]
variable (A B C D : P → E) (β : ℝ)

omit [Fintype E] in
theorem farLink (i j : E)
    (far : ∀ p, i ∈ YMColumn.faces A B C D p → j ∉ YMColumn.faces A B C D p)
    (U : E → Q) (v : Q) :
    YMColumn.link A B C D (coord 0) β i (update U j v) =
      YMColumn.link A B C D (coord 0) β i U := by
  let F := YMColumn.faces A B C D
  let T := fun p (W : E → Q) => YMProbeGauge.probe (A p) (B p) (C p) (D p) W
  have loc : ∀ p U V, (∀ e ∈ F p, U e = V e) → T p U = T p V := by
    intro p M N eq
    unfold T YMProbeGauge.probe
    rw [eq (A p) (by simp [F,YMColumn.faces]), eq (B p) (by simp [F,YMColumn.faces]),
        eq (C p) (by simp [F,YMColumn.faces]), eq (D p) (by simp [F,YMColumn.faces])]
  have restrict := YMComparison.restrictLaw (YMHaar.normalized Q) F T loc β i
  refine (restrict (update U j v)).trans (Eq.trans ?_ (restrict U).symm)
  apply congrArg (YMMeasure.law (YMHaar.normalized Q))
  funext u
  unfold YMComparison.score
  congr 1
  apply sum_congr rfl
  intro p hp
  apply loc
  intro e he
  have hej : e ≠ j := fun eq => far p (mem_filter.mp hp).2 (eq ▸ he)
  by_cases hei : e = i
  · subst e; simp only [update_self]
  simp only [update_of_ne hej, update_of_ne hei]

omit [Fintype E] in
theorem farBlind (i j : E) (hne : i ≠ j)
    (far : ∀ p, i ∈ YMColumn.faces A B C D p → j ∉ YMColumn.faces A B C D p)
    (g : (E → Q) → ℝ) (hg : ∀ U v, g (update U j v) = g U)
    (U : E → Q) (v : Q) :
    r A B C D β i g (update U j v) = r A B C D β i g U := by
  unfold r predict
  rw [hg, farLink A B C D β i j far]
  simp only [update_comm hne.symm, hg]

omit [Fintype E] in
theorem residualSub (i : E) (f g : (E → Q) → ℝ) (hf : Continuous f) (hg : Continuous g)
    (U : E → Q) :
    r A B C D β i (f-g) U = r A B C D β i f U - r A B C D β i g U := by
  let K := YMColumn.link A B C D (coord 0) β i U
  letI : IsProbabilityMeasure K := YMMeasure.probability (YMHaar.normalized Q)
    (fun v => score A B C D β (update U i v))
    ((score_cont A B C D β).comp (continuous_const.update i continuous_id))
  have hi : Integrable (fun v => f (update U i v)) K :=
    YMReference.ic K (hf.comp (continuous_const.update i continuous_id))
  have hj : Integrable (fun v => g (update U i v)) K :=
    YMReference.ic K (hg.comp (continuous_const.update i continuous_id))
  simp only [r, predict, Pi.sub_apply]
  erw [integral_sub hi hj]
  ring

/-- Exact integral identity for two links that do not occur together. -/
theorem farSquare (i j : E) (hne : i ≠ j)
    (far : ∀ p, i ∈ YMColumn.faces A B C D p → j ∉ YMColumn.faces A B C D p)
    (f : (E → Q) → ℝ) (hf : Continuous f) :
    (∫ U, r A B C D β i f U * r A B C D β j f U ∂μ A B C D β) =
    energy A B C D β i (r A B C D β j f) := by
  let ν := μ A B C D β
  letI : IsProbabilityMeasure ν :=
    YMMeasure.wilsonProbability A B C D _ (continuous_coord 0) β
  let g := predict A B C D β j f
  let s := r A B C D β j f
  let k := r A B C D β i s
  let p := predict A B C D β i s
  let t := r A B C D β i g
  have cg : Continuous g := predict_cont A B C D β j f hf
  have cs : Continuous s := hf.sub cg
  have cp : Continuous p := predict_cont A B C D β i s cs
  have ck : Continuous k := cs.sub cp
  have ct : Continuous t := cg.sub (predict_cont A B C D β i g cg)
  have op : (∫ U, p U * k U ∂ν) = 0 :=
    linkOrth A B C D β i s p cs cp (predict_blind A B C D β i s)
  have ot : (∫ U, t U * s U ∂ν) = 0 :=
    linkOrth A B C D β j f t hf ct
      (farBlind A B C D β i j hne far g (predict_blind A B C D β j f))
  have eq : (fun U => r A B C D β i f U * s U) =
      fun U => k U ^ 2 + p U * k U + t U * s U := by
    funext U
    have a : k U = r A B C D β i f U - t U := residualSub A B C D β i f g hf cg U
    have b : k U = s U - p U := rfl
    have ha : r A B C D β i f U = k U + t U := by linarith
    rw [ha, b]
    ring
  have h1 : Integrable (fun U => k U ^ 2) ν := YMReference.ic _ (ck.pow 2)
  have h2 : Integrable (fun U => p U * k U) ν := YMReference.ic _ (cp.mul ck)
  have h3 : Integrable (fun U => t U * s U) ν := YMReference.ic _ (ct.mul cs)
  change (∫ U, r A B C D β i f U * s U ∂ν) = ∫ U, k U ^ 2 ∂ν
  rw [eq]
  erw [integral_add (h1.add h2) h3, integral_add h1 h2, op, ot, add_zero, add_zero]

theorem farNonnegative (i j : E) (hne : i ≠ j)
    (far : ∀ p, i ∈ YMColumn.faces A B C D p → j ∉ YMColumn.faces A B C D p)
    (f : (E → Q) → ℝ) (hf : Continuous f) :
    0 ≤ ∫ U, r A B C D β i f U * r A B C D β j f U ∂μ A B C D β := by
  rw [farSquare A B C D β i j hne far f hf]
  exact integral_nonneg (fun U => sq_nonneg _)

#print axioms farLink
#print axioms farBlind
#print axioms residualSub
#print axioms farSquare
#print axioms farNonnegative
end YMLiftCost
end
