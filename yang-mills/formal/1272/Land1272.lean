import Repair1262
set_option autoImplicit false
noncomputable section
open YangMills MeasureTheory Filter Topology WyattYM.Scale WyattColor.Erasure
open scoped RealInnerProductSpace
namespace WyattYM.Selection
variable {g : GaugeGroup} (A : Selection g) (N j : ℕ)
variable (D : A.Links1262 N j) (cs : List Color) (y : Field A N j)

abbrev trial1272 := lpMeas ℝ ℝ (record g D) 2 (law A N j)

def land1272 (x : Field A N j) : ℕ → Field A N j
| 0 => x
| n+1 =>
    let q := land1272 x n
    q + A.repair1262 N j D cs q y

variable {D cs y}

theorem trialIter {x : Field A N j} (hx : x ∈ A.trial1272 N j D) (n : ℕ) :
    A.land1272 N j D cs y x n ∈ A.trial1272 N j D := by
  induction n with
  | zero => exact hx
  | succ n ih =>
    rw [land1272]
    exact (A.trial1272 N j D).add_mem ih (condExpL2 ℝ ℝ (ambient (g:=g) D)
      (A.sweep1262 N j (y - A.sweep1262 N j (A.land1272 N j D cs y x n) cs)
        cs.reverse)).property

theorem trialPair {u : Field A N j} (hu : u ∈ A.trial1272 N j D)
    (vis : A.visible1262 N j y) (q : Field A N j) :
    ⟪u,A.repair1262 N j D cs q y⟫ =
       ⟪u,y⟫ - ⟪A.sweep1262 N j u cs,A.sweep1262 N j q cs⟫ := by
  unfold repair1262
  rw [← A.predictionPairing N j D _ u (mem_lpMeas_iff_aestronglyMeasurable.mp hu),
      ← A.sweepAdjoint, inner_sub_right, A.keeps1262 N j u y vis]

theorem trialStep {u q : Field A N j} (hu : u ∈ A.trial1272 N j D)
    (hq : q ∈ A.trial1272 N j D) (vis : A.visible1262 N j y) :
    let x := q + A.repair1262 N j D cs q y
    A.credit1262 N j u y cs - A.credit1262 N j x y cs + ‖x-u‖^2 ≤ ‖q-u‖^2 := by
  intro x
  have grow := A.monotoneRepair N j D cs q y vis
  dsimp only at grow
  have h : ‖x-u‖^2 = ‖q-u‖^2 +
      2*⟪q-u,A.repair1262 N j D cs q y⟫ + ‖A.repair1262 N j D cs q y‖^2 := by
    rw [show x-u = q-u+A.repair1262 N j D cs q y by unfold x; abel,norm_add_sq_real]
  rw [inner_sub_left,A.trialPair N j hq vis,A.trialPair N j hu vis,real_inner_self_eq_norm_sq] at h
  have b := sq_nonneg ‖A.sweep1262 N j u cs - A.sweep1262 N j q cs‖
  rw [norm_sub_sq_real] at b
  unfold x at h ⊢
  unfold credit1262 at grow ⊢
  linarith only [h,b,grow]

theorem landCompare {u x : Field A N j} (hu : u ∈ A.trial1272 N j D)
    (hx : x ∈ A.trial1272 N j D) (vis : A.visible1262 N j y) (n : ℕ) :
    let q := A.land1272 N j D cs y x n
    n * (A.credit1262 N j u y cs - A.credit1262 N j q y cs) + ‖q-u‖^2 ≤ ‖x-u‖^2 := by
  induction n with
  | zero => simp [land1272]
  | succ n ih =>
    let q := A.land1272 N j D cs y x n
    let d := A.repair1262 N j D cs q y
    have step := A.trialStep N j (cs:=cs) hu (A.trialIter N j (cs:=cs) (y:=y) hx n) vis
    have inc : A.credit1262 N j q y cs ≤ A.credit1262 N j (q+d) y cs :=
      (le_add_of_nonneg_right (sq_nonneg ‖d‖)).trans (A.monotoneRepair N j D cs q y vis)
    change (↑(n+1) : ℝ) * (A.credit1262 N j u y cs -
      A.credit1262 N j (q+d) y cs) + ‖q+d-u‖^2 ≤ ‖x-u‖^2
    push_cast
    dsimp only at ih step
    unfold d q at *
    linarith only [ih,step,mul_le_mul_of_nonneg_left inc (Nat.cast_nonneg (α:=ℝ) n)]

#print axioms trialIter
#print axioms trialPair
#print axioms trialStep
#print axioms landCompare


theorem landReach {u x : Field A N j} (hu : u ∈ A.trial1272 N j D)
    (hx : x ∈ A.trial1272 N j D) (vis : A.visible1262 N j y)
    {b : ℝ} (h : b < A.credit1262 N j u y cs) :
    ∃ n : ℕ, b < A.credit1262 N j (A.land1272 N j D cs y x n) y cs := by
  obtain ⟨n,hn⟩ := exists_nat_gt (‖x-u‖^2 / (A.credit1262 N j u y cs-b))
  replace hn := (div_lt_iff₀ (sub_pos.mpr h)).mp hn
  refine ⟨n, ?_⟩
  by_contra! hbad
  have cp := A.landCompare N j (cs:=cs) hu hx vis n
  dsimp only at cp
  linarith only [hn,cp,mul_le_mul_of_nonneg_left hbad (Nat.cast_nonneg (α:=ℝ) n),
    sq_nonneg ‖A.land1272 N j D cs y x n-u‖]

def attainable1272 (D : A.Links1262 N j) (cs : List Color) (y : Field A N j) : Set ℝ :=
  (fun u => A.credit1262 N j u y cs) '' (A.trial1272 N j D : Set (Field A N j))

theorem landLimit {x : Field A N j} (hx : x ∈ A.trial1272 N j D) (vis : A.visible1262 N j y)
    (cs : List Color) :
    Tendsto (fun n => A.credit1262 N j (A.land1272 N j D cs y x n) y cs)
      atTop (𝓝 (sSup (A.attainable1272 N j D cs y))) := by
  have bd : BddAbove (A.attainable1272 N j D cs y) := by
    refine ⟨‖y‖^2, ?_⟩
    rintro _ ⟨u,_,rfl⟩
    exact (A.creditIdentity N j u y vis cs).le.trans (sub_le_self _ (sq_nonneg _))
  apply tendsto_atTop_isLUB
  · apply monotone_nat_of_le_succ
    intro n
    exact (le_add_of_nonneg_right (sq_nonneg _)).trans
      (A.monotoneRepair N j D cs (A.land1272 N j D cs y x n) y vis)
  · constructor
    · rintro _ ⟨n,rfl⟩
      exact le_csSup bd ⟨_, A.trialIter N j (cs:=cs) (y:=y) hx n, rfl⟩
    · intro b hb
      refine csSup_le ⟨_,x,hx,rfl⟩ ?_
      rintro _ ⟨u,hu,rfl⟩
      by_contra! h
      obtain ⟨n,hn⟩ := A.landReach N j (cs:=cs) (u:=u) hu hx vis h
      exact hn.not_ge (hb ⟨n,rfl⟩)

#print axioms landReach
#print axioms landLimit

def error1272 (D : A.Links1262 N j) (cs : List Color) (y : Field A N j) : Set ℝ :=
  (fun u => ‖A.sweep1262 N j u cs-y‖^2) '' (A.trial1272 N j D : Set (Field A N j))

theorem landError {x : Field A N j} (hx : x ∈ A.trial1272 N j D) (vis : A.visible1262 N j y)
    (cs : List Color) :
    Tendsto (fun n => ‖A.sweep1262 N j (A.land1272 N j D cs y x n) cs-y‖^2)
      atTop (𝓝 (sInf (A.error1272 N j D cs y))) := by
  have h := A.landLimit N j hx vis cs
  have t := (tendsto_const_nhds (x:=‖y‖^2)).sub h
  have eq : ‖y‖^2 - sSup (A.attainable1272 N j D cs y) = sInf (A.error1272 N j D cs y) := by
    have bd : BddAbove (A.attainable1272 N j D cs y) := by
      refine ⟨‖y‖^2, ?_⟩
      rintro _ ⟨u,_,rfl⟩
      exact (A.creditIdentity N j u y vis cs).le.trans (sub_le_self _ (sq_nonneg _))
    have lo : BddBelow (A.error1272 N j D cs y) := by
      refine ⟨0, ?_⟩
      rintro _ ⟨u,_,rfl⟩
      exact sq_nonneg _
    apply le_antisymm
    · refine le_csInf ⟨_,x,hx,rfl⟩ ?_
      rintro _ ⟨u,hu,rfl⟩
      have hu' : A.credit1262 N j u y cs ≤ sSup (A.attainable1272 N j D cs y) :=
        le_csSup bd ⟨u,hu,rfl⟩
      rw [A.creditIdentity N j u y vis] at hu'
      linarith
    · rw [le_sub_comm]
      refine csSup_le ⟨_,x,hx,rfl⟩ ?_
      rintro _ ⟨u,hu,rfl⟩
      dsimp only
      rw [A.creditIdentity N j u y vis]
      exact sub_le_sub_left (csInf_le lo ⟨u,hu,rfl⟩) _
  rw [eq] at t
  simpa only [A.creditIdentity N j _ y vis, sub_sub_cancel] using t

theorem landBudget {u x : Field A N j} (hu : u ∈ A.trial1272 N j D)
    (hx : x ∈ A.trial1272 N j D) (vis : A.visible1262 N j y)
    {n : ℕ} (hn : 0 < n) {b R δ : ℝ}
    (cost : ‖x-u‖^2 ≤ R*‖y‖^2) (budget : R ≤ n*δ)
    (margin : b+δ*‖y‖^2 ≤ A.credit1262 N j u y cs) :
    b ≤ A.credit1262 N j (A.land1272 N j D cs y x n) y cs := by
  have cp := A.landCompare N j (cs:=cs) hu hx vis n
  dsimp only at cp
  apply le_of_mul_le_mul_left _ (Nat.cast_pos (α:=ℝ) |>.mpr hn)
  linarith only [cp,cost,mul_le_mul_of_nonneg_right budget (sq_nonneg ‖y‖),
    mul_le_mul_of_nonneg_left margin (Nat.cast_nonneg (α:=ℝ) n),
    sq_nonneg ‖A.land1272 N j D cs y x n-u‖]

#print axioms landError
#print axioms landBudget
end WyattYM.Selection
