import Lean
/- Algebraic implications for the second-order reconstruction.
   Elements, residuals and coefficients are parameters. No Hodge geometry is postulated. -/
namespace H46Reverse

theorem degreeBudget (a b c d s k : Nat) (ha : a ≤ d) (hb : b ≤ d)
    (hc : c + d ≤ s) (h : a+b+c+k=s+d) :
    k=(d-a)+(d-b)+(s-d-c) := by omega

theorem countDual (a b c d e : Nat)
    (count : a+b+c+d+e=6) (socle : a+2*b+3*c+4*d+5*e=18)
    (small : e ≤ a) (next : e+d ≤ a+b) :
    a=e ∧ b=d ∧ c%2=0 ∧ a+b+c/2=3 := by omega

theorem complementary (a b c x y z d : Nat)
    (h : a+b+c+x+y+z=3*d) (h1 : d≤a+x) (h2 : d≤b+y) (h3 : d≤c+z) :
    a+x=d ∧ b+y=d ∧ c+z=d := by omega

theorem upperBlock (m h l rank : Nat) (u : h≤m) (eq : l=h)
    (count : m ≤ m-h + rank) (bound : rank≤l) : rank=l := by omega

theorem evenMiddle (m l r k : Nat) (size : 2*m = 2*l+k)
    (count : 2*m≤2*l+r) (bound : r≤k) : r=k ∧ k%2=0 := by omega

theorem noOrdinary (n m : Nat) (hn : n ≤ 6) (hm : 3 ≤ m) (hs : 2*m+1 ≤ n) :
    False := by omega

theorem polarization (diag1 diag2 diag12 mixed : Int)
    (a : diag1=0) (b : diag2=0) (c : diag12=0)
    (expansion : diag12 = diag1+2*mixed+diag2) : mixed=0 := by omega

theorem pairingEquality {E T R : Type} (pair : E → T → R)
    (perfect : ∀ x y, (∀ u, pair x u = pair y u) → x=y)
    (q d : E) (res : T → R)
    (prod : ∀ u, pair q u = res u) (reduction : ∀ u, pair d u = res u) :
    q = d := by
  apply perfect
  intro u
  exact (prod u).trans (reduction u).symm

theorem eulerStep {A V : Type} (mul : A → A → A) (zero : A)
    (mulzero : ∀ a, mul a zero = zero)
    (m b d : A) (detrelation : d=mul m b) (socle : d≠zero)
    (right : V → V) (injective : b≠zero → Function.Injective right)
    (xM xD z : V) (factor : right xM=xD) (euler : xD=z) (fixed : right z=z) :
    b ≠ zero ∧ xM=z := by
  have unit : b≠zero := by
    intro eq
    apply socle
    rw [detrelation, eq, mulzero]
  exact ⟨unit,injective unit (factor.trans (euler.trans fixed.symm))⟩

theorem leadingBlock {A : Type} (mul : A → A → A) (one s c b : A)
    (rightOne : mul s one=s)
    (socleTest : ∀ a d, mul s a = mul s d → a=d)
    (comp : s=mul s (mul c b)) : mul c b=one :=
  socleTest _ _ (comp.symm.trans rightOne.symm)

inductive IncPath {α : Type} (e : α → Nat) : Nat → α → α → Prop where
  | nil (i) : IncPath e 0 i i
  | step {n i j k} : IncPath e n i j → e j < e k → IncPath e (n+1) i k

theorem increasingPath {α : Type} {e : α → Nat} {n : Nat} {i j : α}
    (p : IncPath e n i j) : e i+n ≤ e j := by
  induction p with
  | nil => omega
  | step _ _ ih => omega

theorem nilpotentSupport {α : Type} (e : α → Nat) (d : Nat)
    (bound : ∀ i, 0 < e i ∧ e i < d) (i j : α) : ¬ IncPath e d i j := by
  intro p
  have h := increasingPath p
  have h1 := bound j
  omega

theorem typeCount :
    ((List.range 4).flatMap (fun a => (List.range 4).flatMap (fun b =>
      (List.range 4).filter (fun c => decide (a+b+c=3))))).length=10 := by decide +kernel

theorem bezoutBound :
    (2:Nat)^431 + 2^426 + 2^409 + 2^401 + 2^392 + 2^371 + 2^357 + 2^341 + 2^322 < 2^432 := by decide +kernel

end H46Reverse

namespace H46Bounds
def residual (x : Int) : Nat → Int
  | 0 => x
  | k+1 => -(residual x k)

theorem primitiveSign (n : Nat) (x : Int) : residual x n = (-1:Int)^n*x := by
  induction n with
  | zero => simp [residual]
  | succ n ih => rw [residual, ih, Int.pow_succ]; simp [Int.neg_mul]

theorem thirdMove (e2 z r1 r2 r3 : Int)
    (s1 : r1=e2-z) (s2 : r2=5*e2-r1) (s3 : r3=25*e2-r2)
    (p : 0≤r3) : z≤21*e2 ∧ 6*z-e2≤125*e2 := by omega

theorem degreeTransfer (δm e2 v2 : Int) (bound : e2≤2160^2*δm)
    (proj : 6*v2≤4*125*e2) : v2≤388800000*δm := by omega

theorem weightStep (k : Nat) : 3*(k/3)≤k ∧ k≤3*(k/3)+2 := by omega

theorem sheetDegree (e f δ : Int) (pull : 6^2*2*e=1296*f) (q : f≤120*δ) :
    e≤2160*δ := by omega

end H46Bounds
