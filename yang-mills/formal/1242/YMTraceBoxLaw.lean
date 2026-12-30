import YMTraceBox
import Mathlib.Tactic.IntervalCases

/-! Four-dimensional rectangular transfer laws at a single fixed action. -/
noncomputable section
namespace YMTraceBox
open YMBoxPilot

/-- Z is the actual log partition function. We impose no constraints below
the minimum side m. The same spatial spectrum works for all time lengths. -/
structure Law where
  m : ℕ
  mpos : 0 < m
  Z : ℕ → ℕ → ℕ → ℕ → ℝ
  S : ℕ → ℕ → ℕ → Spectrum
  identify : ∀ t x y z, m ≤ t → m ≤ x → m ≤ y → m ≤ z →
    Z t x y z = Real.log ((S x y z).trace t)
  cycle : ∀ t x y z, m ≤ t → m ≤ x → m ≤ y → m ≤ z →
    Z t x y z = Z x y z t
  swap : ∀ t x y z, m ≤ t → m ≤ x → m ≤ y → m ≤ z →
    Z t x y z = Z x t y z

namespace Law
variable (L : Law)

/-- Directional log discrepancy on the indicated spatial torus. -/
theorem pair {t x y z : ℕ} (ht : L.m ≤ t) (hx : L.m ≤ x) (hy : L.m ≤ y) (hz : L.m ≤ z) :
    2 * L.Z t x y z - L.Z x y z (t*2) = (L.S x y z).cost t := by
  rw [← L.cycle (t*2) x y z (by omega) hx hy hz, L.identify _ _ _ _ ht hx hy hz,
    L.identify _ _ _ _ (by omega) hx hy hz]
  rfl

theorem positive {t x y z : ℕ} (ht : L.m ≤ t) (hx : L.m ≤ x) (hy : L.m ≤ y) (hz : L.m ≤ z) :
    0 ≤ 2 * L.Z t x y z - L.Z x y z (t*2) := by
  rw [L.pair ht hx hy hz]
  exact Spectrum.costPos _ (lt_of_lt_of_le L.mpos ht)

/-- Rotate the extra short side past a doubled direction. -/
theorem transverse {t x y z : ℕ} (ht : L.m ≤ t) (hx : L.m ≤ x) (hy : L.m ≤ y) (hz : L.m ≤ z) :
    0 ≤ 2 * L.Z t x y z - L.Z t y z (x*2) := by
  rw [L.swap _ _ _ _ ht hx hy hz]
  exact L.positive hx ht hy hz

/-- The same operator is used at t, 2t, and 4t. -/
theorem consecutive {t x y z : ℕ} (ht : L.m ≤ t) (hx : L.m ≤ x) (hy : L.m ≤ y) (hz : L.m ≤ z) :
    0 ≤ 2 * L.Z t x y z - L.Z (t*2) x y z ∧
    (2 * L.Z t x y z - L.Z (t*2) x y z ≤ 1/4 →
      2 * L.Z (t*2) x y z - L.Z x y z (t*2*2) ≤
      4 * (2 * L.Z t x y z - L.Z (t*2) x y z)^2) := by
  rw [L.pair (show L.m ≤ t*2 by omega) hx hy hz,
    L.cycle (t*2) x y z (by omega) hx hy hz, L.pair ht hx hy hz]
  have hp := lt_of_lt_of_le L.mpos ht
  exact ⟨Spectrum.costPos _ hp, fun h => (Spectrum.costSquare _ hp h).2⟩

/-- k long sides, with lengths 2t and t. -/
def box (t : ℕ) : ℕ → ℝ
  | 0 => L.Z t t t t
  | 1 => L.Z t t t (t*2)
  | 2 => L.Z t t (t*2) (t*2)
  | 3 => L.Z t (t*2) (t*2) (t*2)
  | _ => L.Z (t*2) (t*2) (t*2) (t*2)

/-- One side t, the others 2t or 4t. -/
def side (t : ℕ) : ℕ → ℝ
  | 0 => L.Z t (t*2) (t*2) (t*2)
  | 1 => L.Z t (t*2) (t*2) (t*2*2)
  | 2 => L.Z t (t*2) (t*2*2) (t*2*2)
  | _ => L.Z t (t*2*2) (t*2*2) (t*2*2)

theorem step {t : ℕ} (ht : L.m ≤ t) : Step (L.box t) (L.box (t*2)) (L.side t) := by
  have h2 : L.m ≤ t*2 := by omega
  have h4 : L.m ≤ t*2*2 := by omega
  have shortBoth (k : ℕ) (hk : k < 4) :
      0 ≤ short (L.box (t*2)) (L.side t) k ∧
      (short (L.box (t*2)) (L.side t) k ≤ 1/4 →
        defect (L.box (t*2)) k ≤ 4 * (short (L.box (t*2)) (L.side t) k)^2) := by
    interval_cases k
    · exact L.consecutive ht h2 h2 h2
    · exact L.consecutive ht h2 h2 h4
    · exact L.consecutive ht h2 h4 h4
    · exact L.consecutive ht h4 h4 h4
  refine ⟨?_, ?_, fun k h => (shortBoth k h).1, fun k h => (shortBoth k h).2, rfl, rfl⟩
  · intro k hk
    interval_cases k
    · exact L.positive ht ht ht ht
    · exact L.positive ht ht ht h2
    · exact L.positive ht ht h2 h2
    · exact L.positive ht h2 h2 h2
  · intro k hk
    interval_cases k
    · exact L.transverse ht h2 h2 h2
    · exact L.transverse ht h2 h2 h4
    · exact L.transverse ht h2 h4 h4

#print axioms pair
#print axioms positive
#print axioms transverse
#print axioms consecutive
#print axioms step
end Law
end YMTraceBox

