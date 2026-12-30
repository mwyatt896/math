import Pair1272
import WyattWordSmear
set_option autoImplicit false
noncomputable section
open YangMills YangMills.Wilson YangMills.Wilson.ObservablePhases MeasureTheory Filter
open WyattYM.Scale WyattColor.Erasure
open scoped Topology RealInnerProductSpace
namespace WyattYM.Selection
variable {g : GaugeGroup} (A : Selection g)

theorem point1284 (w : SeparatedWord A.C) {ε : ℝ} (he : 0 < ε)
    {U : Set (Points w.val.length)}
    (hu : U ∈ 𝓝 (WithLp.toLp 2 (fun i : Fin w.val.length => (w.val.get i).1) :
      Points w.val.length)) :
    let tags := A.T.project ∘ (fun i : Fin w.val.length => (w.val.get i).2)
    ∃ (t : SeparatedTest w.val.length) (u : ℂ), normalized t ∧ tsupport t ⊆ U ∧
      A.Probe (fun N p => A.C.smear N p (A.lift ∘ tags) t) u ∧
      ‖u - read A.T none w.val‖ < ε := by
  intro tags
  have cf := (A.limit.reconstruction.smooth none tags).continuousOn
  obtain ⟨t,ht,hs,close⟩ := smearNear cf (A.wordSeparated w) he hu
  exact ⟨t,_,ht,hs,Probe.field tags t,close⟩

variable (N j : ℕ)
structure Reflected1284 (W : A.Links1262 N j) (O R : Field A N j) : Prop where
  fix : ∀ f : Field A N j, AEStronglyMeasurable[record g W] f (law A N j) →
      ⟪f,R⟫ = ⟪f,O⟫
  split : ⟪O - A.predict1262 N j W O,R⟫ = 0

theorem wall1284 {W : A.Links1262 N j} {O R : Field A N j}
    (h : A.Reflected1284 N j W O R) :
    ⟪O,R⟫ = ‖A.predict1262 N j W O‖^2 := by
  have e := h.split
  rw [inner_sub_left,sub_eq_zero] at e
  exact e.trans ((h.fix _ (aestronglyMeasurable_condExpL2 (𝕜:=ℝ)
    (ambient (g:=g) W) O)).trans (A.predictionOverlap N j W O))

#print axioms point1284
#print axioms wall1284

/-- Two reflected readings at the same cutoff, using one input O. -/
def twoCuts1284 (D : A.Stream1272) (n : ℕ) (X Y : ℂ) (e : ℝ) : Prop :=
  ∃ (W₀ : A.Links1262 N j) (R₁ R₀ : Field A N j),
    let O := D.O n N j
    A.Reflected1284 N j (D.W n N j) O R₁ ∧
    A.Reflected1284 N j W₀ O R₀ ∧
    D.L n N j = A.predict1262 N j W₀ O ∧
    ⟪O,R₁⟫ ≤ X.re + e ∧ Y.re ≤ ⟪O,R₀⟫ + e

theorem assemble1284 {D : A.Stream1272} {S : A.Family} {v : ∀ x, A.space x} {q : ℝ}
    (h : ∀ n : ℕ, 1 ≤ n → ∀ e : ℝ, 0 < e → ∃ X Y a b, A.Probe X a ∧ A.Probe Y b ∧
      a.re ≤ A.avg1272 S v (2*n) + e ∧ A.avg1272 S v (2*n+2) ≤ b.re + e ∧
      ∀ i : ℕ, ∃ j, i ≤ j ∧ ∀ k : ℕ, ∃ N, k ≤ N ∧
        A.twoCuts1284 N j D n (X N (A.order j)) (Y N (A.order j)) e ∧
        let y := A.predict1262 N j (D.W n N j) (D.O n N j)
        ‖D.L n N j‖^2 + (1-q^2)*‖y‖^2 ≤
          A.credit1262 N j (D.trial n N j) y (D.order n N j) + e) :
    A.FinitePair1272 D S v q := by
  intro n hn e he
  obtain ⟨X,Y,a,b,hx,hy,ha,hb,hcut⟩ := h n hn e he
  refine ⟨X,Y,a,b,hx,hy,ha,hb,?_⟩
  intro i
  obtain ⟨j,hj,row⟩ := hcut i
  refine ⟨j,hj,?_⟩
  intro k
  obtain ⟨N,hN,⟨W₀,R₁,R₀,h₁,h₀,hl,t₁,t₀⟩,m⟩ := row k
  refine ⟨N,hN,?_,?_,m⟩
  · rw [← A.wall1284 N j h₁]
    exact t₁
  · rw [hl,← A.wall1284 N j h₀]
    exact t₀

#print axioms assemble1284

open scoped InnerProductSpace in
theorem centered1284 {S : A.Family} (hs : ∀ x, (S x).IsPositive)
    (w : ∀ x, A.space x) (x : A.T.Character) (d : ℕ) :
    let z := w x - S x (w x)
    let M := fun k : ℕ => ⟪(S x ^ k) (w x),w x⟫_ℂ
    ⟪(S x ^ d) z,z⟫_ℂ = M d - 2 * M (d+1) + M (d+2) := by
  dsimp only
  have h (y : A.space x) : ⟪y,S x (w x)⟫_ℂ = ⟪S x y,w x⟫_ℂ :=
    ((hs x).isSymmetric y (w x)).symm
  have f (k : ℕ) : (S x ^ k) (S x (w x)) = (S x ^ (k+1)) (w x) := by
    rw [pow_succ]; rfl
  have t (k : ℕ) : S x ((S x ^ k) (w x)) = (S x ^ (k+1)) (w x) := by
    rw [pow_succ']; rfl
  rw [map_sub,f d,inner_sub_left,inner_sub_right,inner_sub_right,h,h,t d,t (d+1)]
  ring

theorem difference1284 {X Y Z a b c} (hx : A.Probe X a) (hy : A.Probe Y b) (hz : A.Probe Z c) :
    A.Probe (fun N p => X N p - 2 * Y N p + Z N p) (a - 2 * b + c) := by
  simpa only [neg_mul, sub_eq_add_neg] using
    (Probe.add (Probe.add hx (Probe.mul (-2) hy)) hz)

#print axioms centered1284
#print axioms difference1284
end WyattYM.Selection

