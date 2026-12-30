import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Analysis.SpecialFunctions.Log.Basic

/-! Conditional four-dimensional finite-size test inspired by §2 of the O(4)
spin-model preprint. All numbers are log partition functions at a fixed action.
No Wilson transfer or renormalization estimate is asserted by this file. -/
namespace YMBoxPilot

def defect (F : ℕ → ℝ) (k : ℕ) := 2 * F k - F (k+1)
def delta (F : ℕ → ℝ) := 16 * F 0 - F 4

theorem telescoping (F : ℕ → ℝ) : delta F =
    8 * defect F 0 + 4 * defect F 1 + 2 * defect F 2 + defect F 3 := by
  norm_num [defect, delta]
  ring

theorem seed (F : ℕ → ℝ) (hn : ∀ k < 4, 0 ≤ defect F k) :
    defect F 3 ≤ delta F := by
  rw [telescoping]
  linarith [hn 0 (by decide), hn 1 (by decide), hn 2 (by decide)]

/-- F k is log Z with k sides 4n and the remaining sides 2n.
G k has an undoubled final side n in place of one 2n side.
Only 0 ≤ k ≤ 3 is needed for G. -/
def short (F G : ℕ → ℝ) (k : ℕ) := 2 * G k - F k

theorem rectangle (F G : ℕ → ℝ) (k : ℕ) :
    short F G (k+1) = 2 * short F G k + defect F k - 2 * defect G k := by
  unfold short defect
  ring

/-- The assumptions are directional trace bounds on periodic rectangular
boxes. The last two equalities align the old and new scales. -/
structure Step (B F G : ℕ → ℝ) : Prop where
  previous : ∀ k < 4, 0 ≤ defect B k
  cross : ∀ k < 3, 0 ≤ defect G k
  pos : ∀ k < 4, 0 ≤ short F G k
  square : ∀ k < 4, short F G k ≤ 1/4 → defect F k ≤ 4 * (short F G k)^2
  cube : F 0 = B 4
  slice : G 0 = B 3

theorem grow {d u p v : ℝ} (a : ℝ) (hd : 0 ≤ d) (hs : d ≤ 1/1120)
    (_ha : 0 ≤ a) (ha' : a ≤ 9)
    (hu : 0 ≤ u) (bound : u ≤ a * d) (sq : u ≤ 1/4 → p ≤ 4 * u^2)
    (inc : v ≤ 2*u+p) : p ≤ 4*a^2*d^2 ∧ v ≤ (2*a+4*a^2/1120)*d := by
  have small : u ≤ 1/4 := by nlinarith
  have pg : p ≤ 4*a^2*d^2 := by
    have hw := sq small
    have hu2 := pow_le_pow_left₀ hu bound 2
    rw [mul_pow] at hu2
    linarith
  have mul := mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_right hs hd) (sq_nonneg a)
  exact ⟨pg, by nlinarith only [mul, inc, pg, bound]⟩

theorem fourDimensional {B F G : ℕ → ℝ} (h : Step B F G)
    (small : delta B ≤ 1/1120) : delta F ≤ 560 * (delta B)^2 := by
  let d := delta B
  have init : short F G 0 ≤ d := by
    unfold short
    rw [h.cube, h.slice]
    exact seed B h.previous
  have hd : 0 ≤ d := (h.pos 0 (by decide)).trans init
  have inc (k : ℕ) (hk : k < 3) : short F G (k+1) ≤ 2*short F G k + defect F k := by
    rw [rectangle]
    linarith [h.cross k hk]
  obtain ⟨p0,e1⟩ := grow 1 hd small (by norm_num) (by norm_num) (h.pos 0 (by decide))
    (by simpa using init) (h.square 0 (by decide)) (inc 0 (by decide))
  have b1 : short F G 1 ≤ 21/10*d := by linarith
  obtain ⟨p1,e2⟩ := grow (21/10) hd small (by norm_num) (by norm_num) (h.pos 1 (by decide))
    b1 (h.square 1 (by decide)) (inc 1 (by decide))
  have b2 : short F G 2 ≤ 43/10*d := by linarith
  obtain ⟨p2,e3⟩ := grow (43/10) hd small (by norm_num) (by norm_num) (h.pos 2 (by decide))
    b2 (h.square 2 (by decide)) (inc 2 (by decide))
  have b3 : short F G 3 ≤ 87/10*d := by linarith
  have p3 := (grow (87/10) hd small (by norm_num) (by norm_num) (h.pos 3 (by decide))
    b3 (h.square 3 (by decide)) (le_refl _)).1
  rw [telescoping]
  change _ ≤ 560 * d^2
  linarith only [p0,p1,p2,p3,sq_nonneg d]

theorem propagate (box : ℕ → ℕ → ℝ) (side : ℕ → ℕ → ℝ)
    (steps : ∀ j, Step (box j) (box (j+1)) (side j))
    (small : delta (box 0) ≤ 1/1120) (k : ℕ) :
    560 * delta (box k) ≤ (1/2:ℝ) ^ (2^k : ℕ) := by
  induction k with
  | zero => norm_num; linarith
  | succ k ih =>
    have hp : (1/2:ℝ) ^ (2^k : ℕ) ≤ 1/2 :=
      pow_le_of_le_one (by norm_num) (by norm_num) (by positivity)
    have hn : 0 ≤ delta (box k) :=
      ((steps k).previous 3 (by decide)).trans (seed _ (steps k).previous)
    have hd := fourDimensional (steps k) (by linarith)
    rw [pow_succ (2:ℕ) k, pow_mul]
    have z := pow_le_pow_left₀ (by positivity) ih 2
    linarith only [z, hd]

/-- a and b are normalized excited trace tails on lengths n and 2n.
Both b ≤ a and b ≤ a² are needed. The latter bounds the sum of squares
by the square of the sum. -/
noncomputable def traceDefect (a b : ℝ) := 2 * Real.log (1+a) - Real.log (1+b)

theorem control {a b : ℝ} (hb : 0 ≤ b) (hba : b ≤ a) :
    a / (1+a) ≤ traceDefect a b := by
  have ha : 0 ≤ a := hb.trans hba
  have hp : 0 < 1+a := by positivity
  have hl := Real.log_le_sub_one_of_pos (inv_pos.mpr hp)
  rw [Real.log_inv] at hl
  have hn := Real.log_le_log (by positivity : 0 < 1+b) (by linarith : 1+b ≤ 1+a)
  have he : a/(1+a) = 1 - (1+a)⁻¹ := by field_simp; ring
  rw [he]
  unfold traceDefect
  linarith

theorem traceSquare {a b c : ℝ} (hb : 0 ≤ b) (hba : b ≤ a) (hs : b ≤ a^2)
    (hc : 0 ≤ c) (small : traceDefect a b ≤ 1/4) :
    a ≤ 2 * traceDefect a b ∧ traceDefect b c ≤ 4 * (traceDefect a b)^2 := by
  have ha := hb.trans hba
  have h := (div_le_iff₀ (by positivity : 0 < 1 + a)).mp (control hb hba)
  have hx : a ≤ (4/3) * traceDefect a b := by
    nlinarith [mul_le_mul_of_nonneg_right small ha]
  have hp : 0 ≤ traceDefect a b := by linarith
  have hl := Real.log_le_sub_one_of_pos (by positivity : 0 < 1+b)
  have h0 := Real.log_nonneg (by linarith : 1 ≤ 1+c)
  have upper : traceDefect b c ≤ 2*b := by unfold traceDefect; linarith
  exact ⟨by linarith, by nlinarith [pow_le_pow_left₀ ha hx 2, sq_nonneg (traceDefect a b)]⟩

#print axioms control
#print axioms traceSquare
#print axioms telescoping
#print axioms seed
#print axioms rectangle
#print axioms grow
#print axioms fourDimensional
#print axioms propagate
end YMBoxPilot
