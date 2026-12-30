import YMRounding
import YMTraceBoxLaw
noncomputable section
namespace YMTraceBox.Law
open YMRounding YMBoxPilot
variable (L : Law)
theorem price {n x y w : ℕ} (hn : L.m ≤ n) (hx : L.m ≤ x) (hy : L.m ≤ y)
    (hw : L.m ≤ w) : (L.S x y w).cost n = 2*L.Z n x y w - L.Z (n*2) x y w := by
  rw [L.cycle (n*2) x y w (by omega) hx hy hw,L.pair hn hx hy hw]

theorem newAxis {n x y w : ℕ} (hn : L.m ≤ n) (hx : L.m ≤ x) (hy : L.m ≤ y)
    (hw : n*2 ≤ w) (small : (L.S (n*2) x y).cost n ≤ 1/4) :
    (L.S x y w).cost n ≤ (w:ℝ)/(n*2:ℕ) *
      ((L.S (n*2) x y).cost n + 4 * ((L.S (n*2) x y).cost n)^2) := by
  have p := L.mpos.trans_le hn
  have hn2 : L.m ≤ n*2 := by omega
  have hw' : L.m ≤ w := by omega
  have a := ((L.S n x y).laterSlope (show 0 < n*2 by omega) hw).2
  have b := ((L.S (n*2) x y).laterSlope (show 0 < n*2 by omega) hw).1
  have c := ((L.S (n*2) x y).costSquare p small).2
  rw [← L.identify w n x y hw' hn hx hy, ← L.identify (n*2) n x y hn2 hn hx hy,
    L.cycle w n x y hw' hn hx hy, L.swap (n*2) n x y hn2 hn hx hy] at a
  rw [← L.identify w (n*2) x y hw' hn2 hx hy, ← L.identify (n*2) (n*2) x y hn2 hn2 hx hy,
    L.cycle w (n*2) x y hw' hn2 hx hy] at b
  rw [L.price hn hx hy hw']
  have d := mul_le_mul_of_nonneg_left c (show (0:ℝ) ≤ (w:ℝ)/(n*2:ℕ) by positivity)
  rw [L.price hn hn2 hx hy] at d ⊢
  linarith only [a,b,d]

theorem growAxis {n x y w : ℕ} {α d r : ℝ} (hn : L.m ≤ n) (hx : L.m ≤ x) (hy : L.m ≤ y)
    (hw : n*2 ≤ w) (hd : 0 ≤ d) (hs : d ≤ 1/1120)
    (h : (L.S (n*2) x y).cost n ≤ α*d) (cap : α ≤ 421/100) (r0 : 0 ≤ r)
    (lim : (w:ℝ)/(n*2:ℕ) ≤ 201/200*r) :
    (L.S x y w).cost n ≤ (41/40*r*α)*d := by
  exact bump hd hs (Spectrum.costPos _ (L.mpos.trans_le hn)) h cap r0 (by positivity)
    lim (L.newAxis hn hx hy hw (by nlinarith))
theorem rounded {n s : ℕ} (hn : L.m ≤ n) (big : 100 ≤ n)
    (hs : n*2 ≤ s) (he : s ≤ n*2+1)
    (sm : delta (L.box n) ≤ 1/1120) :
    delta (L.box s) ≤ 560 * delta (L.box n) ^ 2 := by
  let d := delta (L.box n)
  have h2 : L.m ≤ n*2 := by omega
  have h0 : (L.S (n*2) (n*2) (n*2)).cost n ≤ 1*d := by
    rw [one_mul, ← L.pair hn h2 h2 h2]
    exact seed (L.box n) (L.step hn).previous
  have pn := L.mpos.trans_le hn
  have hd : 0 ≤ d := by linarith only [h0, (L.S (n*2) (n*2) (n*2)).costPos pn]
  have a : (s:ℝ)/(n*2:ℕ) ≤ 201/200*1 := by simpa using extra big he
  have b : ((s*2:ℕ):ℝ)/(n*2:ℕ) ≤ 201/200*2 := by
    rw [Nat.cast_mul, Nat.cast_ofNat, mul_div_right_comm]
    linarith
  have hs' : n*2 ≤ s*2 := by omega
  have u : L.m ≤ s := by omega
  have v : L.m ≤ s*2 := by omega
  have h10 := L.growAxis hn h2 h2 hs hd sm h0 (by norm_num) (by norm_num) a
  have h11 := L.growAxis hn h2 h2 hs' hd sm h0 (by norm_num) (by norm_num) b
  have h20 := L.growAxis hn h2 u hs hd sm h10 (by norm_num) (by norm_num) a
  have h21 := L.growAxis hn h2 u hs' hd sm h10 (by norm_num) (by norm_num) b
  have h22 := L.growAxis hn h2 v hs' hd sm h11 (by norm_num) (by norm_num) b
  have h30 := L.growAxis hn u u hs hd sm h20 (by norm_num) (by norm_num) a
  have p0 := squareEnd hd sm (Spectrum.costPos _ pn) h30 (by norm_num) (Spectrum.laterSquare _ pn hs)
  rw [← L.pair u u u u] at p0
  change defect (L.box s) 0 ≤ _ at p0
  have h31 := L.growAxis hn u u hs' hd sm h20 (by norm_num) (by norm_num) b
  have p1 := squareEnd hd sm (Spectrum.costPos _ pn) h31 (by norm_num) (Spectrum.laterSquare _ pn hs)
  rw [← L.pair u u u v] at p1
  change defect (L.box s) 1 ≤ _ at p1
  have h32 := L.growAxis hn u v hs' hd sm h21 (by norm_num) (by norm_num) b
  have p2 := squareEnd hd sm (Spectrum.costPos _ pn) h32 (by norm_num) (Spectrum.laterSquare _ pn hs)
  rw [← L.pair u u v v] at p2
  change defect (L.box s) 2 ≤ _ at p2
  have h33 := L.growAxis hn v v hs' hd sm h22 (by norm_num) (by norm_num) b
  have p3 := squareEnd hd sm (Spectrum.costPos _ pn) h33 (by norm_num) (Spectrum.laterSquare _ pn hs)
  rw [← L.pair u v v v] at p3
  change defect (L.box s) 3 ≤ _ at p3
  rw [telescoping]
  change _ ≤ 560 * d^2
  linarith only [p0,p1,p2,p3,sq_nonneg d]

theorem allPeriods {r : ℕ} (hr : L.m ≤ r) (big : 100 ≤ r)
    (initial : ∀ n, r ≤ n → n < 2*r → delta (L.box n) ≤ 1/1120)
    (k s : ℕ) (lo : 2^k * r ≤ s) (hi : s < 2^(k+1) * r) :
    560 * delta (L.box s) ≤ (1/2:ℝ) ^ (2^k : ℕ) := by
  refine rawIteration (fun n => delta (L.box n)) r ?_ ?_ initial k s lo hi
  · intro n hn
    have h := (L.step (hr.trans hn)).previous
    exact (h 3 (by decide)).trans (seed _ h)
  · exact fun n t a => L.rounded (hr.trans a) (big.trans a)
#print axioms price
#print axioms newAxis
#print axioms growAxis
#print axioms rounded
#print axioms allPeriods
end YMTraceBox.Law

