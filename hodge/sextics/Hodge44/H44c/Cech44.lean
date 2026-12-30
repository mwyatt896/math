import Lean

namespace Cech44
variable {R : Type} [Lean.Grind.CommRing R]

-- All formulas use a common frame on an overlap. P denotes the
-- numerator, b_i=df(s_i), x_i=ξ(s_i) for an arbitrary covector ξ.
-- The lift on the lower row has vector P*(b_j*s_i-b_i*s_j).
def lift (P bi bj xi xj : R) : R := P * (bj * xi - bi * xj)
def det (u v x y : R) : R := u*y-v*x
def constr (bi bj bk xi xj xk : R) : R :=
  det (bj-bi) (bk-bj) (xj-xi) (xk-xj)

theorem tangentToQuadric (P bi bj : R) :
    lift P bi bj bi bj = 0 := by
  unfold lift
  grind

theorem liftsDifference (P bi bj : R) :
    lift P bi bj 1 1 = P*bj-P*bi := by
  unfold lift
  grind

theorem alternating (P bi bj xi xj : R) :
    lift P bi bj xi xj = -lift P bj bi xj xi := by
  unfold lift
  grind

theorem repeatedSplitting (P bi xi : R) :
    lift P bi bi xi xi = 0 := by
  unfold lift
  grind

-- At an exceptional point b=λ*a. Any normalized lift gives the same octic.
theorem exceptionalValue (P l ai bi : R) (ha : ai=1) (hb : bi=l*ai) :
    P*bi=l*P := by grind

-- δ²=0 for the octic lifts, with the coboundary ordered jk - ik + ij.
theorem boundarySquares (P bi bj bk : R) :
    lift P bj bk 1 1 - lift P bi bk 1 1 + lift P bi bj 1 1 = 0 := by
  unfold lift
  grind

-- Test the upper wedge s_i ∧ s_j on any pair of covectors.
theorem upperWedge (xi xj xk yi yj yk : R) :
    det xj xk yj yk - det xi xk yi yk + det xi xj yi yj =
      det (xj-xi) (xk-xj) (yj-yi) (yk-yj) := by
  unfold det
  grind

-- V = b(Δij)Δjk-b(Δjk)Δij. Its a- and b-components vanish.
theorem doubleTangency (bi bj bk : R) :
    constr bi bj bk 1 1 1 = 0 ∧ constr bi bj bk bi bj bk = 0 := by
  unfold constr det
  grind

theorem lowerBoundary (P bi bj bk xi xj xk : R) :
    lift P bj bk xj xk - lift P bi bk xi xk + lift P bi bj xi xj =
      -(P * constr bi bj bk xi xj xk) := by
  unfold lift constr det
  grind

-- On threefold tangent vectors, contraction of the upper representative
-- -P ι_Δjk ι_Δij κ_X with κ_X=b∧κ_Y and κ_Y=-κ_Z gives +P ι_V κ_Z.
-- The front wedge of a on the lower row contributes a second minus.
theorem matchingSigns (P bi bj bk xi xj xk : R) :
    (-P)*((bj-bi)*(-(xk-xj)) - (bk-bj)*(-(xj-xi))) =
    -(lift P bj bk xj xk - lift P bi bk xi xk + lift P bi bj xi xj) := by
  unfold lift
  grind

-- General local frame rescaling. L and I represent mutually inverse
-- degree-six units while q represents the degree-two unit.
theorem scaleCompatibility (P bi bj xi xj L I q : R) (h : L*I=1) :
    (L^2*P)*(q*I*bi) = L*q*(P*bi) ∧
    lift (L^2*P) (q*I*bi) (q*I*bj) (I*xi) (I*xj) =
      q*lift P bi bj xi xj := by
  unfold lift
  grind

-- Changing the representative by a global octic leaves the first
-- boundary unchanged in a common frame.
theorem ambientOctic (P bi bj w : R) :
    (P*bj+w)-(P*bi+w) = P*bj-P*bi := by grind

end Cech44
