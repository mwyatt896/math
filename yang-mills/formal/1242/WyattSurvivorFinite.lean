import WyattSurvivorWeak
open YangMills Filter Set
open scoped Topology InnerProductSpace
noncomputable section
namespace WyattYM.Survivor
variable {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℂ H]
    {I : Type*}

/-- A finite test family for a scalar reading at each target precision.
The admissibility condition can restrict to centered states. -/
def monitored (B : Set H) (test : I → H → ℝ) : Submodule ℂ H where
  carrier := {y | ∀ ε : ℝ, 0 < ε → ∃ s : Finset I, ∃ η : ℝ, 0 < η ∧
    ∀ x ∈ B, (∀ i ∈ s, test i x < η) → ‖⟪y,x⟫_ℂ‖ < ε}
  zero_mem' := by
    intro ε he
    exact ⟨∅,1,one_pos,fun _ _ _ => by simpa⟩
  add_mem' := by
    classical
    intro y z hy hz ε he
    obtain ⟨s,a,ha,left⟩ := hy _ (half_pos he)
    obtain ⟨t,b,hb,right⟩ := hz _ (half_pos he)
    refine ⟨s ∪ t,min a b,lt_min ha hb,?_⟩
    intro x hx h
    have l := left x hx (fun i hi =>
      (lt_min_iff.mp (h i (Finset.mem_union_left _ hi))).1)
    have r := right x hx (fun i hi =>
      (lt_min_iff.mp (h i (Finset.mem_union_right _ hi))).2)
    rw [inner_add_left]
    exact (norm_add_le _ _).trans_lt (by linarith only [l,r])
  smul_mem' := by
    intro a y hy ε he
    obtain ⟨s,b,hb,h⟩ := hy _ (div_pos he (by positivity : 0 < ‖a‖ + 1))
    refine ⟨s,b,hb,?_⟩
    intro x hx ht
    rw [inner_smul_left, norm_mul, starRingEnd_apply, norm_star]
    have low := (lt_div_iff₀ (by positivity)).mp (h x hx ht)
    linarith only [low,norm_nonneg ⟪y,x⟫_ℂ]

theorem combine {B : Set H} (test : I → H → ℝ) (s : Finset H)
    (hs : ∀ y ∈ s, y ∈ monitored B test) {ε : ℝ} (he : 0 < ε) :
    ∃ r : Finset I, ∃ η : ℝ, 0 < η ∧
      ∀ x ∈ B, (∀ i ∈ r, test i x < η) → ∀ y ∈ s, ‖⟪y,x⟫_ℂ‖ < ε := by
  classical
  induction s using Finset.induction_on with
  | empty => exact ⟨∅,1,one_pos,by simp⟩
  | @insert y s _ ih =>
    obtain ⟨r,a,ha,first⟩ := hs y (Finset.mem_insert_self y s) ε he
    obtain ⟨t,b,hb,rest⟩ := ih (fun z hz => hs z (Finset.mem_insert_of_mem hz))
    refine ⟨r ∪ t,min a b,lt_min ha hb,?_⟩
    intro x hx h z hz
    rcases Finset.mem_insert.mp hz with hz | hz
    · subst z
      exact first x hx (fun i hi => (lt_min_iff.mp (h i (Finset.mem_union_left _ hi))).1)
    · exact rest x hx (fun i hi => (lt_min_iff.mp (h i (Finset.mem_union_right _ hi))).2) z hz

/-- Every compact probe family at fixed precision is controlled by
finitely many tests, provided their monitored subspace is dense. -/
theorem compactTests (B : Set H) (test : I → H → ℝ)
    (dense : Dense (monitored B test : Set H))
    {K : Set H} (compact : IsCompact K) {ε : ℝ} (he : 0 < ε) :
    ∃ r : Finset I, ∃ η : ℝ, 0 < η ∧ ∀ x ∈ B, ‖x‖ ≤ 1 →
      (∃ u ∈ K, ε ≤ ‖⟪u,x⟫_ℂ‖) → ∃ i ∈ r, η ≤ test i x := by
  classical
  let S := monitored B test
  have cover : K ⊆ ⋃ y : S, Metric.ball (y:H) (ε/2) := by
    intro u _
    obtain ⟨y,hy,h⟩ := dense.exists_dist_lt u (half_pos he)
    exact mem_iUnion.mpr ⟨⟨y,hy⟩,h⟩
  obtain ⟨F,hF⟩ := compact.elim_finite_subcover
    (fun y : S => Metric.ball (y:H) (ε/2)) (fun _ => Metric.isOpen_ball) cover
  have hmem : ∀ y ∈ F.image (fun z : S => (z : H)), y ∈ S := by
    intro y hy
    obtain ⟨z,_,rfl⟩ := Finset.mem_image.mp hy
    exact z.2
  obtain ⟨r,η,hη,read⟩ := combine (B:=B) test _ hmem (half_pos he)
  refine ⟨r,η,hη,?_⟩
  rintro x hx hb ⟨u,hu,h⟩
  by_contra! fail
  obtain ⟨v,hv⟩ := mem_iUnion.mp (hF hu)
  obtain ⟨mem,hv⟩ := mem_iUnion.mp hv
  have close : dist u (v:H) < ε/2 := hv
  have small := read x hx fail v (Finset.mem_image_of_mem _ mem)
  linarith only [close,small,h,perturb u (v:H) _ hb]

/-- No quantitative spectral assumption. Vacuum uniqueness suffices. -/
theorem denseTranslations [CompleteSpace H] (U : I → H →L[ℂ] H)
    (Ω : H) (rigid : ∀ y : H, (∀ a, U a y = y) → ∃ scalar : ℂ, scalar • Ω = y) :
    Dense (monitored {x | ⟪Ω,x⟫_ℂ = 0} (fun a x => ‖U a x - x‖) : Set H) := by
  let S := monitored {x | ⟪Ω,x⟫_ℂ = 0} (fun a x => ‖U a x - x‖)
  have sv : Ω ∈ S := by
    intro ε he
    refine ⟨∅,1,one_pos,?_⟩
    intro x hx _
    change ⟪Ω,x⟫_ℂ = 0 at hx
    simpa only [hx,norm_zero] using he
  have diff (a : I) (w : H) : (U a).adjoint w - w ∈ S := by
    intro ε he
    refine ⟨{a},ε/(‖w‖+1),by positivity,?_⟩
    intro x _ ht
    rw [inner_sub_left,ContinuousLinearMap.adjoint_inner_left,← inner_sub_right]
    have h : ‖U a x - x‖ < ε/(‖w‖+1) := ht a (Finset.mem_singleton_self _)
    have low := (lt_div_iff₀ (by positivity)).mp h
    exact (norm_inner_le_norm _ _).trans_lt (by linarith only [low,norm_nonneg (U a x - x)])
  have bot : Sᗮ = ⊥ := by
    apply bot_unique
    intro y hy
    have orth := (Submodule.mem_orthogonal _ _).mp hy
    have fixedU (a : I) : U a y = y := by
      have test := orth _ (diff a (U a y-y))
      rw [inner_sub_left,ContinuousLinearMap.adjoint_inner_left,← inner_sub_right] at test
      exact sub_eq_zero.mp (inner_self_eq_zero.mp test)
    obtain ⟨scalar,hs⟩ := rigid y fixedU
    have yy := orth _ (S.smul_mem scalar sv)
    rw [hs] at yy
    exact inner_self_eq_zero.mp yy
  intro z
  change z ∈ closure (S : Set H)
  rw [← Submodule.topologicalClosure_coe,SetLike.mem_coe,
    ← Submodule.orthogonal_orthogonal_eq_closure,bot,Submodule.bot_orthogonal_eq_top]
  exact Submodule.mem_top

theorem denseReadings (v : I → H) (hd : Dense (Submodule.span ℂ (range v) : Set H)) :
    Dense (monitored univ (fun i x => ‖⟪v i,x⟫_ℂ‖) : Set H) := by
  refine hd.mono (show Submodule.span ℂ (range v) ≤ monitored univ
    (fun i x => ‖⟪v i,x⟫_ℂ‖) from Submodule.span_le.mpr ?_)
  rintro _ ⟨i,rfl⟩ ε he
  exact ⟨{i},ε,he,fun x _ h => h i (Finset.mem_singleton_self _)⟩

#print axioms combine
#print axioms compactTests
#print axioms denseTranslations
#print axioms denseReadings

namespace Actual
variable {g : GaugeGroup} (A : Selection g) (i : A.T.Character)

theorem finiteTranslations {K : Set (A.space i)} (compact : IsCompact K)
    {ε : ℝ} (he : 0 < ε) :
    ∃ s : Finset Spacetime, ∃ η : ℝ, 0 < η ∧ ∀ x : A.space i, ⟪Ω A i,x⟫_ℂ = 0 → ‖x‖ ≤ 1 →
      (∃ u ∈ K, ε ≤ ‖⟪u,x⟫_ℂ‖) → ∃ p ∈ s, η ≤ ‖(A.sectors.phaseTheory i).2.translations.operator p x - x‖ :=
  compactTests _ _ (denseTranslations (A.sectors.phaseTheory i).2.translations.operator
    (Ω A i) (A.sectorAxioms i).w0.uniqueVacuum) compact he

theorem finiteWords {K : Set (A.space i)} (compact : IsCompact K)
    {ε : ℝ} (he : 0 < ε) :
    ∃ s : Finset (List (A.T.labels.carrier × YangMills.TestFunction)), ∃ η : ℝ,
      0 < η ∧ ∀ x : A.space i, ‖x‖ ≤ 1 → (∃ u ∈ K, ε ≤ ‖⟪u,x⟫_ℂ‖) →
      ∃ w ∈ s, η ≤ ‖⟪((A.sectors.phaseTheory i).2.fields.vector w).1,x⟫_ℂ‖ := by
  let v := fun w => ((A.sectors.phaseTheory i).2.fields.vector w).1
  have hd := (A.sectorAxioms i).w1.domain.denseDomain
  rw [(A.sectorAxioms i).w1.domain.cyclicVacuum] at hd
  obtain ⟨s,η,hη,h⟩ := compactTests _ _ (denseReadings v hd) compact he
  exact ⟨s,η,hη,fun x => h x (mem_univ x)⟩

#print axioms finiteTranslations
#print axioms finiteWords

/-- Choose finitely many translations BEFORE selecting a lattice, error,
or transport constant. The same price margin works for every lattice
whose residual is controlled at just those translations, and every
surviving signal seen by the same compact family at precision δ. -/
theorem finiteBound {K : Set (A.space i)} (compact : IsCompact K)
    {δ : ℝ} (hd : 0 < δ) :
    ∃ s : Finset Spacetime, ∃ η : ℝ, 0 < η ∧
    ∀ {L : ℝ}, 0 < L → ∀ {X : Type*} [MetricSpace X]
      (P : Fin 8 → X → X) (x : X) (y : A.space i),
      ⟪Ω A i,y⟫_ℂ = 0 → ‖y‖ ≤ 1 → ∀ e : ℝ, |e| ≤ min δ (η/L)/2 →
      (Real.sqrt (cost P x) + |e| < δ → ∃ u ∈ K, δ ≤ ‖⟪u,y⟫_ℂ‖) →
      (∀ p ∈ s, ‖(A.sectors.phaseTheory i).2.translations.operator p y - y‖ ≤
        L * (Real.sqrt (cost P x) + |e|)) → (min δ (η/L)/2)^2 ≤ cost P x := by
  obtain ⟨s,η,hη,test⟩ := finiteTranslations A i compact hd
  refine ⟨s,η,hη,?_⟩
  intro L hL X _ P x y center bound e he see transport
  have margin : min δ (η/L) ≤ Real.sqrt (cost P x) + |e| := by
    rcases le_or_gt δ (Real.sqrt (cost P x) + |e|) with h | h
    · exact (min_le_left _ _).trans h
    obtain ⟨p,hp,hbig⟩ := test _ center bound (see h)
    exact (min_le_right _ _).trans ((div_le_iff₀ hL).mpr
      (by rw [mul_comm]; exact hbig.trans (transport p hp)))
  have low : min δ (η/L)/2 ≤ Real.sqrt (cost P x) := by linarith only [margin,he]
  exact (pow_le_pow_left₀ (by positivity) low 2).trans_eq (Real.sq_sqrt (nonnegative x))

#print axioms finiteBound

end Actual
end WyattYM.Survivor

