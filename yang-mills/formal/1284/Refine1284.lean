import Land1272
set_option autoImplicit false
noncomputable section
open YangMills MeasureTheory Filter Topology WyattYM.Scale WyattColor.Erasure
open scoped RealInnerProductSpace
namespace WyattYM.Selection
variable {g : GaugeGroup} (A : Selection g) (N j : ℕ)
variable {D E : A.Links1262 N j} (cs : List Color) {y : Field A N j}

theorem trialIncl1284 (inc : D ⊆ E) :
    A.trial1272 N j D ≤ A.trial1272 N j E := by
  intro u hu
  exact mem_lpMeas_iff_aestronglyMeasurable.mpr
    (AEStronglyMeasurable.mono (includeRecord inc) (mem_lpMeas_iff_aestronglyMeasurable.mp hu))

theorem bestIncl1284 (inc : D ⊆ E) (vis : A.visible1262 N j y) :
    sSup (A.attainable1272 N j D cs y) ≤ sSup (A.attainable1272 N j E cs y) := by
  have bd : BddAbove (A.attainable1272 N j E cs y) := by
    refine ⟨‖y‖^2, ?_⟩
    rintro _ ⟨u,_,rfl⟩
    exact (A.creditIdentity N j u y vis cs).le.trans (sub_le_self _ (sq_nonneg _))
  refine csSup_le ⟨_,0,(A.trial1272 N j D).zero_mem,rfl⟩ ?_
  rintro _ ⟨u,hu,rfl⟩
  exact le_csSup bd ⟨u, A.trialIncl1284 N j inc hu, rfl⟩

theorem repairSplit1284 (inc : D ⊆ E) (q y : Field A N j) :
    let d := A.repair1262 N j D cs q y
    let e := A.repair1262 N j E cs q y
    ‖e‖^2 = ‖d‖^2 + ‖e-d‖^2 := by
  let r := A.sweep1262 N j (y - A.sweep1262 N j q cs) cs.reverse
  have hd : A.predict1262 N j D r ∈ A.trial1272 N j D :=
    (condExpL2 ℝ ℝ (ambient (g:=g) D) r).property
  have eq := A.predictionPairing N j E r _ (mem_lpMeas_iff_aestronglyMeasurable.mp
    (A.trialIncl1284 N j inc hd))
  rw [A.predictionOverlap,real_inner_comm] at eq
  change ‖A.predict1262 N j E r‖^2 = ‖A.predict1262 N j D r‖^2 +
    ‖A.predict1262 N j E r - A.predict1262 N j D r‖^2
  rw [norm_sub_sq_real]
  linarith only [eq]

def adaptive1284 (ds : ℕ → A.Links1262 N j) (y x : Field A N j) : ℕ → Field A N j
| 0 => x
| n+1 =>
    let q := adaptive1284 ds y x n
    q + A.repair1262 N j (ds (n+1)) cs q y

variable {ds : ℕ → A.Links1262 N j} {x : Field A N j}

theorem admissible1284 (inc : Monotone ds) (hx : x ∈ A.trial1272 N j (ds 0))
    (y : Field A N j) (n : ℕ) :
    A.adaptive1284 N j cs ds y x n ∈ A.trial1272 N j (ds n) := by
  induction n with
  | zero => exact hx
  | succ n ih =>
    rw [adaptive1284]
    exact (A.trial1272 N j (ds (n+1))).add_mem
      (A.trialIncl1284 N j (inc (Nat.le_succ n)) ih)
      (condExpL2 ℝ ℝ (ambient (g:=g) (ds (n+1)))
        (A.sweep1262 N j (y - A.sweep1262 N j (A.adaptive1284 N j cs ds y x n) cs)
        cs.reverse)).property

#print axioms trialIncl1284
#print axioms bestIncl1284
#print axioms repairSplit1284
#print axioms admissible1284

theorem witness1284 {u : Field A N j} (hu : u ∈ A.trial1272 N j E)
    (q : Field A N j) (vis : A.visible1262 N j y) :
    2 * ⟪A.sweep1262 N j u cs,y - A.sweep1262 N j q cs⟫ - ‖u‖^2 ≤
    ‖A.repair1262 N j E cs q y‖^2 := by
  rw [inner_sub_right,A.keeps1262 N j u y vis,← A.trialPair N j hu vis q]
  have h := sq_nonneg ‖u - A.repair1262 N j E cs q y‖
  rw [norm_sub_sq_real] at h
  linarith only [h]

theorem adaptiveCost1284 (ds : ℕ → A.Links1262 N j) (x : Field A N j)
    (vis : A.visible1262 N j y) (n : ℕ) :
    A.credit1262 N j x y cs +
      ∑ i ∈ Finset.range n, ‖A.repair1262 N j (ds (i+1)) cs
        (A.adaptive1284 N j cs ds y x i) y‖^2 ≤
      A.credit1262 N j (A.adaptive1284 N j cs ds y x n) y cs := by
  induction n with
  | zero => simp [adaptive1284]
  | succ n ih =>
    rw [Finset.sum_range_succ,← add_assoc,adaptive1284]
    exact (add_le_add ih (le_refl _)).trans
      (A.monotoneRepair N j (ds (n+1)) cs (A.adaptive1284 N j cs ds y x n) y vis)

theorem adaptiveRate1284 (ds : ℕ → A.Links1262 N j) (x : Field A N j)
    (vis : A.visible1262 N j y) {ρ b : ℝ} (hp : 0 ≤ ρ)
    (capture : ∀ i : ℕ, let q := A.adaptive1284 N j cs ds y x i
      ∃ u ∈ A.trial1272 N j (ds (i+1)),
       (1-ρ)*(b-A.credit1262 N j q y cs) ≤
         2 * ⟪A.sweep1262 N j u cs,y - A.sweep1262 N j q cs⟫ - ‖u‖^2)
    (n : ℕ) :
    b - A.credit1262 N j (A.adaptive1284 N j cs ds y x n) y cs ≤
      ρ^n * (b-A.credit1262 N j x y cs) := by
  induction n with
  | zero => simp [adaptive1284]
  | succ n ih =>
    obtain ⟨u,hu,w⟩ := capture n
    have hw := w.trans (A.witness1284 N j cs hu (A.adaptive1284 N j cs ds y x n) vis)
    have step := A.monotoneRepair N j (ds (n+1)) cs (A.adaptive1284 N j cs ds y x n) y vis
    dsimp only at hw step
    rw [adaptive1284,pow_succ',mul_assoc]
    apply le_trans _ (mul_le_mul_of_nonneg_left ih hp)
    linarith only [hw,step]

#print axioms witness1284
#print axioms adaptiveCost1284
#print axioms adaptiveRate1284
theorem pool1284 {ι : Type} (I : Finset ι) (u : ι → Field A N j)
    (hu : ∀ i ∈ I, u i ∈ A.trial1272 N j E)
    (q : Field A N j) (vis : A.visible1262 N j y) {b B α : ℝ}
    (hp : 0 < B)
    (upper : ∀ h ∈ A.trial1272 N j E, ∑ i ∈ I, ⟪u i,h⟫^2 ≤ B*‖h‖^2)
    (lower : α*(b-A.credit1262 N j q y cs) ≤
      ∑ i ∈ I, ⟪A.sweep1262 N j (u i) cs,y - A.sweep1262 N j q cs⟫^2) :
    (α/B)*(b-A.credit1262 N j q y cs) ≤ ‖A.repair1262 N j E cs q y‖^2 := by
  have hm : A.repair1262 N j E cs q y ∈ A.trial1272 N j E :=
    (condExpL2 ℝ ℝ (ambient (g:=g) E)
      (A.sweep1262 N j (y - A.sweep1262 N j q cs) cs.reverse)).property
  rw [div_mul_eq_mul_div,div_le_iff₀ hp,mul_comm _ B]
  refine lower.trans (le_trans ?_ (upper _ hm))
  apply le_of_eq
  apply Finset.sum_congr rfl
  intro i hi
  rw [inner_sub_right,A.keeps1262 N j (u i) y vis,A.trialPair N j (hu i hi) vis q]

#print axioms pool1284
end WyattYM.Selection
