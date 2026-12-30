import WyattTrace
open YangMills YangMills.Wilson MeasureTheory
open scoped InnerProductSpace
set_option autoImplicit false
noncomputable section
namespace WyattYM.Selection

variable {g : GaugeGroup} (A : Selection g)

/-- The trace label acts on the common domain. It is impossible for
every *single* field applied to the vacuum to stay on its line. -/
theorem fieldExcitation :
    ∃ (label : A.T.labels.carrier) (f : YangMills.TestFunction),
      ∀ c : ℂ, A.T.theory.fields.field label f A.T.theory.fields.vacuum ≠
        c • A.T.theory.fields.vacuum := by
  let F := A.T.theory.fields
  have laws : F.DomainAxioms := A.limit.reconstruction.axioms.w1.domain
  by_contra! h
  have all (w : List (A.T.labels.carrier × YangMills.TestFunction)) :
      ∃ c : ℂ, F.vector w = c • F.vacuum := by
    induction w with
    | nil => exact ⟨1, (one_smul ℂ F.vacuum).symm⟩
    | cons u w ih =>
      obtain ⟨c,hc⟩ := ih
      obtain ⟨b,hb⟩ := h u.1 u.2
      change F.field u.1 u.2 F.vacuum = b • F.vacuum at hb
      exact ⟨c*b, by rw [FieldSystem.vector,hc,map_smul,hb,smul_smul]⟩
  have sub : F.domain ≤ Submodule.span ℂ ({F.vacuum.1} : Set A.T.H.carrier) := by
    refine laws.cyclicVacuum.le.trans ?_
    apply Submodule.span_le.mpr
    rintro _ ⟨w,rfl⟩
    obtain ⟨c,hc⟩ := all w
    exact Submodule.mem_span_singleton.mpr ⟨c,congrArg Subtype.val hc.symm⟩
  obtain ⟨f,hf⟩ := A.traceField
  let tr := A.T.toLabel 4 A.T.centeredTrace
  obtain ⟨b,hb⟩ := h tr f
  change F.field tr f F.vacuum = b • F.vacuum at hb
  have cent : ⟪F.vacuum.1,(F.field tr f F.vacuum).1⟫_ℂ = 0 := A.limit.trace.centered f
  rw [hb, Submodule.coe_smul_of_tower, inner_smul_right, inner_self_eq_norm_sq_to_K,
    laws.normalizedVacuum] at cent
  have hz : b = 0 := by simpa using cent
  rw [hz,zero_smul] at hb
  apply hf
  apply LinearMap.ext
  intro x
  obtain ⟨c,hc⟩ := Submodule.mem_span_singleton.mp (sub x.property)
  have hx : c • F.vacuum = x := Subtype.ext hc
  change F.field tr f x = 0
  rw [← hx,map_smul,hb,smul_zero]

/-- The presentation by a token at all scales is fixed before smearing.
Only the resulting *one-field* state is centered by subtracting its
projection on the vacuum. -/
theorem tokenExcitation :
    ∃ (v : A.C.Token) (f : YangMills.TestFunction) (c : ℂ),
      let u := A.T.project v
      let F := A.T.theory.fields
      let x := (F.field (A.T.toLabel u.1 u.2) f F.vacuum).1 - c • F.vacuum.1
      x ≠ 0 ∧ ⟪F.vacuum.1,x⟫_ℂ = 0 := by
  obtain ⟨label,f,h⟩ := A.fieldExcitation
  obtain ⟨u,hu⟩ := A.limit.reconstruction.covers label
  change A.T.toLabel u.1 u.2 = label at hu
  let F := A.T.theory.fields
  let c := ⟪F.vacuum.1,(F.field label f F.vacuum).1⟫_ℂ
  refine ⟨A.lift u,f,c,?_⟩
  rw [A.projectLift]
  dsimp only
  rw [hu]
  refine ⟨fun he => h c (Subtype.ext (sub_eq_zero.mp he)),?_⟩
  rw [inner_sub_right,inner_smul_right,inner_self_eq_norm_sq_to_K,
    A.limit.reconstruction.axioms.w1.domain.normalizedVacuum]
  simp [c,F]

#print axioms fieldExcitation
#print axioms tokenExcitation
end WyattYM.Selection
