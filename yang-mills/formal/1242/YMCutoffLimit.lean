import YMCutoffLaw
import Mathlib.Data.ZMod.ValMinAbs

/-! Periodic SU(2) Wilson moments and ordered limits. The inserted functions, weights and
suitability predicates are free, so one can retain the existing cutoff normalization and test
functions. Existence of a limit in either description is a hypothesis. -/
open MeasureTheory YMRotations YMTransport Filter
open scoped Topology
noncomputable section
namespace YMCutoff
local instance : MeasurableSpace Q := borel Q
local instance : BorelSpace Q := ⟨rfl⟩
local instance : MeasurableSpace SU := borel SU
local instance : BorelSpace SU := ⟨rfl⟩

abbrev Site (l : ℕ+) := Fin 4 → ZMod l.val
abbrev Link (l : ℕ+) := Site l × Fin 4
abbrev Directions := {p : Fin 4 × Fin 4 // p.1 < p.2}
abbrev Face (l : ℕ+) := Site l × Directions

def a {l : ℕ+} (p : Face l) : Link l := (p.1,p.2.val.1)
def b {l : ℕ+} (p : Face l) : Link l := (p.1 + Pi.single p.2.val.1 1,p.2.val.2)
def c {l : ℕ+} (p : Face l) : Link l := (p.1 + Pi.single p.2.val.2 1,p.2.val.1)
def d {l : ℕ+} (p : Face l) : Link l := (p.1,p.2.val.2)

theorem faceCount (l : ℕ+) : Fintype.card (Face l) = 6 * l.val ^ 4 := by
  have hd : Fintype.card Directions = 6 := by decide
  simp [Face, Site, Fintype.card_prod, hd, ZMod.card, mul_comm]

theorem periodicAction (l : ℕ+) (β : ℝ) (U : Link l → Q) :
    -β * energy a b c d (config U) =
      -β * (6 * (l.val : ℝ)^4) + YMLiftCost.score a b c d β U := by
  rw [action, faceCount]
  push_cast
  rfl

variable (period denominator : ℕ → ℕ+) (β : ℕ → ℕ → ℝ)
    (haar : Measure SU) [IsProbabilityMeasure haar] [Measure.IsHaarMeasure haar]
    {n : ℕ}

variable (obs : ∀ N p : ℕ, Fin n → Site (period p * denominator N) → (Link (period p * denominator N) → SU) → ℂ)
    (weight : ∀ N p : ℕ, (Fin n → Site (period p * denominator N)) → ℂ)

def matrixSmear (N p : ℕ) :=
  ((((denominator N).val : ℝ)⁻¹ : ℝ) : ℂ) ^ (4*n) *
    ∑ x : Fin n → Site (period p * denominator N), weight N p x *
      ∫ V, ∏ i, obs N p i (x i) V ∂matrixLaw a b c d (β N p) haar

def quaternionSmear (N p : ℕ) :=
  ((((denominator N).val : ℝ)⁻¹ : ℝ) : ℂ) ^ (4*n) *
    ∑ x : Fin n → Site (period p * denominator N), weight N p x *
      ∫ U, ∏ i, obs N p i (x i) (config U) ∂YMLiftCost.μ a b c d (β N p)

theorem smear (N p : ℕ) :
    quaternionSmear period denominator β obs weight N p =
    matrixSmear period denominator β haar obs weight N p := by
  unfold quaternionSmear matrixSmear
  congr 1
  apply Finset.sum_congr rfl
  intro x _
  congr 1
  exact finiteMoment a b c d (β N p) haar (fun i V => obs N p i (x i) V)

def Ordered (order : ℕ → ℕ) (suitable : ℕ → Prop) (S : ℕ → ℕ → ℂ) (z : ℂ) : Prop :=
  (∀ᶠ k : ℕ in atTop, suitable (order k)) ∧ ∃ row : ℕ → ℂ,
    (∀ p, suitable p → Tendsto (fun N => S N p) atTop (𝓝 (row p))) ∧
    Tendsto (fun k => row (order k)) atTop (𝓝 z)

theorem sameHierarchy (order : ℕ → ℕ) (suitable : ℕ → Prop) (z : ℂ) :
    Ordered order suitable (matrixSmear period denominator β haar obs weight) z ↔
    Ordered order suitable (quaternionSmear period denominator β obs weight) z := by
  have e := funext (fun N => funext (smear period denominator β haar obs weight N))
  rw [e]

/-- The mesh error may depend on the period. There is no diagonal or exchange of limits. -/
theorem orderedBound {order : ℕ → ℕ} {suitable : ℕ → Prop} {S : ℕ → ℕ → ℂ} {z : ℂ}
    (lim : Ordered order suitable S z) (B : ℝ)
    (volErr : ℕ → ℝ) (meshErr : ℕ → ℕ → ℝ)
    (hv : Tendsto (fun k => volErr (order k)) atTop (𝓝 0))
    (hm : ∀ p, suitable p → Tendsto (fun N => meshErr N p) atTop (𝓝 0))
    (h : ∀ᶠ k in atTop, ∀ᶠ N in atTop, ‖S N (order k)‖ ≤ B + volErr (order k) + meshErr N (order k)) :
    ‖z‖ ≤ B := by
  obtain ⟨hs,row,hr,hz⟩ := lim
  have he : ∀ᶠ k in atTop, ‖row (order k)‖ ≤ B + volErr (order k) := by
    filter_upwards [hs,h] with k hk hf
    simpa only [add_zero] using le_of_tendsto_of_tendsto
      (hr (order k) hk).norm (tendsto_const_nhds.add (hm (order k) hk)) hf
  simpa only [add_zero] using le_of_tendsto_of_tendsto hz.norm (tendsto_const_nhds.add hv) he

theorem continuumBound {order : ℕ → ℕ} {suitable : ℕ → Prop} {z : ℂ}
    (lim : Ordered order suitable (matrixSmear period denominator β haar obs weight) z)
    (B : ℝ) (volErr : ℕ → ℝ) (meshErr : ℕ → ℕ → ℝ)
    (hv : Tendsto (fun k => volErr (order k)) atTop (𝓝 0))
    (hm : ∀ p, suitable p → Tendsto (fun N => meshErr N p) atTop (𝓝 0))
    (h : ∀ᶠ k in atTop, ∀ᶠ N in atTop,
      ‖quaternionSmear period denominator β obs weight N (order k)‖ ≤
        B + volErr (order k) + meshErr N (order k)) : ‖z‖ ≤ B :=
  orderedBound ((sameHierarchy period denominator β haar obs weight order suitable z).mp lim)
    B volErr meshErr hv hm h

#print axioms faceCount
#print axioms periodicAction
#print axioms smear
#print axioms sameHierarchy
#print axioms orderedBound
#print axioms continuumBound
end YMCutoff
