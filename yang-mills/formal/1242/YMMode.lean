import Mathlib.Analysis.InnerProductSpace.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

namespace YMMode
open scoped RealInnerProductSpace
variable {H : Type} [NormedAddCommGroup H] [InnerProductSpace ℝ H]

structure Modes (T : H →ₗ[ℝ] H) (a : ℝ) (u v : H) : Prop where
  uu : ⟪u,u⟫ = 1/4
  vv : ⟪v,v⟫ = 1/4
  uv : ⟪u,v⟫ = 0
  tu : T u = a^4 • u
  tv : T v = a^6 • v

variable {T : H →ₗ[ℝ] H} {a : ℝ} {u v : H}

/-- Bilinear forms of G = diag(1,1)/4 and K = diag(a^4,a^6)/4
    in the presumed centered subspace H. -/
theorem forms (h : Modes T a u v) (x y s t : ℝ) :
    ⟪x • u + y • v, s • u + t • v⟫ = (x*s+y*t)/4 ∧
    ⟪x • u + y • v, T (s • u + t • v)⟫ = (a^4*x*s+a^6*y*t)/4 := by
  have vu : ⟪v,u⟫ = 0 := by rw [real_inner_comm, h.uv]
  constructor <;> simp only [map_add, map_smul, h.tu, h.tv, inner_add_left, inner_add_right,
    real_inner_smul_left, real_inner_smul_right, h.uu, h.vv, h.uv, vu] <;> ring

theorem gap (h : Modes T a u v) (ha : 0 ≤ a) (hb : a ≤ 1) (x y : ℝ) :
    let f := x • u + y • v
    (1-a^4)*⟪f,f⟫ ≤ ⟪f, f - T f⟫ := by
  dsimp only
  obtain ⟨hg,hk⟩ := forms h x y x y
  rw [inner_sub_right, hg, hk]
  have h2 : 0 ≤ 1-a^2 := by nlinarith
  have hp := mul_nonneg (mul_nonneg (pow_nonneg ha 4) h2) (sq_nonneg y)
  linarith

theorem sharp (h : Modes T a u v) :
    ⟪u,u - T u⟫ = (1-a^4)*⟪u,u⟫ := by
  rw [inner_sub_right, h.tu, real_inner_smul_right]
  ring

#print axioms forms
#print axioms gap
#print axioms sharp
end YMMode
