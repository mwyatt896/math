import YMTraceBoxSlope
namespace YMRounding
theorem bump {p q α d v r : ℝ} (hd : 0 ≤ d) (hs : d ≤ 1/1120)
    (hp : 0 ≤ p) (h : p ≤ α*d) (cap : α ≤ 421/100)
    (r0 : 0 ≤ r) (hv : 0 ≤ v) (lim : v ≤ (201/200)*r)
    (step : q ≤ v * (p+4*p^2)) : q ≤ (41/40 * r * α)*d := by
  have hcap := mul_le_mul cap hs hd (by norm_num)
  have hp' : p+4*p^2 ≤ (2031/2000)*p := by
    nlinarith only [mul_le_mul_of_nonneg_right (h.trans hcap) hp]
  have a := mul_le_mul_of_nonneg_left hp' hv
  have b := mul_le_mul_of_nonneg_right lim (by positivity : (0:ℝ) ≤ 2031/2000 * p)
  have c := mul_le_mul_of_nonneg_left h r0
  have e := mul_nonneg r0 hp
  linarith only [a,b,c,e,step]

theorem squareEnd {p q d r : ℝ} (hd : 0 ≤ d) (hs : d ≤ 1/1120)
    (hp : 0 ≤ p) (h : p ≤ r*d) (cap : r ≤ 9)
    (step : p ≤ 1/4 → q ≤ 4*p^2) : q ≤ 4*r^2*d^2 := by
  have small : p ≤ 1/4 := by nlinarith
  have z := pow_le_pow_left₀ hp h 2
  rw [mul_pow] at z
  linarith only [step small,z]
theorem extra {n s : ℕ} (hn : 100 ≤ n) (hs : s ≤ n*2+1) :
    (s:ℝ)/(n*2:ℕ) ≤ 201/200 := by
  have h : (100:ℝ) ≤ n := by exact_mod_cast hn
  have h' : (s:ℝ) ≤ (n:ℝ)*2+1 := by exact_mod_cast hs
  push_cast
  apply (div_le_iff₀ (by linarith : (0:ℝ) < n * 2)).mpr
  linarith

theorem rawIteration (d : ℕ → ℝ) (n₀ : ℕ)
    (positive : ∀ n, n₀ ≤ n → 0 ≤ d n)
    (step : ∀ n s, n₀ ≤ n → n * 2 ≤ s → s ≤ n * 2 + 1 →
      d n ≤ 1/1120 → d s ≤ 560 * d n ^ 2)
    (small : ∀ n, n₀ ≤ n → n < 2*n₀ → d n ≤ 1/1120)
    (k : ℕ) (s : ℕ) (lo : 2^k * n₀ ≤ s) (hi : s < 2^(k+1) * n₀) :
    560*d s ≤ (1/2:ℝ) ^ (2^k : ℕ) := by
  induction k generalizing s with
  | zero =>
    simp only [pow_zero,one_mul] at lo
    norm_num at hi ⊢
    linarith [small s lo hi]
  | succ k ih =>
    have big : n₀ ≤ 2^k*n₀ := Nat.le_mul_of_pos_left _ (by positivity)
    rw [pow_succ', mul_assoc] at lo hi
    have lo' : 2^k*n₀ ≤ s/2 := by omega
    have dd := ih (s/2) lo' (by omega)
    have hp : (1/2:ℝ) ^ (2^k : ℕ) ≤ 1/2 :=
      pow_le_of_le_one (by norm_num) (by norm_num) (by positivity)
    have hd := step (s/2) s (big.trans lo') (by omega) (by omega) (by linarith)
    have hn := positive _ (big.trans lo')
    rw [pow_succ (2:ℕ) k, pow_mul]
    linarith only [pow_le_pow_left₀ (by positivity) dd 2,hd]

#print axioms bump
#print axioms squareEnd
#print axioms extra
#print axioms rawIteration
end YMRounding

