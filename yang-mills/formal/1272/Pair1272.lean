import Joined1262
set_option autoImplicit false
noncomputable section
open YangMills MeasureTheory WyattYM.Scale WyattColor.Erasure WyattTransfer
open scoped InnerProductSpace Topology
namespace WyattYM.Selection
variable {g : GaugeGroup} (A : Selection g)

def avg1272 (S : A.Family) (v : ∀ x, A.space x) (d : ℕ) : ℝ :=
  ∫ x, (⟪((S x)^d) (v x),v x⟫_ℂ).re ∂A.T.phaseMeasure

/-- Fixed readings for one word at each shift n and each cutoff N,j. -/
structure Stream1272 where
  W : ∀ _n N j : ℕ, A.Links1262 N j
  hw : ∀ n N j, W n N j ⊆ A.walls1262 N j
  O : ∀ _n N j : ℕ, Field A N j
  L : ∀ _n N j : ℕ, Field A N j
  trial : ∀ _n N j : ℕ, Field A N j
  order : ℕ → ℕ → ℕ → List Color

structure SeamWord1272 (S : A.Family) (v : ∀ x, A.space x) (q : ℝ) : Prop where
  normCont : Continuous (fun x => ‖v x‖^2)
  momentCont : ∀ j : ℕ, Continuous (fun x => (⟪((S x)^(2^j : ℕ)) (v x), v x⟫_ℂ).re)
  step : ∃ D : A.Stream1272, ∀ n : ℕ, 1 ≤ n → ∀ ε : ℝ, 0 < ε →
    ∀ b : ℕ, ∃ j, b ≤ j ∧ ∀ k : ℕ, ∃ N, k ≤ N ∧
      let y := A.predict1262 N j (D.W n N j) (D.O n N j)
      ‖y‖^2 ≤ A.avg1272 S v (2*n) + ε ∧
      A.avg1272 S v (2*n+2) ≤ ‖D.L n N j‖^2 + ε ∧
      ‖D.L n N j‖^2 + (1-q^2)*‖y‖^2 ≤
        A.credit1262 N j (D.trial n N j) y (D.order n N j) + ε

variable {S : A.Family} {v : ∀ x, A.space x} {q : ℝ}

theorem shift1272 (hq : 0 < q) (hu : q < 1) (h : A.SeamWord1272 S v q)
    (n : ℕ) (hn : 1 ≤ n) :
    A.avg1272 S v (2*n+2) ≤ q^2 * A.avg1272 S v (2*n) := by
  apply le_of_forall_pos_le_add
  intro δ hd
  obtain ⟨D,step⟩ := h.step
  obtain ⟨j,_,next⟩ := step n hn (δ/3) (by positivity) 0
  obtain ⟨N,_,mid,inc,margin⟩ := next 0
  have top := A.wallCredit N j (D.hw n N j) (D.trial n N j) (D.O n N j) (D.order n N j)
  have hsq : q^2 ≤ 1 := by nlinarith
  linarith only [inc,margin,top,mul_le_mul_of_nonneg_left mid (sq_nonneg q),
    mul_le_mul_of_nonneg_right hsq hd.le]

theorem pairDecay1272 (hq : 0 < q) (hu : q < 1) (h : A.SeamWord1272 S v q) :
    YMReconstruct.WordBounds A.T.phaseMeasure S q v := by
  letI : IsProbabilityMeasure A.T.phaseMeasure := A.limit.reconstruction.normalized
  let C := max (A.avg1272 S v 1 / q) (A.avg1272 S v 2 / q^2)
  refine ⟨h.normCont,h.normCont.integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _),
    h.momentCont,fun j => (h.momentCont j).integrable_of_hasCompactSupport
      (HasCompactSupport.of_compactSpace _),C,?_⟩
  have all : ∀ n : ℕ, 1 ≤ n → A.avg1272 S v (2*n) ≤ C * q^(2*n) := by
    intro n hn
    induction n, hn using Nat.le_induction with
    | base =>
      rw [Nat.mul_one]
      exact (div_le_iff₀ (by positivity : 0 < q^2)).mp (le_max_right _ _)
    | succ n hn ih =>
      rw [Nat.mul_succ]
      calc
        _ ≤ q^2 * A.avg1272 S v (2*n) := A.shift1272 hq hu h n hn
        _ ≤ q^2 * (C * q^(2*n)) := mul_le_mul_of_nonneg_left ih (sq_nonneg _)
        _ = _ := by rw [pow_add]; ring
  intro j
  change A.avg1272 S v (2^j) ≤ C * q^(2^j : ℕ)
  cases j with
  | zero =>
    rw [pow_zero,pow_one]
    exact (div_le_iff₀ hq).mp (le_max_left _ _)
  | succ j =>
    rw [pow_succ']
    exact all _ (Nat.one_le_iff_ne_zero.mpr (by positivity))

theorem pairRun1272 :
    ∃ S : A.Family, (∀ x, (S x).IsPositive) ∧
      (∀ x z, ‖S x z‖ ≤ ‖z‖) ∧
      (∀ x z (n : ℕ), (∫ p, Real.exp (-1 * time p)^n ∂(A.measure x).diagonal z) =
          (⟪((S x)^n) z,z⟫_ℂ).re) ∧
      ∀ q : ℝ, 0 < q → q < 1 →
      (∀ w, A.SeamWord1272 S (fun x => A.word w x - S x (A.word w x)) q) →
        A.excluded (-Real.log q) := by
  obtain ⟨S,hS,contract,law,step⟩ := A.physical (W:=A.Word) (by norm_num : (0:ℝ)<1)
  refine ⟨S,hS,contract,law,?_⟩
  intro q hq hq1 hs
  obtain ⟨pos,cut⟩ := step _ hq hq1 A.word (fun w => A.pairDecay1272 hq hq1 (hs w)) A.T.selected
    (A.dense A.T.selected)
  unfold excluded
  rw [← div_one (-Real.log q)]
  exact ⟨pos,A.toSelected cut⟩

open Filter

theorem probeNear1272 {X u} (p : A.Probe X u) {e : ℝ} (he : 0 < e) :
    ∀ᶠ j in atTop, ∀ᶠ N in atTop, |(X N (A.order j)).re - u.re| < e := by
  obtain ⟨row,inner,outer⟩ := A.ordered p
  have r := Complex.continuous_re.continuousAt.tendsto.comp outer
  filter_upwards [inner,Metric.tendsto_nhds.mp r (e/2) (half_pos he)] with j hj out
  have t := Complex.continuous_re.continuousAt.tendsto.comp hj
  filter_upwards [Metric.tendsto_nhds.mp t (e/2) (half_pos he)] with N hN
  rw [← Real.dist_eq]
  exact lt_of_le_of_lt (dist_triangle _ (row (A.order j)).re _) ((add_lt_add hN out).trans_le
    (by rw [add_halves]))

/-- Probe combinations may change with accuracy, but each is fixed before choosing cutoffs. -/
def FinitePair1272 (D : A.Stream1272) (T : A.Family) (z : ∀ x, A.space x) (r : ℝ) : Prop :=
  ∀ n : ℕ, 1 ≤ n → ∀ e : ℝ, 0 < e → ∃ X Y a b, A.Probe X a ∧ A.Probe Y b ∧
    a.re ≤ A.avg1272 T z (2*n) + e ∧ A.avg1272 T z (2*n+2) ≤ b.re + e ∧
    ∀ i : ℕ, ∃ j, i ≤ j ∧ ∀ k : ℕ, ∃ N, k ≤ N ∧
      let y := A.predict1262 N j (D.W n N j) (D.O n N j)
      ‖y‖^2 ≤ (X N (A.order j)).re + e ∧
      (Y N (A.order j)).re ≤ ‖D.L n N j‖^2 + e ∧
      ‖D.L n N j‖^2 + (1-r^2)*‖y‖^2 ≤
        A.credit1262 N j (D.trial n N j) y (D.order n N j) + e

theorem fromFinite1272 {D : A.Stream1272} (f : A.FinitePair1272 D S v q)
    (hc : Continuous (fun x => ‖v x‖^2))
    (hm : ∀ j : ℕ, Continuous (fun x => (⟪((S x)^(2^j : ℕ)) (v x), v x⟫_ℂ).re)) :
    A.SeamWord1272 S v q := by
  refine ⟨hc,hm,D,?_⟩
  intro n hn e he i
  have h : 0 < e/3 := by positivity
  obtain ⟨X,Y,a,b,hx,hy,ha,hb,test⟩ := f n hn _ h
  obtain ⟨p,hp⟩ := eventually_atTop.mp ((A.probeNear1272 hx h).and (A.probeNear1272 hy h))
  obtain ⟨j,hj,row⟩ := test (max i p)
  obtain ⟨t,ht⟩ := eventually_atTop.mp (Eventually.and (hp j (le_of_max_le_right hj)).1
    (hp j (le_of_max_le_right hj)).2)
  refine ⟨j,le_of_max_le_left hj,?_⟩
  intro k
  obtain ⟨N,hN,h1,h2,h3⟩ := row (max k t)
  obtain ⟨h4,h5⟩ := ht N (le_of_max_le_right hN)
  refine ⟨N,le_of_max_le_left hN,?_,?_,?_⟩
  · linarith only [ha,h1,(abs_lt.mp h4).2]
  · linarith only [hb,h2,(abs_lt.mp h5).1]
  · linarith only [h3,he]

#print axioms probeNear1272
#print axioms fromFinite1272
#print axioms shift1272
#print axioms pairDecay1272
#print axioms pairRun1272
end WyattYM.Selection
