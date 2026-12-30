import YMReferenceExterior
import YMReferenceLink
open MeasureTheory Function Finset YMRotations Metric
open scoped Quaternion
noncomputable section
namespace YMReferenceFace
open YMLiftCost

local instance : MeasurableSpace Q := borel Q
local instance : BorelSpace Q := ⟨rfl⟩
local instance : CompactSpace Q := isCompact_iff_compactSpace.mp (isCompact_sphere _ _)

variable {E : Type} [DecidableEq E]

abbrev Source (E : Type) := (E → Q) × (Fin 4 → Q)

def labels (s : Square E) : Fin 4 → E := ![s.a,s.b,s.c,s.d]

omit [DecidableEq E] in
theorem uniqueLabels (s : Square E) : Injective (labels s) := by
  obtain ⟨ab,ac,ad,bc,bd,cd⟩ := s.diff
  intro i j
  fin_cases i <;> fin_cases j <;>
    simp [labels, ab, ac, ad, bc, bd, cd, Ne.symm ab, Ne.symm ac,
      Ne.symm ad, Ne.symm bc, Ne.symm bd, Ne.symm cd]

theorem fullLabels (s : Square E) : univ.image (labels s) = edges s := by
  ext e
  simp [edges, labels, Fin.exists_fin_succ, eq_comm]

def put (s : Square E) (z : Source E) (j : E) :=
  if j ∈ edges s then z.2 (invFun (labels s) j) else z.1 j

theorem putAt (s : Square E) (z : Source E) (i : Fin 4) :
    put s z (labels s i) = z.2 i := by
  have h : labels s i ∈ edges s := by rw [← fullLabels]; exact mem_image_of_mem _ (mem_univ i)
  rw [put, if_pos h, leftInverse_invFun (uniqueLabels s) i]

theorem putCont (s : Square E) : Continuous (put s) := by
  apply continuous_pi
  intro j
  by_cases h : j ∈ edges s
  · simp only [put, if_pos h]
    exact (continuous_apply _).comp continuous_snd
  simp only [put, if_neg h]
  exact (continuous_apply _).comp continuous_fst

theorem putUpdate (s : Square E) (z : Source E) (i : Fin 4) (u : Q) :
    put s (z.1,update z.2 i u) = update (put s z) (labels s i) u := by
  funext j
  by_cases h : j ∈ edges s
  · rw [← fullLabels] at h
    obtain ⟨k,_,rfl⟩ := mem_image.mp h
    by_cases e : k = i
    · subst k
      simp only [putAt, update_self]
    simp only [putAt, update_of_ne e, update_of_ne ((uniqueLabels s).ne e)]
  have e : j ≠ labels s i := by
    rintro rfl
    exact h (by rw [← fullLabels]; exact mem_image_of_mem _ (mem_univ i))
  rw [update_of_ne e]
  simp [put,h]

variable [Fintype E]
abbrev ref (E : Type) [Fintype E] :=
  (YMHaar.normalized (E → Q)).prod (YMHaar.normalized (Fin 4 → Q))

theorem putHaar (s : Square E) :
    MeasurePreserving (put s) (ref E) (YMHaar.normalized (E → Q)) := by
  have hm : ∀ x y, put s (x*y) = put s x * put s y := by
    intro x y
    funext e
    by_cases h : e ∈ edges s
    · simp only [put, Pi.mul_apply, if_pos h]
      rfl
    · simp only [put, Pi.mul_apply, if_neg h]
      rfl
  let φ : Source E →* (E → Q) := MonoidHom.mk' (put s) hm
  have hs : Surjective φ := by
    intro U
    refine ⟨(U,U ∘ labels s), ?_⟩
    change put s (U,U ∘ labels s) = U
    funext e
    by_cases h : e ∈ edges s
    · rw [← fullLabels] at h
      obtain ⟨k,_,rfl⟩ := mem_image.mp h
      rw [putAt]
      rfl
    simp [put,h]
  exact MonoidHom.measurePreserving (f := φ) (putCont s) hs (by rw [measure_univ, measure_univ])

theorem putLaw (s : Square E) (A f : (E → Q) → ℝ) (ha : Continuous A) (hf : Continuous f) :
    (∫ z, f (put s z) ∂YMMeasure.law (ref E) (fun z => A (put s z))) =
    ∫ U, f U ∂YMMeasure.law (YMHaar.normalized (E → Q)) A := by
  have h (g : (E → Q) → ℝ) (hg : Continuous g) :
      (∫ U, g U ∂YMHaar.normalized (E → Q)) = ∫ z, g (put s z) ∂ref E := by
    have hp := putHaar s
    have hmap := integral_map (μ := ref E) hp.measurable.aemeasurable hg.aestronglyMeasurable
    rw [hp.map_eq] at hmap
    exact hmap
  rw [YMLaw.integral_law _ (fun z => A (put s z)) (ha.comp (putCont s)),
    YMLaw.integral_law _ A ha,
    h (fun U => f U * Real.exp (A U)) (hf.mul ha.rexp), h _ ha.rexp]

variable {P : Type} [Fintype P]
variable (a b c d : P → E) (β : ℝ)

omit [Fintype E] in
theorem pullResidual (s : Square E) (f : (E → Q) → ℝ) (i : Fin 4) (z : Source E) :
    YMReference.faceResidual (fun x => score a b c d β (put s (z.1,x)))
      (fun x => f (put s (z.1,x))) i z.2 = r a b c d β (labels s i) f (put s z) := by
  unfold YMReference.faceResidual r predict
  simp only [putUpdate s z]
  rfl

theorem coordBound (y : Q) : |coord 0 y| ≤ 1 := by
  have h := single_le_sum (f := fun i => (coord i y)^2) (fun _ _ => sq_nonneg _)
    (mem_univ (0 : Fin 4))
  rw [YMRotations.unit] at h
  exact abs_le_of_sq_le_sq (by rw [one_pow]; exact h) (by norm_num)

#print axioms uniqueLabels
#print axioms fullLabels
#print axioms putAt
#print axioms putCont
#print axioms putUpdate
#print axioms putHaar
#print axioms putLaw
#print axioms pullResidual
#print axioms coordBound
end YMReferenceFace
