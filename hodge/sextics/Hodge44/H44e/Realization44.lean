import Lean
namespace Realization44
-- A character's average on μ_m is zero unless m divides the exponent.
-- Support averages are then combined by inclusion-exclusion.
def active (m k : Nat) : Int := if k % m = 0 then 1 else 0
def inactive (k : Nat) : Int := if k = 0 then 1 else 0

def support (u v w x y z : Int) : Int :=
  u*v*w - u*v*z - u*y*w - x*v*w + u*y*z + x*v*z + x*y*w

theorem cube (u v w x y z : Int) :
    support u v w x y z = (u-x)*(v-y)*(w-z)+x*y*z := by
  unfold support
  grind

def mean (m a b c : Nat) :=
  support (active m a) (active m b) (active m c)
          (inactive a) (inactive b) (inactive c)

theorem below (k m : Nat) (h : k < m) :
    active m k = inactive k := by simp [active,inactive,Nat.mod_eq_of_lt h]

theorem vanish (a b c m : Nat) (hm : m>0) (h : a+b+c=2*m) :
    mean m a b c = 0 := by
  unfold mean
  rw [cube]
  have h0 : inactive a * inactive b * inactive c = 0 := by
    unfold inactive
    split <;> split <;> split <;> first | omega | decide
  rw [h0]
  have t : a<m ∨ b<m ∨ c<m := by omega
  rcases t with q | q | q
  · rw [below a m q]; simp
  · rw [below b m q]; simp
  · rw [below c m q]; simp

theorem witness (m : Nat) (hm : m>0) : mean m m m m = 1 := by
  simp [mean,support,active,inactive,Nat.ne_of_gt hm]

theorem sharpSize (m : Nat) :
    (m+1)^3 = 1 + m*(1 + (m+1) + (m+1)^2) := by grind

theorem sexticSize : 1+5+5^2=31 := by decide

-- The two individual infinitesimal exponents appear outside the degree-two list.
-- Each coordinate has reduction x^5=x in this shape.
def reduced (e : Nat) := if e=0 then 0 else (e-1)%4+1
def normal (a b c : Nat) := (reduced a,reduced b,reduced c)

theorem bothOutside (a b c : Nat) (h : a+b+c=2) :
    normal a b c ≠ normal 2 2 2 ∧ normal a b c ≠ normal 4 2 0 := by
  have low (k : Nat) (hk : k ≤ 2) : reduced k = k := by
    unfold reduced
    split <;> omega
  rw [normal,low a (by omega),low b (by omega),low c (by omega)]
  have h1 : normal 2 2 2 = (2,2,2) := by decide
  have h2 : normal 4 2 0 = (4,2,0) := by decide
  rw [h1,h2]
  simp
  omega

theorem squaresSeparate :
    normal 8 4 0 = normal 4 4 0 ∧ mean 4 4 4 0 = 0 ∧ mean 4 4 4 4 = 1 := by decide

variable {R : Type} [Lean.Grind.CommRing R]
theorem killedSquare (x y : R) (h : x^5=x) : (x^4*y^2)^2=x^4*y^4 := by
  have e : x^8=x^4 := by
    have hx := congrArg (fun k : R => k*x^3) h
    grind
  calc
   _ = x^8*y^4 := by grind
   _ = _ := by rw [e]

theorem velocity (DF Df speed lam g q : R)
    (p : DF=6*speed*g) (e : Df=lam*DF) (n : Df+q=0) :
    q*g= -6*speed*(lam*g^2) := by grind

theorem frozen (speed u : R)
    (dom : ∀ x y : R, x*y=0 → x=0 ∨ y=0)
    (char : (6:R) ≠ 0) (pos : u ≠ 0) (eq : 6*speed*u=0) :
    speed=0 := by
  exact (dom 6 speed ((dom _ _ eq).resolve_right pos)).resolve_left char
end Realization44

namespace Realization44
def interior (a b c : Nat) : Prop := a ≤ 4 ∧ b ≤ 4 ∧ c ≤ 4 ∧ a+b+c = 6
theorem complement (a b c : Nat) (h : interior a b c) :
    interior (4-a) (4-b) (4-c) ∧
    mean 4 (a+(4-a)) (b+(4-b)) (c+(4-c)) = 1 := by
  unfold interior at *
  refine ⟨by omega, ?_⟩
  rw [show a+(4-a)=4 by omega,show b+(4-b)=4 by omega,show c+(4-c)=4 by omega]
  decide

theorem nonzeroIndicator (n : Nat) (h : n≤8) (hn : active 4 n ≠ inactive n) :
    n=4 ∨ n=8 := by
  unfold active inactive at hn
  split at hn <;> split at hn <;> omega

theorem orthogonality (a b c r s t : Nat) (h : interior a b c)
    (k : interior r s t) (nz : mean 4 (a+r) (b+s) (c+t) ≠ 0) :
    r=4-a ∧ s=4-b ∧ t=4-c := by
  unfold interior at h k
  unfold mean at nz
  rw [cube] at nz
  have z : inactive (a+r) * inactive (b+s) * inactive (c+t) = 0 := by
    unfold inactive
    split <;> split <;> split <;> first | omega | decide
  rw [z] at nz
  have p := nonzeroIndicator (a+r) (by omega) (by intro e; rw [e] at nz; simp at nz)
  have q := nonzeroIndicator (b+s) (by omega) (by intro e; rw [e] at nz; simp at nz)
  have u := nonzeroIndicator (c+t) (by omega) (by intro e; rw [e] at nz; simp at nz)
  omega

def box := (List.range 5).flatMap fun a => (List.range 5).flatMap fun b =>
  (List.range 5).filterMap fun c => if a+b+c=6 then some (a,b,c) else none

theorem boxSize : box.length=19 := by decide
theorem rankBlocks :
    35+15*19=320 ∧ 5+15*1=20 ∧ 30+15*18=300 ∧ 320-20=300 := by decide
end Realization44
