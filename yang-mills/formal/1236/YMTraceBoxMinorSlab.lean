import YMTraceBoxMinorLog
import Mathlib.Tactic.IntervalCases

open MeasureTheory YMBoxPilot
noncomputable section
namespace YMTraceBox.Minors

/-- Two, four and eight half-slabs closed with periodic boundary conditions.
The values u,v,w are logs, so all three integrals must be positive. -/
structure Slab (u v w : ℝ) where
  X : Type
  [top : TopologicalSpace X]
  [compact : CompactSpace X]
  [meas : MeasurableSpace X]
  [borel : BorelSpace X]
  [count : SecondCountableTopology X]
  [sep : T2Space X]
  μ : Measure X
  [prob : IsProbabilityMeasure μ]
  K : X × X → ℝ
  cont : Continuous K
  first : Real.exp u = diag μ (sqK μ K)
  second : Real.exp v = diag μ (sqK μ (sqK μ K))
  third : Real.exp w = diag μ (sqK μ (sqK μ (sqK μ K)))

theorem slabBounds {u v w : ℝ} (d : Slab u v w) :
    0 ≤ 2*u-v ∧ (2*u-v ≤ 1/4 → 2*v-w ≤ 4*(2*u-v)^2) := by
  obtain ⟨X, μ, K, cont, a, b, c⟩ := d
  simpa only [Real.log_exp] using halfSlab μ cont (Real.exp_pos u) (Real.exp_pos v)
    (Real.exp_pos w) a b c

/-- Spatial and temporal lengths can be indexed in units of a fixed even
number of lattice steps. No spectral decomposition enters this version. -/
structure SlabLaw where
  m : ℕ
  Z : ℕ → ℕ → ℕ → ℕ → ℝ
  certify : ∀ t x y z, m ≤ t → m ≤ x → m ≤ y → m ≤ z →
    Nonempty (Slab (Z t x y z) (Z (t*2) x y z) (Z (t*2*2) x y z))
  cycle : ∀ t x y z, m ≤ t → m ≤ x → m ≤ y → m ≤ z →
    Z t x y z = Z x y z t
  swap : ∀ t x y z, m ≤ t → m ≤ x → m ≤ y → m ≤ z →
    Z t x y z = Z x t y z

namespace SlabLaw
variable (L : SlabLaw)

theorem positive {t x y z : ℕ} (ht : L.m ≤ t) (hx : L.m ≤ x) (hy : L.m ≤ y) (hz : L.m ≤ z) :
    0 ≤ 2 * L.Z t x y z - L.Z x y z (t*2) := by
  rw [← L.cycle (t*2) x y z (by omega) hx hy hz]
  exact (slabBounds (L.certify _ _ _ _ ht hx hy hz).some).1

theorem transverse {t x y z : ℕ} (ht : L.m ≤ t) (hx : L.m ≤ x) (hy : L.m ≤ y) (hz : L.m ≤ z) :
    0 ≤ 2 * L.Z t x y z - L.Z t y z (x*2) := by
  rw [L.swap _ _ _ _ ht hx hy hz]
  exact L.positive hx ht hy hz


theorem consecutive {t x y z : ℕ} (ht : L.m ≤ t) (hx : L.m ≤ x) (hy : L.m ≤ y) (hz : L.m ≤ z) :
    0 ≤ 2 * L.Z t x y z - L.Z (t*2) x y z ∧
    (2 * L.Z t x y z - L.Z (t*2) x y z ≤ 1/4 →
      2 * L.Z (t*2) x y z - L.Z x y z (t*2*2) ≤
      4 * (2 * L.Z t x y z - L.Z (t*2) x y z)^2) := by
  rw [← L.cycle (t*2*2) x y z (by omega) hx hy hz]
  exact slabBounds (L.certify _ _ _ _ ht hx hy hz).some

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


theorem scaledSide {n : ℕ} (hn : L.m ≤ n) (j : ℕ) : L.m ≤ n*2^j := by
  exact hn.trans (Nat.le_mul_of_pos_right _ (by positivity))

theorem deltaBound {n : ℕ} (hn : L.m ≤ n) (small : delta (L.box n) ≤ 1/1120) (k : ℕ) :
    560 * delta (L.box (n*2^k)) ≤ (1/2:ℝ)^(2^k : ℕ) := by
  refine propagate (fun i => L.box (n*2^i)) (fun i => L.side (n*2^i)) ?_ ?_ k
  · intro j
    rw [pow_succ, ← mul_assoc]
    exact L.step (L.scaledSide hn j)
  · simpa using small


#print axioms slabBounds
#print axioms positive
#print axioms transverse
#print axioms consecutive
#print axioms step
#print axioms scaledSide
#print axioms deltaBound
end SlabLaw
end YMTraceBox.Minors

