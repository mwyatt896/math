import YMCutoffChart
import YMNonlinear

/-! Periodic versions of §§1227–1229 using local lifting. All generators here are
sums of single-link heat-bath residuals. The physical transfer is separate. -/
open MeasureTheory YMRotations YMLiftCost Finset
noncomputable section
namespace YMCutoff
open YMReferenceLattice YMSpanEnergy YMFiniteLattice
local instance : MeasurableSpace Q := borel Q
local instance : BorelSpace Q := ⟨rfl⟩
local instance : CompactSpace Q := isCompact_iff_compactSpace.mp (isCompact_sphere _ _)

variable {l : ℕ+} (hl : 4 ≤ l.val)
include hl

def Star (p : Face l) := {q : Face l // ∃ j, j ∈ support p ∧ j ∈ support q}

theorem chartStar (p : Face l) :
    Geometry (fun q : Star p => sq hl q.val) (chart p.1) := by
  intro q
  exact ⟨location p.1 q.val.1, q.val.2.val.1, q.val.2.val.2, q.val.2.property.ne,
    localChart hl p q.val q.property⟩

theorem far : Separate (sq hl) := by
  intro p j hj
  let r : Star p := ⟨p,a p,selfMem p,selfMem p⟩
  obtain ⟨u,hu,hn,hsep⟩ := YMReferenceLattice.separate _ _ (chartStar hl p) r j hj
  refine ⟨u,hu,hn,?_⟩
  intro q hq hqu
  exact hsep ⟨q,u,hu,hqu⟩ hq hqu

theorem once (p q : Face l) (hne : q ≠ p) : (support p ∩ support q).card ≤ 1 := by
  by_cases h : ∃ j, j ∈ support p ∧ j ∈ support q
  · let r : Star p := ⟨p,a p,selfMem p,selfMem p⟩
    let t : Star p := ⟨q,h⟩
    have hi : Function.Injective (fun u : Star p => edges (sq hl u.val)) :=
      fun _ _ e => Subtype.ext (injective hl e)
    exact YMReferenceLattice.single _ _ (chartStar hl p) hi r t
      (fun he => hne (congrArg Subtype.val he))
  · have he : support p ∩ support q = ∅ :=
      eq_empty_iff_forall_notMem.mpr (fun j hj => h ⟨j,mem_inter.mp hj⟩)
    rw [he,card_empty]
    decide

theorem six (j : Link l) :
    (univ.filter fun p : Face l => j ∈ support p).card ≤ 6 := by
  let T : Finset (Face l) := univ.filter fun p => j ∈ support p
  by_cases h : T.Nonempty
  · obtain ⟨p,hp⟩ := h
    let S := fun q : T => sq hl q.val
    have hg : Geometry S (chart p.1) := by
      intro q
      exact ⟨location p.1 q.val.1, q.val.2.val.1, q.val.2.val.2, q.val.2.property.ne,
        localChart hl p q.val ⟨j,(mem_filter.mp hp).2,(mem_filter.mp q.property).2⟩⟩
    have hi : Function.Injective (fun q : T => edges (S q)) :=
      fun _ _ e => Subtype.ext (injective hl e)
    have hh := YMReferenceLattice.degree S _ hg hi j
    have eq : (univ.filter fun q : T => j ∈ edges (S q)) = univ :=
      filter_true_of_mem (fun q _ => (mem_filter.mp q.property).2)
    rw [eq, card_univ, Fintype.card_coe] at hh
    exact hh
  · change T.card ≤ 6
    rw [not_nonempty_iff_eq_empty.mp h,card_empty]
    decide

variable (β : ℝ)

theorem smallCoupling (small : |β| < Real.log (6/5) / 2)
    (f : (Link l → Q) → ℝ) (hf : Continuous f) :
    (6*Real.exp (-2*|β|)-5) * YMTensor.variance (μ a b c d β) f ≤
      D (sq hl) β f :=
  YMGlobalWilson.poincare a b c d β (fun p => (sq hl p).diff)
    (once hl) (six hl) small f hf

theorem allBeta (F : YMFaceData.Data (sq hl)) :
    D (sq hl) β (YMFaceData.total (sq hl) F) ≤
      K β * R (sq hl) β (YMFaceData.total (sq hl) F) :=
  YMFaceData.viaPairing _ β F (six hl)
    (YMFaceData.aggPair _ β F (injective hl) (far hl))
    (YMFaceData.schur96 _ β F (six hl)) (YMFaceUpper.totalUpper _ β F (six hl))

theorem nonlinear (φ : Face l → Q → ℝ) (hc : ∀ i, Continuous (φ i)) :
    D (sq hl) β (YMFaceRead.raw (sq hl) φ) ≤
      K β * R (sq hl) β (YMFaceRead.raw (sq hl) φ) := by
  have h := allBeta hl β (YMFaceRead.data (sq hl) φ hc)
  unfold D R gen at *
  simp_rw [YMFaceRead.energyEq _ φ hc β, YMFaceRead.residual _ φ hc β] at h
  exact h

section Conditional
variable {L P : Type} [DecidableEq L] [Fintype L] [Fintype P]
variable (S : P → Square L)
local notation "A₀" => (fun p => Square.a (S p))
local notation "B₀" => (fun p => Square.b (S p))
local notation "C₀" => (fun p => Square.c (S p))
local notation "D₀" => (fun p => Square.d (S p))
variable (deg : ∀ j, (univ.filter fun p => j ∈ edges (S p)).card ≤ 6)
    (inj : Function.Injective (fun p => edges (S p))) (sep : Separate S)
include deg inj sep
omit hl
theorem reduceByLocal (c : ℝ) (hc : 0 ≤ c)
    (res : ∀ g, Continuous g → invisible S β g → D S β g ≤ c * R S β g)
    (f : (L → Q) → ℝ) (hf : Continuous f) :
    D S β f ≤ loss β c * R S β f := by
  obtain ⟨v,hz,huv⟩ := residual S β deg inj sep f hf
  let u := loops S v
  have hu : Continuous u := loopsContinuous S v
  exact combine β (u := D S β u) (w := D S β (f-u)) (t := R S β u) (s := R S β (f-u))
    hc (YMTriangularSplit.energySplit A₀ B₀ C₀ D₀ β f u hf hu)
    (res _ (hf.sub hu) hz)
    (YMTriangularSplit.generatorSplit A₀ B₀ C₀ D₀ β f u hf hu)
    (spanUpper S β deg v) huv

theorem residualByLocal (c : ℝ) (hc : 0 ≤ c)
    (res : ∀ g, Continuous g → invisible S β g → D S β g ≤ c * R S β g)
    (f : (L → Q) → ℝ) (hf : Continuous f) :
    (1 / loss β c) * YMTensor.variance (μ A₀ B₀ C₀ D₀ β) f ≤ D S β f := by
  refine YMTriangularRange.poincare A₀ B₀ C₀ D₀ β (one_div_pos.mpr (loss_pos β hc)) ?_ f hf
  intro g hg
  rw [div_mul_eq_mul_div, one_mul, div_le_iff₀ (loss_pos β hc), mul_comm]
  exact reduceByLocal β S deg inj sep c hc res g hg


end Conditional

theorem fromResidual (C : ℝ) (hc : 0 ≤ C)
    (res : ∀ g, Continuous g → invisible (sq hl) β g →
      D (sq hl) β g ≤ C * R (sq hl) β g)
    (f : (Link l → Q) → ℝ) (hf : Continuous f) :
    (1 / loss β C) * YMTensor.variance (μ a b c d β) f ≤ D (sq hl) β f :=
  residualByLocal β (sq hl) (six hl) (injective hl) (far hl) C hc res f hf

#print axioms reduceByLocal
#print axioms residualByLocal
#print axioms chartStar
#print axioms far
#print axioms once
#print axioms six
#print axioms smallCoupling
#print axioms allBeta
#print axioms nonlinear
#print axioms fromResidual
end YMCutoff
