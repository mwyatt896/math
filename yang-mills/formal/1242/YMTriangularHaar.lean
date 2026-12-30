import YMOrbit
import YMRadial
import YMTransport
import YMWitness

open MeasureTheory YMRotations YMTransport YMFlip
noncomputable section
namespace YMTriangularHaar
local instance : MeasurableSpace Q := borel Q
local instance : BorelSpace Q := ⟨rfl⟩
local instance : CompactSpace Q := isCompact_iff_compactSpace.mp (isCompact_sphere _ _)
local instance : CompactSpace SU := YMTransport.onto.compactSpace YMTransport.cont
local instance : IsTopologicalGroup SU where
  continuous_mul := by
    apply Continuous.subtype_mk
    exact (continuous_subtype_val.comp continuous_fst).mul (continuous_subtype_val.comp continuous_snd)
  continuous_inv := by
    apply Continuous.subtype_mk
    exact continuous_subtype_val.star
local instance : MeasurableSpace SU := borel SU
local instance : BorelSpace SU := ⟨rfl⟩

def τ (A : SU) : ℝ := (A.val.trace / 2).re

def matrixMoment (t : ℝ) (k : ℕ) :=
  ∫ A, τ A ^ k * Real.exp (t * τ A) ∂YMHaar.normalized SU

def normalized (t : ℝ) (k : ℕ) := matrixMoment t k / matrixMoment t 0

theorem halfTrace (q : Q) : τ (YMTransport.lift q) = coord 0 q := by
  change ((YMSpin.spin q).trace / 2).re = _
  rw [YMSpin.halfTrace, Complex.ofReal_re]

theorem matrixLaw (f : ℝ → ℝ) :
    (∫ A, f (τ A) ∂YMHaar.normalized SU) = ∫ q, f (coord 0 q) ∂YMOrbit.μ := by
  have emb : MeasurableEmbedding YMTransport.lift :=
    YMTransport.iso.toHomeomorph.toMeasurableEquiv.measurableEmbedding
  rw [← YMTransport.transport.integral_comp emb (fun A => f (τ A))]
  simp_rw [halfTrace]

variable (law : ∀ f : ℝ → ℝ, Continuous f →
    (∫ q, f (coord 0 q) ∂YMOrbit.μ) * YMRadial.moment 0 0 =
      ∫ x in (-1:ℝ)..1, f x * Real.sqrt (1-x^2))
include law

theorem reduce (t : ℝ) (k : ℕ) :
    matrixMoment t k * YMRadial.moment 0 0 = YMRadial.moment t k := by
  unfold matrixMoment
  rw [matrixLaw (fun x => x ^ k * Real.exp (t * x))]
  exact law (fun x => x ^ k * Real.exp (t * x)) (by fun_prop)

theorem massPos (t : ℝ) : 0 < matrixMoment t 0 := by
  apply pos_of_mul_pos_left _ (YMRadial.mass_pos 0).le
  rw [reduce law]
  exact YMRadial.mass_pos _

theorem normalize (t : ℝ) (k : ℕ) :
    normalized t k = YMRadial.normalized t k := by
  unfold normalized YMRadial.normalized
  rw [← reduce law t k, ← reduce law t 0,
    mul_div_mul_right _ _ (YMRadial.mass_pos 0).ne']

theorem valid (t : ℝ) : YMMoment.Valid t (normalized t) := by
  rw [show normalized t = YMRadial.normalized t from funext (normalize law t)]
  exact YMRadial.valid t

theorem joint :
    let m := fun s : Int => normalized (0.447 * (s : ℝ))
    let response := (neighbors.map fun e =>
      |m (score (fun _ => 1) e) 1 / 2 - m (score flip e) 1 / 2|).sum
    1.20119 < response ∧ response < 1.20120 := by
  intro m
  apply YMWitness.joint m
  · unfold m
    norm_num
    exact valid law _
  · unfold m
    norm_num
    exact valid law _

#print axioms halfTrace
#print axioms matrixLaw
#print axioms reduce
#print axioms massPos
#print axioms normalize
#print axioms valid
#print axioms joint
end YMTriangularHaar
