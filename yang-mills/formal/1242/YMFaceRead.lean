import YMFaceData
import YMOneFace
import YMReferenceLink

open MeasureTheory Function Finset YMRotations Metric YMLiftCost
open scoped Quaternion
noncomputable section
namespace YMFaceRead
local instance : MeasurableSpace Q := borel Q
local instance : BorelSpace Q := ⟨rfl⟩
local instance : CompactSpace Q := isCompact_iff_compactSpace.mp (isCompact_sphere _ _)

local notation "H" => YMHaar.normalized Q

theorem meanZeroTilt (φ : Q → ℝ) : YMOneFace.mean φ 0 = ∫ q, φ q ∂H := by
  unfold YMOneFace.mean
  simp only [zero_mul]
  rw [YMLaw.integral_law _ (fun _ => 0) continuous_const]
  simp

theorem four (φ : Q → ℝ) (hφ : Continuous φ) (a b c d : Q) :
    (∫ u, φ (u*b*c⁻¹*d⁻¹) ∂H) = (∫ q, φ q ∂H) ∧
    (∫ u, φ (a*u*c⁻¹*d⁻¹) ∂H) = (∫ q, φ q ∂H) ∧
    (∫ u, φ (a*b*u⁻¹*d⁻¹) ∂H) = (∫ q, φ q ∂H) ∧
    (∫ u, φ (a*b*c⁻¹*u⁻¹) ∂H) = (∫ q, φ q ∂H) := by
  simpa only [meanZeroTilt] using YMOneFace.four φ hφ 0 a b c d

variable {L P : Type} [DecidableEq L] (S : P → Square L)
  (φ : P → Q → ℝ) (hφ : ∀ i, Continuous (φ i))

def read (i : P) (U : L → Q) :=
  φ i (U (S i).a * U (S i).b * (U (S i).c)⁻¹ * (U (S i).d)⁻¹)

omit [DecidableEq L] in
theorem continuousRead (h : ∀ i, Continuous (φ i)) (i : P) : Continuous (read S φ i) :=
  (h i).comp (YMAction.continuous_plaquette _ _ _ _)

theorem blind (i : P) (j : L) (hj : j ∉ edges (S i)) (U : L → Q) (u : Q) :
    read S φ i (update U j u) = read S φ i U := by
  simp only [edges,mem_insert,mem_singleton,not_or] at hj
  simp only [read,update_of_ne (Ne.symm hj.1),update_of_ne (Ne.symm hj.2.1),
    update_of_ne (Ne.symm hj.2.2.1),update_of_ne (Ne.symm hj.2.2.2)]

include hφ in
theorem average (i : P) (j : L) (hj : j ∈ edges (S i)) (U : L → Q) :
    (∫ u, read S φ i (update U j u) ∂H) = ∫ q, φ i q ∂H := by
  obtain ⟨ab,ac,ad,bc,bd,cd⟩ := (S i).diff
  obtain ⟨ha,hb,hc,hd⟩ := four (φ i) (hφ i)
    (U (S i).a) (U (S i).b) (U (S i).c) (U (S i).d)
  simp only [edges,mem_insert,mem_singleton] at hj
  rcases hj with rfl|rfl|rfl|rfl
  · simpa only [read,update_self,update_of_ne ab.symm,update_of_ne ac.symm,
      update_of_ne ad.symm] using ha
  · simpa only [read,update_self,update_of_ne ab,update_of_ne bc.symm,
      update_of_ne bd.symm] using hb
  · simpa only [read,update_self,update_of_ne ac,update_of_ne bc,
      update_of_ne cd.symm] using hc
  · simpa only [read,update_self,update_of_ne ad,update_of_ne bd,
      update_of_ne cd] using hd

def data (h : ∀ i, Continuous (φ i)) : YMFaceData.Data S where
  val i U := read S φ i U - ∫ q, φ i q ∂H
  cont i := (continuousRead S φ h i).sub continuous_const
  blind i j hj U u := by rw [blind S φ i j hj U u]
  zero i j hj U := by
    have hi : Integrable (fun v => read S φ i (update U j v)) H :=
      YMReference.ic _ ((continuousRead S φ h i).comp (continuous_const.update j continuous_id))
    rw [integral_sub hi (integrable_const _),average S φ h i j hj,
      integral_const,probReal_univ,one_smul,sub_self]

variable [Fintype P]
local notation "A₀" => (fun p => Square.a (S p))
local notation "B₀" => (fun p => Square.b (S p))
local notation "C₀" => (fun p => Square.c (S p))
local notation "D₀" => (fun p => Square.d (S p))

def raw (U : L → Q) := ∑ i, read S φ i U

omit [DecidableEq L] in
theorem continuousRaw (h : ∀ i, Continuous (φ i)) : Continuous (raw S φ) :=
  continuous_finsetSum _ fun i _ => continuousRead S φ h i

theorem totalEq (h : ∀ i, Continuous (φ i)) (U : L → Q) :
    YMFaceData.total S (data S φ h) U = raw S φ U - ∑ i, ∫ q, φ i q ∂H := by
  simp only [YMFaceData.total,data,raw,sum_sub_distrib]

theorem residual (h : ∀ i, Continuous (φ i)) (β : ℝ) (j : L) :
    r A₀ B₀ C₀ D₀ β j (YMFaceData.total S (data S φ h)) =
      r A₀ B₀ C₀ D₀ β j (raw S φ) := by
  funext U
  let K := YMColumn.link A₀ B₀ C₀ D₀ (coord 0) β j U
  letI : IsProbabilityMeasure K := YMMeasure.probability H
    (fun v => score A₀ B₀ C₀ D₀ β (update U j v))
    ((score_cont A₀ B₀ C₀ D₀ β).comp (continuous_const.update j continuous_id))
  have hi : Integrable (fun v => raw S φ (update U j v)) K :=
    YMReference.ic K ((continuousRaw S φ h).comp (continuous_const.update j continuous_id))
  simp only [r,predict,totalEq]
  erw [integral_sub hi (integrable_const _), integral_const,probReal_univ,one_smul]
  ring

theorem energyEq [Fintype L] (h : ∀ i, Continuous (φ i)) (β : ℝ) (j : L) :
    energy A₀ B₀ C₀ D₀ β j (YMFaceData.total S (data S φ h)) =
      energy A₀ B₀ C₀ D₀ β j (raw S φ) := by
  unfold energy
  rw [residual S φ h]

#print axioms meanZeroTilt
#print axioms four
#print axioms continuousRead
#print axioms blind
#print axioms average
#print axioms data
#print axioms continuousRaw
#print axioms totalEq
#print axioms residual
#print axioms energyEq
end YMFaceRead
