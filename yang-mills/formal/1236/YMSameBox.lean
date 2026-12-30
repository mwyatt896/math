import YMTorus
open YMBoxPilot YMTraceBox YMTorus
noncomputable section
namespace YMSameBox
set_option maxHeartbeats 500000

/-- The tail on a large cube is small in the ratio of physical lengths. -/
theorem tail (L : Law) {n s j : ℕ} (hn : L.m ≤ n) (big : 13 ≤ n)
    (small : delta (L.box n) ≤ 1/1120) (long : 2^(j+1)*(8*n) ≤ s) :
    (L.S s s s).tail s ≤ ((1/2:ℝ)^j)^2 := by
  have length : 8*n ≤ s :=
    (Nat.le_mul_of_pos_left _ (by positivity)).trans long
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
  have hk : j+1 ≤ k := by
    by_contra! h
    have hm := Nat.mul_le_mul_right (8*n)
      (Nat.pow_le_pow_right (by decide : 0 < 2) (show k+1 ≤ j+1 by omega))
    omega
  have jj : j*2 ≤ 2^k := by
    apply le_trans _ (Nat.pow_le_pow_right (by decide : 0 < 2) hk)
    rw [pow_succ]
    exact Nat.mul_le_mul_right 2 (Nat.lt_two_pow_self (n:=j)).le
  have shift := pow_le_pow_of_le_one (by norm_num : (0:ℝ) ≤ 1/2) (by norm_num) jj
  rw [← pow_mul]
  linarith only [cost,z,shift,(L.S s s s).tailPos s]

def diag (i : ℕ) : Pair := (some i, some i)

def four (M : Spectrum) (s t g : ℕ) (B : Pair → ℂ) (p : Pair) :=
  r M p.1 ^ (s-2*t-g) * r M p.2 ^ g * ‖B p‖^2

def rest (M : Spectrum) (s t : ℕ) (B : Pair → ℂ) (i : ℕ) :=
  M.ratio i ^ (s-t) * ‖B (diag i)‖

theorem fourPos {M : Spectrum} {s t g : ℕ} {B : Pair → ℂ} (p : Pair) :
    0 ≤ four M s t g B p :=
  mul_nonneg (mul_nonneg (pow_nonneg (bounds M p.1).1 _)
    (pow_nonneg (bounds M p.2).1 _)) (sq_nonneg _)

theorem diagonal {M : Spectrum} {s t g : ℕ} (room : 2*t+g ≤ s)
    (B : Pair → ℂ) (i : ℕ) (e : ℝ) :
    e * rest M s t B i ≤ M.ratio i ^ s + e^2 * four M s t g B (diag i) := by
  let x := M.ratio i
  let y := ‖B (diag i)‖
  change e*(x^(s-t) * y) ≤ x^s + e^2*(x^(s-2*t-g) * x^g * y^2)
  rw [← pow_add, show s-2*t-g+g = s-2*t by omega,
      show x^(s-t) = x^(s-2*t) * x^t by rw [← pow_add]; congr 1; omega,
      show x^s = x^(s-2*t) * (x^t)^2 by rw [← pow_mul, ← pow_add]; congr 1; omega]
  have a : 0 ≤ x^(s-2*t) := pow_nonneg (M.ratioPos i) _
  have b : e*(x^t*y) ≤ (x^t)^2 + e^2*y^2 := by
    nlinarith [sq_nonneg (x^t-e*y), sq_nonneg (x^t), sq_nonneg (e*y)]
  linarith only [mul_le_mul_of_nonneg_left b a]

theorem overall {u v : ℕ → ℝ} {f : Pair → ℝ} (hf : ∀ p, 0 ≤ f p)
    (hu : Summable u) (hf' : Summable f) {e : ℝ} (he : 0 < e)
    (small : (∑' i, u i) ≤ e^2) (hv : ∀ i, 0 ≤ v i)
    (test : ∀ i, e * v i ≤ u i + e^2 * f (diag i)) :
    Summable v ∧ (∑' i, v i) ≤ e * (1 + ∑' p, f p) := by
  have inj : Function.Injective diag := by
    intro i j eq
    simpa [diag] using congrArg Prod.fst eq
  have sub : Summable (fun i => f (diag i)) := hf'.comp_injective inj
  have le : (∑' i, f (diag i)) ≤ ∑' p, f p :=
    sub.tsum_le_tsum_of_inj diag inj (fun p _ => hf p) (fun _ => le_rfl) hf'
  have top : Summable (fun i => u i + e^2 * f (diag i)) := hu.add (sub.mul_left (e^2))
  have low : Summable (fun i => e * v i) :=
    Summable.of_nonneg_of_le (fun i => mul_nonneg he.le (hv i)) test top
  constructor
  · simpa only [← mul_assoc, inv_mul_cancel₀ he.ne', one_mul] using low.mul_left (e⁻¹)
  have m := low.tsum_le_tsum test top
  rw [tsum_mul_left, hu.tsum_add (sub.mul_left (e^2)),tsum_mul_left] at m
  apply le_of_mul_le_mul_left _ he
  exact m.trans ((add_le_add small (mul_le_mul_of_nonneg_left le (sq_nonneg e))).trans
    (le_of_eq (by ring)))

#print axioms overall

/-- A separated four-point sum controls the non-vacuum part of the periodic
trace. No bound on a zero-separation product is used. -/
theorem thermal {M : Spectrum} {s t g : ℕ} (hs : 0 < s) (room : 2*t+g ≤ s)
    (B : Pair → ℂ) {e : ℝ} (he : 0 < e) (small : M.tail s ≤ e^2)
    (sum : Summable (four M s t g B)) :
    Summable (rest M s t B) ∧
    (∑' i, rest M s t B i) ≤ e * (1 + ∑' p, four M s t g B p) := by
  refine overall (f:=four M s t g B) (v:=rest M s t B)
    (fun p => fourPos p) (M.ratioSum hs) sum he small ?_ (fun i => diagonal room B i e)
  exact fun i => mul_nonneg (pow_nonneg (M.ratioPos i) _) (norm_nonneg _)

#print axioms tail
#print axioms fourPos
#print axioms diagonal
#print axioms thermal
end YMSameBox
