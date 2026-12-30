import Lean

/- Coordinate checks for the point blowup r,ru,rv,rw in the fourfold Q.
   The diagrams on global bundles, cohomology vanishings, first-boundary
   exactness and induced connecting-map identifications are separate inputs. -/
namespace Conormal44
variable {R : Type} [Lean.Grind.CommRing R]

structure Four (R : Type) where
  a : R
  b : R
  c : R
  d : R

structure Two (R : Type) where
  ab : R
  ac : R
  ad : R
  bc : R
  bd : R
  cd : R

def times (r : R) (x : Four R) : Four R :=
  ⟨r*x.a, r*x.b, r*x.c, r*x.d⟩

def applyForm (x y : Four R) : R := x.a*y.a + x.b*y.b + x.c*y.c + x.d*y.d

def push (r u v w : R) (x : Four R) : Four R :=
  ⟨x.a, u*x.a+r*x.b, v*x.a+r*x.c, w*x.a+r*x.d⟩

def oneForm (r u v w : R) (x : Four R) : Four R :=
  ⟨x.a+u*x.b+v*x.c+w*x.d, r*x.b, r*x.c, r*x.d⟩

def twoForm (r u v w : R) (x : Two R) : Two R :=
  ⟨r*(x.ab-v*x.bc-w*x.bd), r*(x.ac+u*x.bc-w*x.cd),
   r*(x.ad+u*x.bd+v*x.cd), r^2*x.bc, r^2*x.bd, r^2*x.cd⟩

-- Use the convention that the coefficients of a three-form are
-- those of its vector contracting the ordered volume form.
def dividedThree (r u v w : R) (x : Four R) : Four R :=
  ⟨r*x.a, x.b-u*x.a, x.c-v*x.a, x.d-w*x.a⟩

def wedge (x : Four R) (y : Two R) : Four R :=
  ⟨x.b*y.cd-x.c*y.bd+x.d*y.bc, -(x.a*y.cd-x.c*y.ad+x.d*y.ac),
   x.a*y.bd-x.b*y.ad+x.d*y.ab, -(x.a*y.bc-x.b*y.ac+x.c*y.ab)⟩

theorem differentialPairing (r u v w : R) (x y : Four R) :
    applyForm (oneForm r u v w x) y = applyForm x (push r u v w y) := by
  unfold applyForm oneForm push
  grind

theorem exceptionalFactor (r u v w : R) (x : Four R) :
    push r u v w (dividedThree r u v w x) = times r x := by
  unfold push dividedThree times
  rw [Four.mk.injEq]
  grind

theorem exceptionalFactorReverse (r u v w : R) (x : Four R) :
    dividedThree r u v w (push r u v w x) = times r x := by
  unfold push dividedThree times
  rw [Four.mk.injEq]
  grind

theorem wedgeFour (r u v w : R) (x y : Four R) :
    applyForm (oneForm r u v w x) (times (r^2) (dividedThree r u v w y))
      = r^3 * applyForm x y := by
  unfold applyForm times oneForm dividedThree
  grind

set_option maxHeartbeats 800000 in
theorem wedgeThree (r u v w : R) (x : Four R) (y : Two R) :
    wedge (oneForm r u v w x) (twoForm r u v w y)
    = times (r^2) (dividedThree r u v w (wedge x y)) := by
  unfold wedge times oneForm twoForm dividedThree
  rw [Four.mk.injEq]
  grind

-- The coefficient ring is the local ring on Z, not a residue field at r=0.
-- Multiplication by r is injective precisely because B is Cartier on Z.
theorem secondDiagram (r u v w : R) (a s : Four R) (x : Two R)
    (hr : ∀ t z : Four R, times (r^2) t = times (r^2) z → t=z)
    (hd : oneForm r u v w a = times (r^2) s) :
    dividedThree r u v w (wedge a x) = wedge s (twoForm r u v w x) := by
  apply hr
  rw [← wedgeThree, hd]
  unfold wedge times
  rw [Four.mk.injEq]
  grind

-- In a five-dimensional adjunction frame a four-form contracts a volume
-- with a vector, represented here by a scalar and the four other entries.
theorem adjunctionAtNode (a₀ x₀ b₀ l P : R) (a x b : Four R)
    (hl : b₀=l*a₀) (hn : b=times l a) (hp : a₀*x₀+applyForm a x=P) :
    b₀*x₀+applyForm b x=l*P := by
  rw [hl, hn, ← hp]
  unfold applyForm times
  grind

theorem thirdDiagram (r u v w : R) (a s x : Four R)
    (hr : ∀ t z : R, r*t=r*z → t=z)
    (hd : oneForm r u v w a = times (r^2) s) :
    applyForm a x = r * applyForm s (dividedThree r u v w x) := by
  have hh := differentialPairing r u v w a (dividedThree r u v w x)
  rw [hd, exceptionalFactor] at hh
  apply hr
  unfold applyForm at hh ⊢
  unfold times at hh
  grind

theorem twistLedger (a d : Int) :
    (3*d-6)+(a-d) = a+2*d-6 ∧
    (2*a+d-6)-(a-d) = a+2*d-6 ∧
    (a-6)+d = a+d-6 ∧ (a+d-6)+d = a+2*d-6 ∧
    (3:Int)-2 = 1 ∧ (3:Int)-4 = -1 := by omega

section
variable {U C D K L T Y : Type}

-- A is the first block. L→T→Y models the two surjections (9) and (8).
-- The hypothesis hcomm is naturality for (10).
theorem fullKernel (δ : U → C) (ε : C → D) (zero : D)
    (A : K → U) (B : L → U) (plus : U → U → U)
    (τ : L → T) (σ : T → Y) (ι : Y → C)
    (hleft : ∀ x y, δ x = δ y ↔ ∃ k, x = plus (A k) y)
    (hright : ∀ c, ε c = zero ↔ ∃ y, c = ι y)
    (hτ : ∀ t, ∃ l, τ l = t) (hσ : ∀ y, ∃ t, σ t = y)
    (hcomm : ∀ l, δ (B l) = ι (σ (τ l))) (x : U) :
    ε (δ x) = zero ↔ ∃ k l, x = plus (A k) (B l) := by
  constructor
  · intro hx
    obtain ⟨y,hy⟩ := (hright _).mp hx
    obtain ⟨t,ht⟩ := hσ y
    obtain ⟨l,hl⟩ := hτ t
    have e : δ x = δ (B l) := by rw [hcomm, hl, ht, hy]
    obtain ⟨k,hk⟩ := (hleft _ _).mp e
    exact ⟨k,l,hk⟩
  · rintro ⟨k,l,hk⟩
    apply (hright _).mpr
    exact ⟨σ (τ l), ((hleft x (B l)).mpr ⟨k,hk⟩).trans (hcomm l)⟩
end
end Conormal44
