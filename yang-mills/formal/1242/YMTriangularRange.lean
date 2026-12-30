import YMReferenceLink
import YMReferenceWilson

open MeasureTheory Function Finset YMRotations Metric YMLiftCost
open scoped Quaternion
noncomputable section
namespace YMTriangularRange

/-- A positive, possibly volume-dependent seed can be amplified to the
target floor by taking one small step from any near minimizer. -/
theorem improve {X : Type*} (V D R : X → ℝ) (M g : ℝ) (hg : 0 < g)
    (hd : ∀ x, 0 ≤ D x)
    (seed : ∃ b > 0, ∀ x, b * V x ≤ D x)
    (trial : ∀ (x : X) (t : ℝ), ∃ y,
      V x - 2*t*D x ≤ V y ∧ D y ≤ D x - (2*t-M*t^2)*R x)
    (coer : ∀ x, g * D x ≤ R x) (x : X) : g * V x ≤ D x := by
  by_contra! bad
  have hv : 0 < V x := pos_of_mul_pos_right (lt_of_le_of_lt (hd x) bad) hg.le
  let S := {c : ℝ | ∀ y, c * V y ≤ D y}
  obtain ⟨b,hb,hbS⟩ := seed
  have hn : S.Nonempty := ⟨b,hbS⟩
  have hbnd : ∀ c ∈ S, c ≤ D x / V x := fun c h => (le_div_iff₀ hv).mpr (h x)
  have hu : BddAbove S := ⟨D x / V x, fun c h => hbnd c h⟩
  have closed : IsClosed S := by
    have eq : S = ⋂ y, {c : ℝ | c * V y ≤ D y} := by
      ext c
      simp [S]
    rw [eq]
    exact isClosed_iInter fun _ => isClosed_le (continuous_id.mul continuous_const) continuous_const
  let c := sSup S
  have hc : ∀ y, c * V y ≤ D y := closed.csSup_mem hn hu
  have cp : 0 < c := lt_of_lt_of_le hb (le_csSup hu hbS)
  have cg : c < g := lt_of_le_of_lt (csSup_le hn hbnd) ((div_lt_iff₀ hv).mpr bad)
  obtain ⟨t,ht,htm⟩ := exists_pos_mul_lt (sub_pos.mpr cg) (M*g)
  have ht' : 0 ≤ 2*t-M*t^2 := by
    apply nonneg_of_mul_nonneg_right _ hg
    linarith only [mul_lt_mul_of_pos_right htm ht, mul_pos cp ht, mul_pos hg ht]
  have gain : c + t*(g-c)*c ∈ S := by
    intro z
    obtain ⟨y,hv',hd'⟩ := trial z t
    have e := le_trans (mul_le_mul_of_nonneg_left hv' cp.le) (le_trans (hc y) hd')
    have a := mul_le_mul_of_nonneg_left (coer z) ht'
    have r := mul_le_mul_of_nonneg_right htm.le (mul_nonneg ht.le (hd z))
    have d := mul_le_mul_of_nonneg_left (hc z) (mul_nonneg ht.le (sub_nonneg.mpr cg.le))
    linarith only [e,a,r,d]
  exact (not_lt_of_ge (le_csSup hu gain)) (lt_add_of_pos_right _ (mul_pos
    (mul_pos ht (sub_pos.mpr cg)) cp))

local instance : MeasurableSpace Q := borel Q
local instance : BorelSpace Q := ⟨rfl⟩
local instance : CompactSpace Q := isCompact_iff_compactSpace.mp (isCompact_sphere _ _)
variable {E P : Type} [DecidableEq E] [Fintype P] [Fintype E]
variable (a b c d : P → E) (β : ℝ)

def L (f : (E → Q) → ℝ) (U : E → Q) := ∑ j, r a b c d β j f U

theorem contL (f : (E → Q) → ℝ) (hf : Continuous f) : Continuous (L a b c d β f) :=
  continuous_finsetSum _ fun j _ => hf.sub (predict_cont a b c d β j f hf)

theorem least (j : E) (f p : (E → Q) → ℝ) (hf : Continuous f) (hp : Continuous p)
    (skip : ∀ U v, p (update U j v) = p U) :
    energy a b c d β j f ≤ ∫ U, (f U - p U)^2 ∂μ a b c d β := by
  let q := fun U => -p U
  have h := energyBlind a b c d β j f q hf hp.neg (fun U v => by simp only [q, skip])
  rw [← h]
  change energy _ _ _ _ _ _ _ ≤ ∫ U, (f U - p U)^2 ∂μ a b c d β
  simp_rw [sub_eq_add_neg]
  exact energyUpper a b c d β j (f+q) (hf.add hp.neg)

theorem moment (f : (E → Q) → ℝ) (hf : Continuous f) :
    (∫ U, L a b c d β f U ∂μ a b c d β) = 0 ∧
    (∫ U, f U * L a b c d β f U ∂μ a b c d β) = ∑ j, energy a b c d β j f := by
  let ν := μ a b c d β
  letI : IsProbabilityMeasure ν :=
    YMMeasure.wilsonProbability a b c d _ (continuous_coord 0) β
  have hr (j) : Continuous (r a b c d β j f) := hf.sub (predict_cont _ _ _ _ _ j f hf)
  unfold L
  simp_rw [Finset.mul_sum]
  rw [integral_finsetSum _ (fun j _ => YMReference.ic ν (hr j)),
    integral_finsetSum _ (f := fun j U => f U * r a b c d β j f U)
      (fun j _ => YMReference.ic ν (hf.mul (hr j)))]
  constructor
  · apply sum_eq_zero
    intro j _
    simpa only [one_mul] using linkOrth a b c d β j f (fun _ => 1) hf continuous_const
      (fun _ _ => rfl)
  · apply sum_congr rfl
    intro j _
    let p := predict a b c d β j f
    let R := r a b c d β j f
    have hp : Continuous p := predict_cont _ _ _ _ _ _ _ hf
    have he : (fun U => f U * R U) = fun U => p U * R U + R U ^ 2 := by
      funext U
      unfold R r p
      ring
    rw [he]
    erw [integral_add (YMReference.ic ν (hp.mul (hr j))) (YMReference.ic ν ((hr j).pow 2)),
      linkOrth a b c d β j f p hf hp (predict_blind _ _ _ _ _ _ _), zero_add]
    rfl

#print axioms improve
#print axioms contL
#print axioms least
#print axioms moment

theorem trialV (f : (E → Q) → ℝ) (hf : Continuous f) (t : ℝ) :
    YMTensor.variance (μ a b c d β) f - 2*t * ∑ j, energy a b c d β j f ≤
    YMTensor.variance (μ a b c d β) (fun U => f U - t * L a b c d β f U) := by
  let ν := μ a b c d β
  letI : IsProbabilityMeasure ν :=
    YMMeasure.wilsonProbability a b c d _ (continuous_coord 0) β
  let R := L a b c d β f
  have hc := contL a b c d β f hf
  obtain ⟨h₁,h₂⟩ := moment a b c d β f hf
  have hm : (∫ U, f U - t * R U ∂ν) = ∫ U, f U ∂ν := by
    rw [integral_sub (YMReference.ic ν hf) ((YMReference.ic ν hc).const_mul _),
      integral_const_mul, h₁, mul_zero, sub_zero]
  have he : (∫ U, f U ^ 2 - (2*t)*(f U * R U) ∂ν) ≤ ∫ U, (f U - t * R U)^2 ∂ν := by
    refine integral_mono ((YMReference.ic ν (hf.pow 2)).sub
      ((YMReference.ic ν (hf.mul hc)).const_mul (2*t)))
      (YMReference.ic ν ((hf.sub (continuous_const.mul hc)).pow 2)) ?_
    intro U
    change f U^2 - 2*t*(f U * R U) ≤ (f U - t*R U)^2
    linarith [sq_nonneg (t * R U)]
  erw [integral_sub (YMReference.ic ν (hf.pow 2))
      ((YMReference.ic ν (hf.mul hc)).const_mul (2*t)), integral_const_mul, h₂] at he
  unfold YMTensor.variance
  rw [hm]
  rw [sub_right_comm]
  exact sub_le_sub he le_rfl

theorem trialD (f : (E → Q) → ℝ) (hf : Continuous f) (t : ℝ) :
    (∑ j, energy a b c d β j (fun U => f U - t * L a b c d β f U)) ≤
    (∑ j, energy a b c d β j f) - (2*t-(Fintype.card E:ℝ)*t^2) *
      (∫ U, (L a b c d β f U)^2 ∂μ a b c d β) := by
  let ν := μ a b c d β
  letI : IsProbabilityMeasure ν :=
    YMMeasure.wilsonProbability a b c d _ (continuous_coord 0) β
  let R := L a b c d β f
  let p := fun i => predict a b c d β i f
  let y := fun U => f U - t * R U
  let k := 2*t-(Fintype.card E:ℝ)*t^2
  have hc := contL a b c d β f hf
  have hy : Continuous y := hf.sub (continuous_const.mul hc)
  have hp (j) : Continuous (p j) := predict_cont _ _ _ _ _ _ _ hf
  have hi (j) : Integrable (fun U => r a b c d β j f U ^ 2) ν :=
    YMReference.ic ν ((hf.sub (hp j)).pow 2)
  have eq (U) : (∑ j, (y U - p j U)^2) =
      (∑ j, r a b c d β j f U ^ 2) - k * (R U)^2 := by
    have e (j) : (y U - p j U)^2 = r a b c d β j f U ^ 2 -
        2*t*R U*r a b c d β j f U + (t*R U)^2 := by
      unfold y p r
      ring
    simp_rw [e]
    rw [Finset.sum_add_distrib, Finset.sum_sub_distrib, ← Finset.mul_sum, Finset.sum_const,
      Finset.card_univ, nsmul_eq_mul]
    change _ - 2*t*R U*R U + _ = _
    unfold k
    ring
  calc
    _ ≤ ∑ j, ∫ U, (y U - p j U)^2 ∂ν := by
      exact sum_le_sum fun j _ => least a b c d β j y (p j) hy (hp j)
        (predict_blind a b c d β j f)
    _ = ∫ U, ∑ j, (y U - p j U)^2 ∂ν := by
      rw [integral_finsetSum _ (f := fun j U => (y U - p j U)^2)
        (fun j _ => YMReference.ic ν ((hy.sub (hp j)).pow 2))]
    _ = _ := by
      simp_rw [eq]
      erw [integral_sub (integrable_finsetSum _ (fun i _ => hi i))
        ((YMReference.ic ν (hc.pow 2)).const_mul k),
        integral_const_mul, integral_finsetSum _ (fun j _ => hi j)]
      rfl

#print axioms trialV
#print axioms trialD

theorem seedRef (f : (E → Q) → ℝ) (hf : Continuous f) :
    YMTensor.variance (YMHaar.normalized (E → Q)) f ≤
      ∫ U, ∑ j, (r a b c d β j f U)^2 ∂YMHaar.normalized (E → Q) := by
  let n := Fintype.card E
  let e : Fin n ≃ E := (Fintype.equivFin E).symm
  let φ : (Fin n → Q) →* (E → Q) := MonoidHom.mk' (fun X j => X (e.symm j)) (by
    intro X Y; rfl)
  have hs : Surjective φ := fun U => ⟨fun i => U (e i), funext fun j => by
    change U (e (e.symm j)) = U j
    rw [e.apply_symm_apply]⟩
  have hc : Continuous φ := continuous_pi fun j => continuous_apply (e.symm j)
  have hp : MeasurePreserving φ (YMHaar.normalized (Fin n → Q)) (YMHaar.normalized (E → Q)) :=
    MonoidHom.measurePreserving (f := φ) hc hs (by rw [measure_univ, measure_univ])
  have integral (F : (E → Q) → ℝ) (hF : Continuous F) :
      (∫ U, F U ∂YMHaar.normalized (E → Q)) =
      ∫ X, F (φ X) ∂YMHaar.normalized (Fin n → Q) := by
    have he := integral_map (μ := YMHaar.normalized (Fin n → Q)) hp.measurable.aemeasurable hF.aestronglyMeasurable
    rw [hp.map_eq] at he
    exact he
  let W := fun (i : Fin n) (X : Fin n → Q) => predict a b c d β (e i) f (φ X)
  have cw (i) : Continuous (W i) := (predict_cont _ _ _ _ _ _ _ hf).comp hc
  have sk (i) (X : Fin n → Q) (v : Q) : W i (update X i v) = W i X := by
    have he : φ (update X i v) = update (φ X) (e i) v := by
      funext j
      obtain ⟨k,rfl⟩ := e.surjective j
      change update X i v (e.symm (e k)) = _
      rw [e.symm_apply_apply]
      by_cases h : k = i
      · subst k; simp
      · rw [update_of_ne h, update_of_ne (e.injective.ne h)]
        change X k = X (e.symm (e k))
        rw [e.symm_apply_apply]
    unfold W
    rw [he, predict_blind]
  have h := YMReference.predict n (fun _ => YMHaar.normalized Q)
    (fun X => f (φ X)) (hf.comp hc) W cw sk
  rw [YMReference.haarPi] at h
  have hR : Continuous (fun U => ∑ j, (r a b c d β j f U)^2) :=
    continuous_finsetSum _ fun j _ => (hf.sub (predict_cont _ _ _ _ _ _ _ hf)).pow 2
  unfold YMTensor.variance
  rw [integral (fun U => f U ^ 2) (hf.pow 2), integral f hf, integral _ hR]
  refine le_trans h (le_of_eq ?_)
  apply integral_congr_ae
  filter_upwards with X
  exact e.sum_comp (fun i => (r a b c d β i f (φ X))^2)

#print axioms seedRef

theorem crude :
    ∃ u > 0, ∀ f : (E → Q) → ℝ, Continuous f →
    u * YMTensor.variance (μ a b c d β) f ≤ ∑ j, energy a b c d β j f := by
  have hS := score_cont a b c d β
  obtain ⟨B,hB⟩ := isCompact_univ.exists_bound_of_continuousOn hS.continuousOn
  refine ⟨Real.exp (-2*B), Real.exp_pos _, ?_⟩
  intro f hf
  let ρ := YMHaar.normalized (E → Q)
  let ν := μ a b c d β
  letI : IsProbabilityMeasure ν :=
    YMMeasure.wilsonProbability a b c d _ (continuous_coord 0) β
  let F := YMCov.center ρ f
  let D := fun U => ∑ j, r a b c d β j f U ^ 2
  have cf : Continuous F := hf.sub continuous_const
  have cr (j) : Continuous (r a b c d β j f) := hf.sub (predict_cont _ _ _ _ _ _ _ hf)
  have cd : Continuous D := continuous_finsetSum _ fun j _ => (cr j).pow 2
  have ref : (∫ U, F U ^ 2 ∂ρ) ≤ ∫ U, D U ∂ρ := by
    rw [YMTensor.centered ρ f hf]
    exact seedRef a b c d β f hf
  have ht := YMTiltGap.compare ρ _ hS B (fun U => hB U (Set.mem_univ U))
    (fun U => F U ^ 2) D (cf.pow 2) cd (fun _ => sq_nonneg _)
    (fun _ => sum_nonneg fun _ _ => sq_nonneg _) ref
  have he : (∫ U, D U ∂ν) = ∑ j, energy a b c d β j f :=
    integral_finsetSum _ (f := fun j U => r a b c d β j f U ^ 2)
      (fun j _ => YMReference.ic ν ((cr j).pow 2))
  rw [← he]
  exact le_trans (mul_le_mul_of_nonneg_left (YMReference.constFit ν f hf
    (∫ U, f U ∂ρ)) (Real.exp_pos _).le) ht

/-- Any estimate for the ratio of squared generator to energy, on all continuous
observables, gives the Poincaré inequality at the very same constant. -/
theorem poincare {g : ℝ} (hg : 0 < g)
    (coer : ∀ f : (E → Q) → ℝ, Continuous f →
      g * (∑ j, energy a b c d β j f) ≤
        ∫ U, (∑ j, r a b c d β j f U)^2 ∂μ a b c d β)
    (f : (E → Q) → ℝ) (hf : Continuous f) :
    g * YMTensor.variance (μ a b c d β) f ≤ ∑ j, energy a b c d β j f := by
  let X := {u : (E → Q) → ℝ // Continuous u}
  let V := fun x : X => YMTensor.variance (μ a b c d β) x.val
  let D := fun x : X => ∑ j, energy a b c d β j x.val
  let R := fun x : X => ∫ U, (L a b c d β x.val U)^2 ∂μ a b c d β
  refine improve V D R (Fintype.card E) g hg ?_ ?_ ?_ (fun x => coer _ x.property) ⟨f,hf⟩
  · exact fun x => sum_nonneg fun _ _ => integral_nonneg fun _ => sq_nonneg _
  · obtain ⟨u,hu,he⟩ := crude a b c d β
    exact ⟨u,hu,fun x => he x.val x.property⟩
  · intro x t
    refine ⟨⟨fun U => x.val U - t * L a b c d β x.val U, x.property.sub
      (continuous_const.mul (contL _ _ _ _ _ _ x.property))⟩, ?_, ?_⟩
    · exact trialV a b c d β x.val x.property t
    · exact trialD a b c d β x.val x.property t

#print axioms crude
#print axioms poincare
end YMTriangularRange
