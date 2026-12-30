import Physical1284
import Sparse1284
set_option autoImplicit false
noncomputable section
open YangMills MeasureTheory Filter
open scoped Topology InnerProductSpace
namespace WyattYM.Selection
variable {g : GaugeGroup} (A : Selection g)

def stencil1296 {K : Type} [Ring K] (a : K) (x : ℕ → K) :=
  (x 2 - 2*x 3 + x 4) - a * (x 0 - 2*x 1 + x 2)

theorem affine1296 (a b c t : ℝ) (x : ℕ → ℝ) :
    stencil1296 a (fun i => t*x i+b+c*i) = t*stencil1296 a x := by
  unfold stencil1296
  push_cast
  ring

theorem probe1296 {X : ℕ → ℕ → ℕ → ℂ} {u : ℕ → ℂ}
    (h : ∀ i, i ≤ 4 → A.Probe (X i) (u i)) (a : ℝ) :
    A.Probe (fun N p => stencil1296 (a:ℂ) (fun i => X i N p))
      (stencil1296 (a:ℂ) u) := by
  have l := A.difference1284 (h 2 (by decide)) (h 3 (by decide)) (h 4 (by decide))
  have r := A.difference1284 (h 0 (by decide)) (h 1 (by decide)) (h 2 (by decide))
  simpa only [stencil1296,sub_eq_add_neg,neg_mul] using Probe.add l (Probe.mul (-(a:ℂ)) r)

theorem real1296 (a : ℝ) (u : ℕ → ℂ) :
    (stencil1296 (a:ℂ) u).re = stencil1296 a (fun i => (u i).re) := by
  simp [stencil1296,Complex.mul_re]

variable {S : A.Family} {w : ∀ x, A.space x}
def raw1296 (S : A.Family) (w : ∀ x, A.space x) (d : ℕ) (x : A.T.Character) :=
  (⟪(S x ^ d) (w x),w x⟫_ℂ).re

theorem avgDiff1296 (hs : ∀ x, (S x).IsPositive)
    (hi : ∀ n, Integrable (A.raw1296 S w n) A.T.phaseMeasure) (d : ℕ) :
    A.avg1272 S (fun x => w x - S x (w x)) d =
    A.avg1272 S w d - 2*A.avg1272 S w (d+1) + A.avg1272 S w (d+2) := by
  have p (x) : (⟪(S x ^ d) (w x - S x (w x)), w x - S x (w x)⟫_ℂ).re =
      A.raw1296 S w d x - 2*A.raw1296 S w (d+1) x + A.raw1296 S w (d+2) x := by
    have z := A.centered1284 hs w x d
    dsimp only at z
    rw [z]
    simp [raw1296,Complex.mul_re]
  unfold avg1272
  simp_rw [p]
  have hsub : Integrable (fun x => A.raw1296 S w d x - 2*A.raw1296 S w (d+1) x) A.T.phaseMeasure :=
    (hi d).sub ((hi (d+1)).const_mul 2)
  rw [integral_add hsub (hi (d+2)),
    integral_sub (hi d) ((hi (d+1)).const_mul 2),integral_const_mul]
  rfl

theorem shift1296 (hs : ∀ x, (S x).IsPositive)
    (hi : ∀ n, Integrable (A.raw1296 S w n) A.T.phaseMeasure) (d : ℕ) (a : ℝ)
    (h : ∀ e : ℝ, 0 < e → ∃ (X : ℕ → ℕ → ℕ → ℂ) (u : ℕ → ℂ),
      (∀ i, i ≤ 4 → A.Probe (X i) (u i)) ∧
      stencil1296 a (fun i => A.avg1272 S w (d+i)) ≤
        stencil1296 a (fun i => (u i).re) + e ∧
      ∀ j₀ : ℕ, ∃ j, j₀ ≤ j ∧ ∀ N₀ : ℕ, ∃ N, N₀ ≤ N ∧
        stencil1296 a (fun i => (X i N (A.order j)).re) ≤ e) :
    let v := fun x => w x - S x (w x)
    A.avg1272 S v (d+2) ≤ a * A.avg1272 S v d := by
  dsimp only
  apply le_of_forall_pos_le_add
  intro δ hd
  have he : 0 < δ/3 := by positivity
  obtain ⟨X,u,hX,approx,mesh⟩ := h _ he
  obtain ⟨m,hm⟩ := eventually_atTop.mp (A.probeNear1272 (A.probe1296 hX a) he)
  obtain ⟨j,hj,row⟩ := mesh m
  obtain ⟨k,hk⟩ := eventually_atTop.mp (hm j hj)
  obtain ⟨N,hN,b⟩ := row k
  have p := (abs_lt.mp (hk N hN)).1
  simp only [real1296] at p
  have t : stencil1296 a (fun i => A.avg1272 S w (d+i)) ≤ δ := by
    linarith only [p,b,approx]
  rw [A.avgDiff1296 hs hi,A.avgDiff1296 hs hi]
  unfold stencil1296 at t
  rw [add_comm (_ * _) δ]
  exact sub_le_iff_le_add.mp t

#print axioms affine1296
#print axioms probe1296
#print axioms real1296
#print axioms avgDiff1296
#print axioms shift1296
end WyattYM.Selection
