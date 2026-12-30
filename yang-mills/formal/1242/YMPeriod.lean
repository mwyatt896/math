import YMNear
import YMTraceBoxGap
noncomputable section
namespace YMTraceBox.Law
open YMRounding YMBoxPilot
variable (L : Law)
theorem intervalSeed {n s : ℕ} (hn : L.m ≤ n) 
    (hs : n*2 ≤ s) (he : s < n*4)
    (sm : delta (L.box n) ≤ 1/8960) :
    delta (L.box s) ≤ 560 * (8 * delta (L.box n)) ^ 2 := by
  let d := 8 * delta (L.box n)
  have h2 : L.m ≤ n*2 := by omega
  have h0 : (L.S (n*2) (n*2) (n*2)).cost n ≤ (1/8)*d := by
    rw [← L.pair hn h2 h2 h2]
    have z := seed (L.box n) (L.step hn).previous
    change defect (L.box n) 3 ≤ _
    unfold d
    linarith only [z]
  have pn := L.mpos.trans_le hn
  have hd : 0 ≤ d := by linarith only [h0, (L.S (n*2) (n*2) (n*2)).costPos pn]
  have sm8 : d ≤ 1/1120 := by unfold d; linarith
  have a : (s:ℝ)/(n*2:ℕ) ≤ 201/200*2 := by
    have hp : (0:ℝ) < n := by positivity
    have hs0 : (s:ℝ) < n*4 := by exact_mod_cast he
    push_cast
    apply (div_le_iff₀ (by positivity : (0:ℝ) < n*2)).mpr
    linarith
  have b : ((s*2:ℕ):ℝ)/(n*2:ℕ) ≤ 201/200*4 := by
    rw [Nat.cast_mul, Nat.cast_ofNat, mul_div_right_comm]
    linarith
  have hs' : n*2 ≤ s*2 := by omega
  have u : L.m ≤ s := by omega
  have v : L.m ≤ s*2 := by omega
  have h10 := L.growAxis hn h2 h2 hs hd sm8 h0 (by norm_num) (by norm_num) a
  have h11 := L.growAxis hn h2 h2 hs' hd sm8 h0 (by norm_num) (by norm_num) b
  have h20 := L.growAxis hn h2 u hs hd sm8 h10 (by norm_num) (by norm_num) a
  have h21 := L.growAxis hn h2 u hs' hd sm8 h10 (by norm_num) (by norm_num) b
  have h22 := L.growAxis hn h2 v hs' hd sm8 h11 (by norm_num) (by norm_num) b
  have h30 := L.growAxis hn u u hs hd sm8 h20 (by norm_num) (by norm_num) a
  have p0 := squareEnd hd sm8 (Spectrum.costPos _ pn) h30 (by norm_num) (Spectrum.laterSquare _ pn hs)
  rw [← L.pair u u u u] at p0
  change defect (L.box s) 0 ≤ _ at p0
  have h31 := L.growAxis hn u u hs' hd sm8 h20 (by norm_num) (by norm_num) b
  have p1 := squareEnd hd sm8 (Spectrum.costPos _ pn) h31 (by norm_num) (Spectrum.laterSquare _ pn hs)
  rw [← L.pair u u u v] at p1
  change defect (L.box s) 1 ≤ _ at p1
  have h32 := L.growAxis hn u v hs' hd sm8 h21 (by norm_num) (by norm_num) b
  have p2 := squareEnd hd sm8 (Spectrum.costPos _ pn) h32 (by norm_num) (Spectrum.laterSquare _ pn hs)
  rw [← L.pair u u v v] at p2
  change defect (L.box s) 2 ≤ _ at p2
  have h33 := L.growAxis hn v v hs' hd sm8 h22 (by norm_num) (by norm_num) b
  have p3 := squareEnd hd sm8 (Spectrum.costPos _ pn) h33 (by norm_num) (Spectrum.laterSquare _ pn hs)
  rw [← L.pair u v v v] at p3
  change defect (L.box s) 3 ≤ _ at p3
  rw [telescoping]
  change _ ≤ 560 * d^2
  linarith only [p0,p1,p2,p3,sq_nonneg d]

theorem initialBand {n s : ℕ} (hn : L.m ≤ n) (sm : delta (L.box n) ≤ 1/1120)
    (lo : 8*n ≤ s) (hi : s < 2*(8*n)) : delta (L.box s) ≤ 1/1120 := by
  have h := L.deltaBound hn sm 2
  have hm : L.m ≤ n*2^2 := L.scaledSide hn 2
  have hz := (L.step hm).previous
  have hp := (hz 3 (by decide)).trans (seed _ hz)
  have b : delta (L.box (n*2^2)) ≤ 1/8960 := by linarith
  have z := L.intervalSeed hm (s := s) (by norm_num; omega) (by norm_num; omega) b
  refine z.trans ?_
  have db := mul_le_mul_of_nonneg_left b (by norm_num : (0:ℝ) ≤ 8)
  exact (mul_le_mul_of_nonneg_left (pow_le_pow_left₀ (by positivity) db 2)
    (by norm_num : (0:ℝ) ≤ 560)).trans (by norm_num)

theorem everyGap {n s : ℕ} (hn : L.m ≤ n) (big : 13 ≤ n)
    (small : delta (L.box n) ≤ 1/1120) (length : 8*n ≤ s) (i : ℕ) :
    (L.S s s s).ratio i ≤ Real.exp (-Real.log 2 / (16*n)) := by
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
  have cost := L.cubeTail hh (by linarith)
  let M := L.S s s s
  have pow := M.termBound (L.mpos.trans_le hh) i
  have b : M.ratio i ^ s ≤ (1/2:ℝ) ^ (2^k:ℕ) := by
    change 4*M.tail s ≤ _ at cost
    linarith only [pow,cost,z,M.tailPos s]
  have hlong : s ≤ 16*n*2^k := by
    rw [pow_succ] at high
    apply high.le.trans
    exact le_of_eq (by ring)
  have root : M.ratio i ^ (16*n) ≤ 1/2 := by
    apply le_of_pow_le_pow_left₀ (by positivity : (2^k:ℕ) ≠ 0) (by norm_num)
    rw [← pow_mul]
    exact (pow_le_pow_of_le_one (M.ratioPos i) (M.ratioMax i) hlong).trans b
  apply le_of_pow_le_pow_left₀ (show 16*n ≠ 0 by omega) (Real.exp_pos _).le
  have hpos : 0 < (n:ℝ) := by positivity
  rw [← Real.exp_nat_mul,show ((16*n:ℕ):ℝ)*(-Real.log 2/(16*n)) = -Real.log 2 by
        push_cast; field_simp, Real.exp_neg, Real.exp_log (by norm_num : (0:ℝ)<2), ← one_div]
  exact root

#print axioms intervalSeed
#print axioms initialBand
#print axioms everyGap
end YMTraceBox.Law

