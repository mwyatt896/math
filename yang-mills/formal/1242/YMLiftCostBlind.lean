import YMLiftCost18
open YMWitness18 YMRotations Function MeasureTheory YMFlip
open scoped Quaternion
noncomputable section
namespace YMLiftCost
set_option maxHeartbeats 1500000
set_option maxRecDepth 8000
local instance : MeasurableSpace Q := borel Q
local instance : BorelSpace Q := ⟨rfl⟩
local instance : CompactSpace Q := isCompact_iff_compactSpace.mp (isCompact_sphere _ _)

variable {L P : Type} [DecidableEq L] [Fintype L] [Fintype P]
variable (A B C D : P → L) (β : ℝ)

/-- The closure probes vanish simultaneously on any function of the central star.
No continuity or size bound is required for this cancellation. -/
theorem invisible (e : E ↪ L) (f : (L → Q) → ℝ)
    (h : ∀ j : J, ∀ U v, f (update U (e (κ j)) v) = f U) (i : I) :
    coeffSq A B C D β (embedded e i) f = 0 := by
  have ex : ∃ j : J, 0 < weight i j := by
    by_contra! he
    have hn := Finset.sum_nonpos (s := Finset.univ) (fun j _ => he j)
    linarith [row i]
  obtain ⟨j,hj⟩ := ex
  rw [coeffSq,orthogonal A B C D β _ _ (edgeMap e i (κ j) (edgeJ i j hj)) f (h j)]
  simp

theorem energy_of_change (f : (L → Q) → ℝ) (hf : Continuous f)
    (j : L) (V : L → Q) (u : Q) (h : f (update V j u) ≠ f V) :
    0 < energy A B C D β j f := by
  have hex : ∃ U, r A B C D β j f U ≠ 0 := by
    by_contra! hh
    have hv := hh V
    have hu := hh (update V j u)
    rw [r, predict_blind] at hu
    rw [r] at hv
    exact h ((sub_eq_zero.mp hu).trans (sub_eq_zero.mp hv).symm)
  obtain ⟨U,hu⟩ := hex
  change 0 < ∫ X, r A B C D β j f X ^ 2
    ∂YMMeasure.law (YMHaar.normalized (L → Q)) (score A B C D β)
  have hs := score_cont A B C D β
  rw [YMLaw.integral_law _ _ hs]
  apply div_pos _ (YMWeight.partition_pos _ _ hs)
  have hr : Continuous (r A B C D β j f) := hf.sub (predict_cont A B C D β j f hf)
  exact ((hr.pow 2).mul hs.rexp).integral_pos_of_hasCompactSupport_nonneg_nonzero
    (HasCompactSupport.of_compactSpace _)
    (fun X => mul_nonneg (sq_nonneg _) (Real.exp_pos _).le)
    (x := U) (mul_ne_zero (pow_ne_zero _ hu) (Real.exp_ne_zero _))

/-- A particular central loop in the (0,1) plane. -/
def ca : E := ⟨central, Finset.mem_insert_self _ _⟩
def cb : E := ι ⟨((1,0,0,0),1), List.mem_toFinset.mpr (by decide +kernel)⟩
def cc : E := ι ⟨((0,1,0,0),0), List.mem_toFinset.mpr (by decide +kernel)⟩
def cd : E := ι ⟨((0,0,0,0),1), List.mem_toFinset.mpr (by decide +kernel)⟩
def centralRead (e : E ↪ L) (U : L → Q) :=
  YMProbeGauge.probe (e ca) (e cb) (e cc) (e cd) U

theorem centralFace :
    YMGauge.Face (fun x : E => src x.val) (fun x : E => dst x.val) ca cb cc cd :=
  ⟨rfl,rfl,rfl,rfl⟩

theorem centralGauge (g : Site → Q) (U : E → Q) :
    centralRead (Function.Embedding.refl E)
      (YMGauge.gauge (fun x : E => src x.val) (fun x : E => dst x.val) g U) =
      centralRead (Function.Embedding.refl E) U :=
  YMProbeGauge.closed centralFace g U

theorem centralBlind (e : E ↪ L) :
    (∀ i : I, coeffSq A B C D β (embedded e i) (centralRead e) = 0) ∧
    0 < energy A B C D β (e ca) (centralRead e) := by
  constructor
  · apply invisible
    intro j U v
    have ha : e ca ≠ e (κ j) := fun h =>
      (outsideStar (List.mem_toFinset.mp j.property)).1
        (congrArg (fun x : E => x.val) (e.injective h).symm)
    have hx (i : I) : e (ι i) ≠ e (κ j) := fun h => disjoint i j (e.injective h)
    simp only [centralRead,YMProbeGauge.probe,cb,cc,cd,
      update_of_ne ha, update_of_ne (hx _)]
  · apply energy_of_change A B C D β (centralRead e)
      ((continuous_coord 0).comp (YMAction.continuous_plaquette (e ca) (e cb) (e cc) (e cd)))
      (e ca) 1 z
    have hx (i : I) : e (ι i) ≠ e ca := fun h =>
      YMFlip.geometry.2.2.2
        ((show i.val = central from congrArg (fun x : E => x.val) (e.injective h)) ▸
          List.mem_toFinset.mp i.property)
    simp only [centralRead,YMProbeGauge.probe,cb,cc,cd,update_self,
      update_of_ne (hx _), Pi.one_apply, inv_one, mul_one]
    change (-1 : ℍ).re ≠ (1 : ℍ).re
    simp; norm_num

#print axioms invisible
#print axioms energy_of_change
#print axioms centralFace
#print axioms centralGauge
#print axioms centralBlind
end YMLiftCost
