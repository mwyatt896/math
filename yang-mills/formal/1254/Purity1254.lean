import Boxes1248
open YMBoxPilot YMTraceBox YangMills Filter
noncomputable section
namespace YM1254

theorem sharp {a b c : ℝ} (hb : 0 ≤ b) (hba : b ≤ a) (hs : b ≤ a^2)
    (hc : 0 ≤ c) (small : traceDefect a b ≤ 1/8) :
    a ≤ 4/7 * traceDefect a b ∧ traceDefect b c ≤ 2/3 * (traceDefect a b)^2 := by
  have ha := hb.trans hba
  have h := (div_le_iff₀ (by positivity : 0 < 1 + a)).mp (control hb hba)
  have h1 : a ≤ 1/7 := by nlinarith [mul_le_mul_of_nonneg_right small ha]
  have hl := Real.log_le_sub_one_of_pos (by positivity : 0 < 1+b)
  have h0 := Real.log_nonneg (by linarith : 1 ≤ 1+c)
  have upper : traceDefect b c ≤ 2*b := by unfold traceDefect; linarith
  have weak := control (a:=a) (b:=a) ha le_rfl
  have low : a-a^2 ≤ a/(1+a) := by
    rw [le_div_iff₀ (by positivity : 0 < 1+a)]
    linarith [pow_nonneg ha 3]
  have main : 2*a-3*a^2 ≤ traceDefect a b := by
    unfold traceDefect at weak ⊢
    linarith
  have h2 : a ≤ 1/12 := by nlinarith
  have h3 : a ≤ 4/7 * traceDefect a b := by nlinarith
  exact ⟨h3,by nlinarith [pow_le_pow_left₀ ha h3 2,sq_nonneg (traceDefect a b)]⟩

theorem consecutive (L : Law) {t x y z : ℕ} (ht : L.m ≤ t) (hx : L.m ≤ x)
    (hy : L.m ≤ y) (hz : L.m ≤ z) :
    2*L.Z t x y z - L.Z (t*2) x y z ≤ 1/8 →
      2*L.Z (t*2) x y z - L.Z x y z (t*2*2) ≤
      2/3 * (2*L.Z t x y z - L.Z (t*2) x y z)^2 := by
  rw [L.pair (show L.m ≤ t*2 by omega) hx hy hz,
    L.cycle (t*2) x y z (by omega) hx hy hz, L.pair ht hx hy hz]
  have hp := lt_of_lt_of_le L.mpos ht
  let s := L.S x y z
  rw [Spectrum.costEq, Spectrum.costEq]
  exact fun small => (sharp (s.tailPos _) (s.tailBound hp).1 (s.tailBound hp).2 (s.tailPos _) small).2

theorem squared (L : Law) {t : ℕ} (ht : L.m ≤ t) (k : ℕ) (hk : k < 4) :
    short (L.box (t*2)) (L.side t) k ≤ 1/8 →
    defect (L.box (t*2)) k ≤ 2/3 * (short (L.box (t*2)) (L.side t) k)^2 := by
  have h2 : L.m ≤ t*2 := by omega
  have h4 : L.m ≤ t*2*2 := by omega
  interval_cases k
  · exact consecutive L ht h2 h2 h2
  · exact consecutive L ht h2 h2 h4
  · exact consecutive L ht h2 h4 h4
  · exact consecutive L ht h4 h4 h4

private theorem grow {d u p v : ℝ} (a : ℝ) (hd : 0 ≤ d) (hs : d ≤ 1/72)
    (ha' : a ≤ 9)
    (hu : 0 ≤ u) (bound : u ≤ a * d) (sq : u ≤ 1/8 → p ≤ 2/3 * u^2)
    (inc : v ≤ 2*u+p) : p ≤ 2/3*a^2*d^2 ∧ v ≤ (2*a+2/3*a^2/72)*d := by
  have small : u ≤ 1/8 := by nlinarith
  have pg : p ≤ 2/3*a^2*d^2 := by
    have hw := sq small
    have hu2 := pow_le_pow_left₀ hu bound 2
    rw [mul_pow] at hu2
    linarith
  have mul := mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_right hs hd) (sq_nonneg a)
  exact ⟨pg, by nlinarith only [mul, inc, pg, bound]⟩

theorem directional {B F G : ℕ → ℝ} (h : Step B F G) (sq : ∀ k < 4, short F G k ≤ 1/8 → defect F k ≤ 2/3*(short F G k)^2) {d : ℝ}
    (small : d ≤ 1/72) (seed3 : defect B 3 ≤ d) :
    defect F 3 ≤ 54*d^2 ∧ delta F ≤ 100*d^2 := by
  have init : short F G 0 ≤ d := by
    unfold short
    rw [h.cube, h.slice]
    exact seed3
  have hd : 0 ≤ d := (h.pos 0 (by decide)).trans init
  have inc (k : ℕ) (hk : k < 3) : short F G (k+1) ≤ 2*short F G k + defect F k := by
    rw [rectangle]
    linarith [h.cross k hk]
  obtain ⟨p0,e1⟩ := grow 1 hd small (by norm_num) (h.pos 0 (by decide))
    (by simpa using init) (sq 0 (by decide)) (inc 0 (by decide))
  have b1 : short F G 1 ≤ 21/10*d := by linarith
  obtain ⟨p1,e2⟩ := grow (21/10) hd small (by norm_num) (h.pos 1 (by decide))
    b1 (sq 1 (by decide)) (inc 1 (by decide))
  have b2 : short F G 2 ≤ 43/10*d := by linarith
  obtain ⟨p2,e3⟩ := grow (43/10) hd small (by norm_num) (h.pos 2 (by decide))
    b2 (sq 2 (by decide)) (inc 2 (by decide))
  have b3 : short F G 3 ≤ 9*d := by linarith
  have p3 := (grow 9 hd small (by norm_num) (h.pos 3 (by decide))
    b3 (sq 3 (by decide)) (le_refl _)).1
  rw [telescoping]
  constructor <;> linarith only [p0,p1,p2,p3,sq_nonneg d]

theorem relaxed (L : Law) {n : ℕ} (hn : L.m ≤ n)
    (cost : (L.S (n*2) (n*2) (n*2)).cost n ≤ 1/72) :
    delta (L.box (16*n)) ≤ 1/1120 := by
  have h2 : L.m ≤ n*2 := by omega
  have eq : defect (L.box n) 3 = (L.S (n*2) (n*2) (n*2)).cost n := L.pair hn h2 h2 h2
  rw [← eq] at cost
  have a := (directional (L.step hn) (squared L hn) le_rfl cost).1
  have b := (directional (L.step h2) (squared L h2) (by norm_num : (1:ℝ)/96 ≤ 1/72)
    (by exact a.trans (by norm_num))).1
  have c := (directional (L.step (t:=n*2*2) (by omega)) (squared L (by omega)) (by norm_num : (1:ℝ)/170 ≤ 1/72)
    (by exact b.trans (by norm_num))).1
  have d := (directional (L.step (t:=n*2*2*2) (by omega)) (squared L (by omega)) (by norm_num : (1:ℝ)/530 ≤ 1/72)
    (by exact c.trans (by norm_num))).2
  rw [show 16*n = n*2*2*2*2 by omega]
  exact d.trans (by norm_num)

theorem fast (L : Law) {n : ℕ} (hn : L.m ≤ n)
    (cost : (L.S (n*2) (n*2) (n*2)).cost n ≤ 1/335) :
    delta (L.box (2*n)) ≤ 1/1120 := by
  have h2 : L.m ≤ n*2 := by omega
  have eq : defect (L.box n) 3 = (L.S (n*2) (n*2) (n*2)).cost n := L.pair hn h2 h2 h2
  rw [← eq] at cost
  rw [Nat.mul_comm 2 n]
  exact (directional (L.step hn) (squared L hn) (by norm_num) cost).2.trans (by norm_num)

#print axioms sharp
#print axioms consecutive
#print axioms squared
#print axioms directional
#print axioms relaxed
#print axioms fast
end YM1254

namespace WyattYM.Selection
open MeasureTheory
open scoped InnerProductSpace Topology
variable {g : GaugeGroup} (A : Selection g)

structure RelaxedInput (R : ℕ+) where
  law : ℕ → ℕ → Law
  available : ∀ᶠ i in atTop, ∀ᶠ N in atTop,
    let p := A.order i
    let n := (R * A.C.denominator N).val
    (law N p).m ≤ n ∧ 0 < n ∧
    ((law N p).S (n*2) (n*2) (n*2)).cost n ≤ 1/72 ∧
    (∀ s : ℕ+, (law N p).m ≤ s.val →
      (law N p).Z s.val s.val s.val s.val = A.pressure N p s)

def relaxedBoxes {R : ℕ+} (H : A.RelaxedInput R) : A.Boxes (16*R) where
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
    exact YM1254.relaxed L hn cost

structure FastInput (R : ℕ+) where
  law : ℕ → ℕ → Law
  available : ∀ᶠ i in atTop, ∀ᶠ N in atTop,
    let p := A.order i
    let n := (R * A.C.denominator N).val
    (law N p).m ≤ n ∧ 7 ≤ n ∧
    ((law N p).S (n*2) (n*2) (n*2)).cost n ≤ 1/335 ∧
    (∀ s : ℕ+, (law N p).m ≤ s.val →
      (law N p).Z s.val s.val s.val s.val = A.pressure N p s)

def fastBoxes {R : ℕ+} (H : A.FastInput R) : A.Boxes (2*R) where
  law := H.law
  available := by
    filter_upwards [H.available] with i hi
    filter_upwards [hi] with N hN
    obtain ⟨hn, hp, cost, idZ⟩ := hN
    let p := A.order i
    let L := H.law N p
    let s := 2*R*A.C.denominator N
    let n := (R * A.C.denominator N).val
    have eq : s.val = 2*n := (Nat.mul_assoc 2 R.val (A.C.denominator N).val)
    change L.m ≤ n at hn
    change 7 ≤ n at hp
    have hs : L.m ≤ s.val := by omega
    refine ⟨hs,show 13 ≤ s.val by omega,?_,idZ⟩
    change 16*A.pressure N p s - A.pressure N p (s*2) ≤ _
    rw [← idZ s hs,← idZ (s*2) (by change L.m ≤ s.val * 2; omega)]
    change delta (L.box s.val) ≤ _
    rw [eq]
    exact YM1254.fast L hn cost

#print axioms relaxedBoxes
#print axioms fastBoxes
end WyattYM.Selection
