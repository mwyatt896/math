import WyattPassage

/- The three moments can be compared on finite superpositions of
vacuum-centered selected Wightman words. No continuity of the Wilson test
family or common choice of cutoff subsequence is needed. -/
set_option autoImplicit false
noncomputable section
open YangMills MeasureTheory Filter Topology WyattYM.Scale WyattColor.Erasure
open scoped InnerProductSpace
namespace WyattYM.Selection
variable {g : GaugeGroup} (A : Selection g)

def subtractVacuum : A.T.H.Operator :=
  let Ω := A.T.theory.fields.vacuum.1
  ContinuousLinearMap.id ℂ _ - (innerSL ℂ Ω).smulRight Ω

theorem subtractVacuum_apply (x : A.T.H.carrier) :
    A.subtractVacuum x = x - ⟪A.T.theory.fields.vacuum.1,x⟫_ℂ • A.T.theory.fields.vacuum.1 :=
  rfl

def wordCore : Submodule ℂ A.T.H.carrier :=
  Submodule.span ℂ (Set.range fun w => A.subtractVacuum (A.T.theory.fields.vector w).1)

theorem wordCore_eq :
    A.wordCore = A.T.theory.fields.domain.map A.subtractVacuum.toLinearMap := by
  rw [A.limit.reconstruction.axioms.w1.domain.cyclicVacuum, Submodule.map_span,
    ← Set.range_comp]
  rfl

theorem wordCore_orthogonal {x : A.T.H.carrier} (hx : x ∈ A.wordCore) : A.vacuumPerp x := by
  rw [A.wordCore_eq] at hx
  obtain ⟨y,_,rfl⟩ := hx
  change ⟪A.T.theory.fields.vacuum.1,A.subtractVacuum y⟫_ℂ = 0
  rw [A.subtractVacuum_apply,inner_sub_right,inner_smul_right,inner_self_eq_norm_sq_to_K,
    A.limit.reconstruction.axioms.w1.domain.normalizedVacuum]
  simp

theorem wordCore_dense {x : A.T.H.carrier} (hx : A.vacuumPerp x) :
    x ∈ closure (A.wordCore : Set A.T.H.carrier) := by
  have id : A.subtractVacuum x = x := by
    unfold vacuumPerp at hx
    rw [A.subtractVacuum_apply,hx,zero_smul,sub_zero]
  rw [A.wordCore_eq, ← id]
  exact mem_closure_image A.subtractVacuum.continuous.continuousAt
    (A.limit.reconstruction.axioms.w1.domain.denseDomain x)


/-- The order of the finite volume and mesh quantifiers agrees with Matches. -/
def GramOn (C : Set A.T.H.carrier) (S : A.T.H.Operator) (V : A.Tests) : Prop :=
  ∀ z ∈ C, ∀ ε : ℝ, 0 < ε → ∀ b : ℕ,
    ∃ j, b ≤ j ∧ ∀ k : ℕ, ∃ N, k ≤ N ∧ ∃ f y : Field A N j, V N j f ∧
      A.GramPair S z ε N j f y

def WordMatches (S : A.T.H.Operator) (V : A.Tests) : Prop :=
  A.GramOn A.wordCore S V

/-- Approximate all three target moments with one vector from C.
The lattice witnesses at half tolerance can then be reused verbatim. -/
theorem extendGram {C : Set A.T.H.carrier} {S : A.T.H.Operator} {V : A.Tests}
    (approx : ∀ z, A.vacuumPerp z → z ∈ closure C) (test : A.GramOn C S V) :
    A.Matches S V := by
  intro z hz ε hε b
  let mid := fun w => ‖w + S (S w)‖^2
  let edge := fun w => 2*(‖S w‖^2 + ‖S (S w)‖^2)
  let cross := fun w => 2*(⟪S (w + S (S w)), S w⟫_ℂ).re
  have cm : Continuous mid := by unfold mid; fun_prop
  have ce : Continuous edge := by unfold edge; fun_prop
  have cc : Continuous cross := by unfold cross; fun_prop
  have near (r : A.T.H.carrier → ℝ) (hr : Continuous r) :
      ∀ᶠ w in 𝓝 z, |r w - r z| < ε/2 := by
    simpa only [Real.dist_eq] using Metric.tendsto_nhds.mp (hr.tendsto z) _ (half_pos hε)
  obtain ⟨w,hw,hm,he,hc⟩ :=
    ((mem_closure_iff_frequently.mp (approx z hz)).and_eventually
      ((near mid cm).and ((near edge ce).and (near cross cc)))).exists
  obtain ⟨j,hj,next⟩ := test w hw _ (half_pos hε) b
  refine ⟨j,hj,fun k => ?_⟩
  obtain ⟨N,hN,f,y,v,t⟩ := next k
  refine ⟨N,hN,f,y,v, t.read, ?_, ?_, ?_⟩
  · unfold mid at hm
    rw [abs_le]
    constructor <;> linarith only [abs_le.mp t.mid, abs_lt.mp hm]
  · unfold edge at he
    linarith only [t.edge,(abs_lt.mp he).2]
  · unfold cross at hc
    linarith only [t.cross,(abs_lt.mp hc).1]

theorem extendMatches {S : A.T.H.Operator} {V : A.Tests}
    (test : A.WordMatches S V) : A.Matches S V :=
  A.extendGram (fun _ hz => A.wordCore_dense hz) test

theorem wordMatches_iff {S : A.T.H.Operator} {V : A.Tests} :
    A.WordMatches S V ↔ A.Matches S V :=
  ⟨A.extendMatches,fun h z hz => h z (A.wordCore_orthogonal hz)⟩

theorem wordStep :
    ∃ S : A.T.H.Operator, S.IsPositive ∧ (∀ x, ‖S x‖ ≤ ‖x‖) ∧ A.Laplace S ∧
      ∀ (V : A.Tests) (η : ℝ), 0 < η → η < 8 → A.WordMatches S V →
        A.Floor V η → A.excluded (Real.artanh (η/8)) := by
  obtain ⟨S,sp,contract,lap,step⟩ := A.oneStep
  exact ⟨S,sp,contract,lap,fun V η hη hu h => step V η hη hu (A.extendMatches h)⟩

/-- Use one cutoff-independent token for each field insertion. -/
def tokenLetter (t : A.C.Token × YangMills.TestFunction) :
    A.T.labels.carrier × YangMills.TestFunction :=
  let u := A.T.project t.1
  (A.T.toLabel u.1 u.2,t.2)

theorem tokenLetter_onto : Function.Surjective A.tokenLetter := by
  rintro ⟨label,test⟩
  obtain ⟨u,hu⟩ := A.limit.reconstruction.covers label
  change A.T.toLabel u.1 u.2 = label at hu
  refine ⟨(A.lift u,test),?_⟩
  refine (congrArg (fun v : A.T.Tag => (A.T.toLabel v.1 v.2,test)) (A.projectLift u)).trans ?_
  exact congrArg (fun a => (a,test)) hu

def tokenVector (w : List (A.C.Token × YangMills.TestFunction)) : A.T.H.carrier :=
  A.subtractVacuum (A.T.theory.fields.vector (w.map A.tokenLetter)).1

theorem wordCore_tokens : A.wordCore = Submodule.span ℂ (Set.range A.tokenVector) := by
  unfold wordCore
  congr 1
  ext x
  constructor
  · rintro ⟨w,rfl⟩
    obtain ⟨v,rfl⟩ := (List.map_surjective_iff.mpr A.tokenLetter_onto) w
    exact ⟨v,rfl⟩
  · rintro ⟨v,rfl⟩
    exact ⟨v.map A.tokenLetter,rfl⟩

theorem wordCore_finite {x : A.T.H.carrier} :
    x ∈ A.wordCore ↔ ∃ c : List (A.C.Token × YangMills.TestFunction) →₀ ℂ,
      (c.sum fun w a => a • A.tokenVector w) = x := by
  rw [A.wordCore_tokens]
  exact Finsupp.mem_span_range_iff_exists_finsupp

#print axioms tokenLetter_onto
#print axioms wordCore_tokens
#print axioms wordCore_finite
#print axioms subtractVacuum_apply
#print axioms wordCore_eq
#print axioms wordCore_orthogonal
#print axioms wordCore_dense
#print axioms extendGram
#print axioms extendMatches
#print axioms wordMatches_iff
#print axioms wordStep
end WyattYM.Selection
