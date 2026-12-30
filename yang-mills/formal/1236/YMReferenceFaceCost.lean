import YMReferenceFace
open MeasureTheory Function Finset YMRotations Metric
open scoped Quaternion
noncomputable section
namespace YMReferenceFace
open YMLiftCost

local instance : MeasurableSpace Q := borel Q
local instance : BorelSpace Q := ⟨rfl⟩
local instance : CompactSpace Q := isCompact_iff_compactSpace.mp (isCompact_sphere _ _)

variable {E P : Type} [DecidableEq E] [Fintype P]
variable (a b c d : P → E) (β : ℝ)

omit [Fintype P] in
theorem oneIndex (s : Square E) (q : P)
    (single : (edges s ∩ YMColumn.faces a b c d q).card ≤ 1) :
    ∃ i : Fin 4, ∀ y (x z : Fin 4 → Q), x i = z i →
      YMProbeGauge.probe (a q) (b q) (c q) (d q) (put s (y,x)) =
      YMProbeGauge.probe (a q) (b q) (c q) (d q) (put s (y,z)) := by
  let F := edges s ∩ YMColumn.faces a b c d q
  have hi : ∃ i : Fin 4, ∀ j ∈ F, j = labels s i := by
    by_cases h : F.Nonempty
    · obtain ⟨j,hj⟩ := h
      have hj' := (mem_inter.mp hj).1
      rw [← fullLabels] at hj'
      obtain ⟨i,_,rfl⟩ := mem_image.mp hj'
      exact ⟨i,fun j h => card_le_one.mp single _ h _ hj⟩
    exact ⟨0,fun j hj => (h ⟨j,hj⟩).elim⟩
  obtain ⟨i,hi⟩ := hi
  refine ⟨i,fun y x z eq => ?_⟩
  have h (j) (hj : j ∈ YMColumn.faces a b c d q) :
      put s (y,x) j = put s (y,z) j := by
    by_cases hm : j ∈ edges s
    · rw [hi j (mem_inter.mpr ⟨hm,hj⟩), putAt, putAt]
      exact eq
    simp [put,hm]
  unfold YMProbeGauge.probe
  rw [h (a q) (by simp [YMColumn.faces]),h (b q) (by simp [YMColumn.faces]),
    h (c q) (by simp [YMColumn.faces]),h (d q) (by simp [YMColumn.faces])]

theorem splitScore (p : P) (s : Square E)
    (ha : s.a = a p) (hb : s.b = b p) (hc : s.c = c p) (hd : s.d = d p)
    (single : ∀ q, q ≠ p → (YMColumn.faces a b c d p ∩ YMColumn.faces a b c d q).card ≤ 1) :
    ∃ (T : P → Source E → ℝ) (k : P → Fin 4),
      (∀ q, Continuous (T q)) ∧
      (∀ q y x z, x (k q) = z (k q) → T q (y,x) = T q (y,z)) ∧
      (fun z : Source E => YMReference.faceS (coord 0) β z.2 + ∑ q, T q z) =
        fun z => score a b c d β (put s z) := by
  classical
  let V := fun (q : P) z => β * YMProbeGauge.probe (a q) (b q) (c q) (d q) (put s z)
  let T := fun q z => if q = p then 0 else V q z
  have eqF : edges s = YMColumn.faces a b c d p := by simp only [edges,YMColumn.faces,ha,hb,hc,hd]
  have hk : ∀ q, ∃ i : Fin 4, ∀ y (x z : Fin 4 → Q), x i = z i → T q (y,x) = T q (y,z) := by
    intro q
    by_cases h : q = p
    · exact ⟨0,fun _ _ _ _ => by simp [T,h]⟩
    obtain ⟨i,hi⟩ := oneIndex a b c d s q (by rw [eqF]; exact single q h)
    exact ⟨i,fun y x z hx => by simp only [T,if_neg h,V,hi y x z hx]⟩
  choose k hk using hk
  refine ⟨T,k,?_,hk,?_⟩
  · intro q
    by_cases h : q = p
    · simp only [T,if_pos h]
      exact continuous_const
    simp only [T,if_neg h]
    exact continuous_const.mul (((continuous_coord 0).comp
      (YMAction.continuous_plaquette (a q) (b q) (c q) (d q))).comp (putCont s))
  funext z
  have hp : V p z = YMReference.faceS (coord 0) β z.2 := by
    unfold V YMReference.faceS YMProbeGauge.probe
    rw [← ha, ← hb, ← hc, ← hd, show s.a = labels s 0 from rfl,
        show s.b = labels s 1 from rfl, show s.c = labels s 2 from rfl,
        show s.d = labels s 3 from rfl, putAt, putAt, putAt, putAt]
  unfold score
  rw [mul_sum]
  change _ = ∑ q, V q z
  rw [← add_sum_erase univ (fun q => V q z) (mem_univ p),
      ← add_sum_erase univ (fun q => T q z) (mem_univ p), hp,
      show T p z = 0 from if_pos rfl, zero_add]
  exact congrArg (_ + ·) (sum_congr rfl fun q h => if_neg (mem_erase.mp h).1)

variable [Fintype E]

theorem onCopies (p : P) (s : Square E)
    (ha : s.a = a p) (hb : s.b = b p) (hc : s.c = c p) (hd : s.d = d p)
    (single : ∀ q, q ≠ p → (YMColumn.faces a b c d p ∩ YMColumn.faces a b c d q).card ≤ 1)
    (f : (E → Q) → ℝ) (hf : Continuous f) :
    let ν := YMMeasure.law (ref E) (fun z => score a b c d β (put s z))
    Real.exp (-2*|β|) * (∫ z, ∑ i, (r a b c d β (labels s i) f (put s z))^2 ∂ν) ≤
      ∫ z, (∑ i, r a b c d β (labels s i) f (put s z))^2 ∂ν := by
  obtain ⟨T,k,hT,hk,e⟩ := splitScore a b c d β p s ha hb hc hd single
  have h := YMReference.integrated (YMHaar.normalized (E → Q)) (coord 0)
    (continuous_coord 0) coordBound β T hT k hk (fun z => f (put s z)) (hf.comp (putCont s))
  dsimp only at h
  rw [e] at h
  have e' (y : E → Q) : (fun x => YMReference.faceS (coord 0) β x + ∑ q, T q (y,x)) =
      fun x => score a b c d β (put s (y,x)) := funext fun x => congrFun e (y,x)
  simp only [e', pullResidual] at h
  exact h

/-- Integrated comparison for one face of the actual finite Wilson system. -/
theorem faceCost (p : P)
    (distinct : a p ≠ b p ∧ a p ≠ c p ∧ a p ≠ d p ∧ b p ≠ c p ∧ b p ≠ d p ∧ c p ≠ d p)
    (single : ∀ q, q ≠ p → (YMColumn.faces a b c d p ∩ YMColumn.faces a b c d q).card ≤ 1)
    (f : (E → Q) → ℝ) (hf : Continuous f) :
    Real.exp (-2*|β|) * (∑ i ∈ YMColumn.faces a b c d p, energy a b c d β i f) ≤
      ∫ U, (∑ i ∈ YMColumn.faces a b c d p, r a b c d β i f U)^2 ∂μ a b c d β := by
  let s : Square E := ⟨a p,b p,c p,d p,distinct⟩
  have h := onCopies a b c d β p s rfl rfl rfl rfl single f hf
  dsimp only at h
  let t := fun i => r a b c d β (labels s i) f
  have ct (i) : Continuous (t i) := hf.sub (predict_cont a b c d β _ _ hf)
  have hS := score_cont a b c d β
  rw [putLaw s _ (fun U => ∑ i, (t i U)^2) hS (continuous_finsetSum _ fun i _ => (ct i).pow 2),
    putLaw s _ (fun U => (∑ i, t i U)^2) hS ((continuous_finsetSum _ fun i _ => ct i).pow 2)] at h
  let ν := μ a b c d β
  letI : IsProbabilityMeasure ν :=
    YMMeasure.wilsonProbability a b c d _ (continuous_coord 0) β
  have e : YMColumn.faces a b c d p = univ.image (labels s) := (fullLabels s).symm
  rw [e, sum_image (uniqueLabels s).injOn]
  simp_rw [sum_image (uniqueLabels s).injOn]
  erw [integral_finsetSum univ (f := fun i U => (t i U)^2)
    (fun i _ => YMReference.ic ν ((ct i).pow 2))] at h
  exact h

#print axioms oneIndex
#print axioms splitScore
#print axioms onCopies
#print axioms faceCost
end YMReferenceFace
