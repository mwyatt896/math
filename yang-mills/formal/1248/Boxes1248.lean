import WyattSingle

open YMBoxPilot YMTraceBox YangMills Filter
noncomputable section
namespace YM1248

private theorem grow {d u p v : ℝ} (a : ℝ) (hd : 0 ≤ d) (hs : d ≤ 1/400)
    (ha' : a ≤ 9)
    (hu : 0 ≤ u) (bound : u ≤ a * d) (sq : u ≤ 1/4 → p ≤ 4 * u^2)
    (inc : v ≤ 2*u+p) : p ≤ 4*a^2*d^2 ∧ v ≤ (2*a+4*a^2/400)*d := by
  have small : u ≤ 1/4 := by nlinarith
  have pg : p ≤ 4*a^2*d^2 := by
    have hw := sq small
    have hu2 := pow_le_pow_left₀ hu bound 2
    rw [mul_pow] at hu2
    linarith
  have mul := mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_right hs hd) (sq_nonneg a)
  exact ⟨pg, by nlinarith only [mul, inc, pg, bound]⟩

theorem directional {B F G : ℕ → ℝ} (h : Step B F G) {d : ℝ}
    (small : d ≤ 1/400) (seed3 : defect B 3 ≤ d) :
    defect F 3 ≤ 324*d^2 ∧ delta F ≤ 600*d^2 := by
  have init : short F G 0 ≤ d := by
    unfold short
    rw [h.cube, h.slice]
    exact seed3
  have hd : 0 ≤ d := (h.pos 0 (by decide)).trans init
  have inc (k : ℕ) (hk : k < 3) : short F G (k+1) ≤ 2*short F G k + defect F k := by
    rw [rectangle]
    linarith [h.cross k hk]
  obtain ⟨p0,e1⟩ := grow 1 hd small (by norm_num) (h.pos 0 (by decide))
    (by simpa using init) (h.square 0 (by decide)) (inc 0 (by decide))
  have b1 : short F G 1 ≤ 21/10*d := by linarith
  obtain ⟨p1,e2⟩ := grow (21/10) hd small (by norm_num) (h.pos 1 (by decide))
    b1 (h.square 1 (by decide)) (inc 1 (by decide))
  have b2 : short F G 2 ≤ 43/10*d := by linarith
  obtain ⟨p2,e3⟩ := grow (43/10) hd small (by norm_num) (h.pos 2 (by decide))
    b2 (h.square 2 (by decide)) (inc 2 (by decide))
  have b3 : short F G 3 ≤ 9*d := by linarith
  have p3 := (grow 9 hd small (by norm_num) (h.pos 3 (by decide))
    b3 (h.square 3 (by decide)) (le_refl _)).1
  rw [telescoping]
  constructor <;> linarith only [p0,p1,p2,p3,sq_nonneg d]

theorem oneAxis (L : Law) {n : ℕ} (hn : L.m ≤ n)
    (cost : (L.S (n*2) (n*2) (n*2)).cost n ≤ 1/400) :
    delta (L.box (16*n)) ≤ 1/1120 := by
  have h2 : L.m ≤ n*2 := by omega
  have eq : defect (L.box n) 3 = (L.S (n*2) (n*2) (n*2)).cost n := L.pair hn h2 h2 h2
  rw [← eq] at cost
  have a := (directional (L.step hn) le_rfl cost).1
  have b := (directional (L.step h2) (by norm_num : (1:ℝ)/490 ≤ 1/400)
    (by exact a.trans (by norm_num))).1
  have c := (directional (L.step (t:=n*2*2) (by omega)) (by norm_num : (1:ℝ)/730 ≤ 1/400)
    (by exact b.trans (by norm_num))).1
  have d := (directional (L.step (t:=n*2*2*2) (by omega)) (by norm_num : (1:ℝ)/1600 ≤ 1/400)
    (by exact c.trans (by norm_num))).2
  rw [show 16*n = n*2*2*2*2 by omega]
  exact d.trans (by norm_num)

#print axioms directional
#print axioms oneAxis
end YM1248

namespace WyattYM.Selection
open MeasureTheory
open scoped InnerProductSpace Topology
variable {g : GaugeGroup} (A : Selection g)

structure AxisInput (R : ℕ+) where
  law : ℕ → ℕ → Law
  available : ∀ᶠ i in atTop, ∀ᶠ N in atTop,
    let p := A.order i
    let n := (R * A.C.denominator N).val
    (law N p).m ≤ n ∧ 0 < n ∧
    ((law N p).S (n*2) (n*2) (n*2)).cost n ≤ 1/400 ∧
    (∀ s : ℕ+, (law N p).m ≤ s.val →
      (law N p).Z s.val s.val s.val s.val = A.pressure N p s)

def axisBoxes {R : ℕ+} (H : A.AxisInput R) : A.Boxes (16*R) where
  law := H.law
  available := by
    filter_upwards [H.available] with i hi
    filter_upwards [hi] with N hN
    obtain ⟨hn, hp, cost, idZ⟩ := hN
    let p := A.order i
    let L := H.law N p
    let s := 16*R*A.C.denominator N
    let n := (R * A.C.denominator N).val
    have eq : s.val = 16*n := (Nat.mul_assoc 16 R.val (A.C.denominator N).val)
    change L.m ≤ n at hn
    change 0 < n at hp
    have hs : L.m ≤ s.val := by omega
    refine ⟨hs,show 13 ≤ s.val by omega,?_,idZ⟩
    change 16*A.pressure N p s - A.pressure N p (s*2) ≤ _
    rw [← idZ s hs,← idZ (s*2) (by change L.m ≤ s.val * 2; omega)]
    change delta (L.box s.val) ≤ _
    rw [eq]
    exact YM1248.oneAxis L hn cost

/-- Only one good lattice per precision, permitting finite tolerances on the
target moment and a growing auxiliary fourth moment. -/
def Loose {R : ℕ+} (D : A.Boxes R) (d : ℕ) (C M : ℝ) : Prop :=
  ∀ ε : ℝ, 0 < ε → ∃ j : ℕ, ∀ b : ℕ, ∃ i ≥ b, ∀ k : ℕ, ∃ N ≥ k,
    ∃ u v w : ℝ, A.Match D d N (A.order i) u v w ∧ u ≤ C ∧
      M ≤ v + ε ∧ (1/2:ℝ)^j * (1+w) ≤ ε

theorem looseCompare {R : ℕ+} {D : A.Boxes R} {d : ℕ} {C M : ℝ}
    (test : A.Loose D d C M) : M ≤ C * YMAnchor.rate 1 R.val ^ d := by
  by_contra! bad
  let ε := (M - C * YMAnchor.rate 1 R.val ^ d)/3
  obtain ⟨j, h⟩ := test ε (by unfold ε; linarith)
  obtain ⟨b, hb⟩ := eventually_atTop.1 (A.atMesh D d j)
  obtain ⟨i, hi, f⟩ := h b
  obtain ⟨k, hk⟩ := eventually_atTop.1 (hb i hi)
  obtain ⟨N,hN,u,v,w,matchD,le,approx,err⟩ := f k
  have bound := YMAnchor.compare (by norm_num : (0:ℝ)<1)
    (YMSameBox.reduce (hk N hN u v w w matchD le_rfl))
  have scale := mul_le_mul_of_nonneg_right le
    (pow_nonneg (show 0 ≤ YMAnchor.rate 1 R.val from (Real.exp_pos _).le) d)
  unfold ε at approx err
  linarith

#print axioms axisBoxes
#print axioms looseCompare
end WyattYM.Selection

namespace WyattYM.Selection
open MeasureTheory
open scoped InnerProductSpace Topology
variable {g : GaugeGroup} (A : Selection g)

structure LooseID {R : ℕ+} (D : A.Boxes R) (S : A.Family)
    (v : ∀ x, A.space x) : Prop where
  normCont : Continuous (fun x => ‖v x‖^2)
  momentCont : ∀ j : ℕ, Continuous (fun x => (⟪((S x)^(2^j : ℕ)) (v x), v x⟫_ℂ).re)
  moment : ∃ C : ℝ, ∀ j : ℕ, A.Loose D (2^j) C
    (∫ x, (⟪((S x)^(2^j : ℕ)) (v x), v x⟫_ℂ).re ∂A.T.phaseMeasure)

theorem looseDecay {R : ℕ+} {D : A.Boxes R} {S : A.Family} {v : ∀ x, A.space x}
    (m : A.LooseID D S v) :
    YMReconstruct.WordBounds A.T.phaseMeasure S (YMAnchor.rate 1 R.val) v := by
  letI : IsProbabilityMeasure A.T.phaseMeasure := A.limit.reconstruction.normalized
  obtain ⟨C,h⟩ := m.moment
  exact ⟨m.normCont,m.normCont.integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _),
    m.momentCont,fun j => (m.momentCont j).integrable_of_hasCompactSupport
      (HasCompactSupport.of_compactSpace _),C,fun j => A.looseCompare (h j)⟩

theorem looseRun :
    ∃ S : A.Family, (∀ x, (S x).IsPositive) ∧
      (∀ x z, ‖S x z‖ ≤ ‖z‖) ∧
      (∀ x z (n : ℕ), (∫ p, Real.exp (-1 * time p)^n ∂(A.measure x).diagonal z) =
          (⟪((S x)^n) z,z⟫_ℂ).re) ∧
      ∀ (R : ℕ+) (D : A.Boxes R),
      (∀ w, A.LooseID D S (fun x => A.word w x - S x (A.word w x))) →
        A.excluded (Real.log 2 / (16*R.val)) := by
  obtain ⟨S,hS,contract,law,step⟩ := A.physical (W:=A.Word) (by norm_num : (0:ℝ)<1)
  refine ⟨S,hS,contract,law,?_⟩
  intro R D hs
  have hr : 0 < (R.val:ℝ) := by exact_mod_cast R.property
  obtain ⟨ql,qh,eq⟩ := YMAnchor.rateFacts (by norm_num : (0:ℝ)<1) hr
  obtain ⟨pos,cut⟩ := step _ ql qh A.word (fun w => A.looseDecay (hs w)) A.T.selected
    (A.dense A.T.selected)
  unfold excluded
  rw [← eq]
  exact ⟨pos,A.toSelected cut⟩

#print axioms looseDecay
#print axioms looseRun
end WyattYM.Selection
