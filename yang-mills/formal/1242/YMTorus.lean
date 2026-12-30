import YMAnchor
open YMBoxPilot YMTraceBox
noncomputable section
namespace YMTorus

/-- The short period uses the same spatial box as the long period.
We take the long period equal to the spatial side. -/
theorem shortTrace (L : Law) {n s : ℕ} (hn : L.m ≤ n) (big : 13 ≤ n)
    (small : delta (L.box n) ≤ 1/1120) (length : 8*n ≤ s) :
    (L.S (s*2) (s*2) (s*2)).tail s ≤ 1 := by
  have hn' : 0 < 8*n := by omega
  have hi : (1:ℝ) ≤ (s:ℝ)/(8*n:ℕ) := by
    rw [one_le_div (by positivity)]
    exact_mod_cast length
  obtain ⟨k,lo,up⟩ := exists_nat_pow_near hi (by norm_num : (1:ℝ) < 2)
  have low : 2^k * (8*n) ≤ s := by
    exact_mod_cast (le_div_iff₀ (by positivity)).mp lo
  have high : s < 2^(k+1) * (8*n) := by
    exact_mod_cast (div_lt_iff₀ (by positivity)).mp up
  have hh : L.m ≤ s := by omega
  have z := L.allPeriods (r:=8*n) (by omega) (by omega)
    (fun _ => L.initialBand hn small) k s low high
  have uu : (1/2:ℝ) ^ (2^k:ℕ) ≤ 1 := pow_le_one₀ (by norm_num) (by norm_num)
  have hs : L.m ≤ s*2 := by omega
  have last : defect (L.box s) 3 = (L.S (s*2) (s*2) (s*2)).cost s := L.pair hh hs hs hs
  have y := seed (L.box s) (L.step hh).previous
  rw [last] at y
  have w := ((L.S (s*2) (s*2) (s*2)).costSquare (L.mpos.trans_le hh) (by linarith)).1
  linarith

abbrev Pair := Option ℕ × Option ℕ
def r (M : Spectrum) : Option ℕ → ℝ
  | none => 1
  | some i => M.ratio i

theorem bounds (M : Spectrum) (i : Option ℕ) : 0 ≤ r M i ∧ r M i ≤ 1 := by
  cases i with
  | none => exact ⟨zero_le_one, le_rfl⟩
  | some i => exact ⟨M.ratioPos i, M.ratioMax i⟩

def term (M : Spectrum) (a : Pair → ℝ) (t b : ℕ) (i : Pair) :=
  a i * (r M i.1)^(t-b) * (r M i.2)^b

def corr (M : Spectrum) (a : Pair → ℝ) (t b : ℕ) :=
  (∑' i, term M a t b i) / (1 + M.tail t)

theorem pairStep {M : Spectrum} {k : ℕ} {q : ℝ}
    (gap : ∀ j, M.ratio j ^ k ≤ q) (i : Pair) (hi : i ≠ (none,none)) :
    (r M i.1)^k * (r M i.2)^k ≤ q := by
  rcases i with ⟨_|j,_|l⟩
  · exact (hi rfl).elim
  · simpa only [r,one_pow,one_mul] using gap l
  · simpa only [r,one_pow,mul_one] using gap j
  · exact (mul_le_of_le_one_right (pow_nonneg (M.ratioPos j) k)
      (pow_le_one₀ (M.ratioPos l) (M.ratioMax l))).trans (gap j)

theorem termPos (M : Spectrum) {a : Pair → ℝ} (ha : ∀ i, 0 ≤ a i) (t b : ℕ) (i : Pair) :
    0 ≤ term M a t b i := mul_nonneg (mul_nonneg (ha i)
      (pow_nonneg (bounds M i.1).1 _)) (pow_nonneg (bounds M i.2).1 _)

theorem onePair {M : Spectrum} {a : Pair → ℝ} (ha : ∀ i, 0 ≤ a i) (vac : a (none,none) = 0)
    {k s b d : ℕ} {q : ℝ} (gap : ∀ j, M.ratio j ^ k ≤ q)
    (hb : b ≤ s) (hs : 2*(k*d) ≤ s) (i : Pair) :
    term M a (s*2) (b+k*d) i ≤ term M a s b i * q^d := by
  by_cases h : i = (none,none)
  · simp [h,term,vac]
  have shrink := pow_le_pow_of_le_one (bounds M i.1).1 (bounds M i.1).2
    (show s-b+k*d ≤ s*2-(b+k*d) by omega)
  have step := pow_le_pow_left₀ (mul_nonneg (pow_nonneg (bounds M i.1).1 k)
    (pow_nonneg (bounds M i.2).1 k)) (pairStep gap i h) d
  refine le_trans ?_ (mul_le_mul_of_nonneg_left step (termPos M ha s b i))
  unfold term
  refine le_trans (mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_left shrink (ha i))
    (pow_nonneg (bounds M i.2).1 (b+k*d))) ?_
  rw [pow_add, pow_add, mul_pow, pow_mul, pow_mul]
  exact le_of_eq (by ring)

theorem twoPeriods {M : Spectrum} {a : Pair → ℝ} (ha : ∀ i, 0 ≤ a i) (vac : a (none,none) = 0)
    {k s b d : ℕ} {q : ℝ} (hq : 0 ≤ q) (gap : ∀ j, M.ratio j ^ k ≤ q)
    (hb : b ≤ s) (hs : 2*(k*d) ≤ s) (tail : M.tail s ≤ 1)
    (summ : Summable (term M a s b)) :
    corr M a (s*2) (b+k*d) ≤ 2 * corr M a s b * q^d := by
  have up := summ.mul_right (q^d)
  have mono := onePair ha vac gap hb hs
  have bot := Summable.of_nonneg_of_le (termPos M ha _ _) mono up
  have h := bot.tsum_le_tsum mono up
  rw [tsum_mul_right] at h
  have pos : 0 ≤ ∑' i, term M a s b i := tsum_nonneg (termPos M ha s b)
  have hh := M.tailPos s
  have den : (∑' i, term M a s b i) ≤ 2 * corr M a s b := by
    unfold corr
    rw [← mul_div_assoc, le_div_iff₀ (by positivity)]
    nlinarith
  exact le_trans (div_le_self (tsum_nonneg (termPos M ha _ _))
    (le_add_of_nonneg_right (M.tailPos _))) (h.trans
      (mul_le_mul_of_nonneg_right den (pow_nonneg hq _)))

/-- Squared differences kill the common top mode, including with a
cutoff-dependent norm. Matrix identification is a separate task. -/
def difference (M : Spectrum) (A : Pair → ℂ) (k : ℕ) (i : Pair) : ℝ :=
  ‖A i‖^2 * (r M i.1 ^ k - r M i.2 ^ k)^2

/-- The first argument bounds one reading on the half-period rectangle.
The later one is a reading in the cube. Both use the same spatial data. -/
def Test (h R : ℝ) (d : ℕ) (first later e : ℝ) : Prop :=
  ∃ (L : Law) (n s k b : ℕ) (a : ℝ) (A : Pair → ℂ),
    L.m ≤ n ∧ 13 ≤ n ∧ delta (L.box n) ≤ 1/1120 ∧ 8*n ≤ s ∧ 0 < a ∧
    (n:ℝ)*a ≤ R ∧ h ≤ (k:ℝ)*a ∧ b ≤ s ∧ 2*(k*d) ≤ s ∧
    let M := L.S (s*2) (s*2) (s*2)
    let w := difference M A k
    Summable (term M w s b) ∧ corr M w s b ≤ first ∧
    later ≤ corr M w (s*2) (b+k*d) + e

theorem testBound {h R : ℝ} (hh : 0 < h) {d : ℕ} {u v e : ℝ}
    (test : Test h R d u v e) : v ≤ 2*u * YMAnchor.rate h R ^ d + e := by
  obtain ⟨L,n,s,k,b,a,A,hn,big,seed,side,ha,size,time,hb,hs,summ,first,later⟩ := test
  have g := fun i => L.physicalStep hn big seed (s:=s*2) (by omega) ha hh size time i
  have hq : 0 ≤ YMAnchor.rate h R := (Real.exp_pos _).le
  have bound := twoPeriods (a:=difference (L.S (s*2) (s*2) (s*2)) A k)
    (fun i => by unfold difference; positivity) (by simp [difference])
    hq (fun i => (g i).2.2.1) hb hs (shortTrace L hn big seed side) summ
  exact later.trans (add_le_add_left (bound.trans
    (mul_le_mul_of_nonneg_right (by gcongr) (pow_nonneg hq _))) _)

#print axioms testBound
#print axioms shortTrace
#print axioms bounds
#print axioms pairStep
#print axioms termPos
#print axioms onePair
#print axioms twoPeriods
end YMTorus
