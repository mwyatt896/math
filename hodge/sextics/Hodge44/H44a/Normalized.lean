import Lean
namespace Normalized44
open Lean.Grind
attribute [local instance] Semiring.natCast Ring.intCast
set_option maxRecDepth 4096
set_option maxHeartbeats 5000000

structure Six (R : Type) where
  a : R
  b : R
  c : R
  d : R
  e : R
  f : R
deriving DecidableEq

abbrev Ex := Six Nat
def deg (m : Ex) := m.a+m.b+m.c+m.d+m.e+m.f
def cols (n : Nat) : List Ex :=
  (List.range (n+1)).flatMap fun a =>
  (List.range (n-a+1)).flatMap fun b =>
  (List.range (n-a-b+1)).flatMap fun c =>
  (List.range (n-a-b-c+1)).flatMap fun d =>
  (List.range (n-a-b-c-d+1)).map fun e =>
    ⟨a,b,c,d,e,n-a-b-c-d-e⟩
theorem allCols (m : Ex) (n : Nat) (h : deg m = n) : m ∈ cols n := by
  obtain ⟨a,b,c,d,e,f⟩ := m
  simp only [deg] at h
  unfold cols
  exact List.mem_flatMap.mpr ⟨a,List.mem_range.mpr (by omega),
    List.mem_flatMap.mpr ⟨b,List.mem_range.mpr (by omega),
    List.mem_flatMap.mpr ⟨c,List.mem_range.mpr (by omega),
    List.mem_flatMap.mpr ⟨d,List.mem_range.mpr (by omega),
    List.mem_map.mpr ⟨e,List.mem_range.mpr (by omega),by
      have u : n-a-b-c-d-e = f := by omega
      rw [u]⟩⟩⟩⟩⟩

-- Normalized squared representatives. Each sign orbit is taken with multiplicity.
def rows2 : List (Six Int) := [
  ⟨0,0,0,0,1,-1⟩,
  ⟨0,0,0,1,-1,0⟩,
  ⟨0,0,0,1,0,-1⟩,
  ⟨0,0,1,-1,0,0⟩,
  ⟨0,0,1,0,-1,0⟩,
  ⟨0,0,1,0,0,-1⟩,
  ⟨0,1,-1,0,0,0⟩,
  ⟨0,1,0,-1,0,0⟩,
  ⟨0,1,0,0,-1,0⟩,
  ⟨0,1,0,0,0,-1⟩,
  ⟨1,-1,0,0,0,0⟩,
  ⟨1,0,-1,0,0,0⟩,
  ⟨1,0,0,-1,0,0⟩,
  ⟨1,0,0,0,-1,0⟩,
  ⟨1,0,0,0,0,-1⟩]
def rows4 : List (Six Int) := [
  ⟨0,0,1,-1,-1,1⟩,
  ⟨0,0,1,-1,1,-1⟩,
  ⟨0,0,1,1,-1,-1⟩,
  ⟨0,1,-1,-1,0,1⟩,
  ⟨0,1,-1,-1,1,0⟩,
  ⟨0,1,-1,0,-1,1⟩,
  ⟨0,1,-1,0,1,-1⟩,
  ⟨0,1,-1,1,-1,0⟩,
  ⟨0,1,-1,1,0,-1⟩,
  ⟨0,1,0,-1,-1,1⟩,
  ⟨0,1,0,-1,1,-1⟩,
  ⟨0,1,0,1,-1,-1⟩,
  ⟨0,1,1,-1,-1,0⟩,
  ⟨0,1,1,-1,0,-1⟩,
  ⟨0,1,1,0,-1,-1⟩,
  ⟨1,-1,-1,0,0,1⟩,
  ⟨1,-1,-1,0,1,0⟩,
  ⟨1,-1,-1,1,0,0⟩,
  ⟨1,-1,0,-1,0,1⟩,
  ⟨1,-1,0,-1,1,0⟩,
  ⟨1,-1,0,0,-1,1⟩,
  ⟨1,-1,0,0,1,-1⟩,
  ⟨1,-1,0,1,-1,0⟩,
  ⟨1,-1,0,1,0,-1⟩,
  ⟨1,-1,1,-1,0,0⟩,
  ⟨1,-1,1,0,-1,0⟩,
  ⟨1,-1,1,0,0,-1⟩,
  ⟨1,0,-1,-1,0,1⟩,
  ⟨1,0,-1,-1,1,0⟩,
  ⟨1,0,-1,0,-1,1⟩,
  ⟨1,0,-1,0,1,-1⟩,
  ⟨1,0,-1,1,-1,0⟩,
  ⟨1,0,-1,1,0,-1⟩,
  ⟨1,0,0,-1,-1,1⟩,
  ⟨1,0,0,-1,1,-1⟩,
  ⟨1,0,0,1,-1,-1⟩,
  ⟨1,0,1,-1,-1,0⟩,
  ⟨1,0,1,-1,0,-1⟩,
  ⟨1,0,1,0,-1,-1⟩,
  ⟨1,1,-1,-1,0,0⟩,
  ⟨1,1,-1,0,-1,0⟩,
  ⟨1,1,-1,0,0,-1⟩,
  ⟨1,1,0,-1,-1,0⟩,
  ⟨1,1,0,-1,0,-1⟩,
  ⟨1,1,0,0,-1,-1⟩]
def rows6 : List (Six Int) := [
  ⟨-5,1,1,1,1,1⟩,
  ⟨1,-5,1,1,1,1⟩,
  ⟨1,1,-5,1,1,1⟩,
  ⟨1,1,1,-5,1,1⟩,
  ⟨1,1,1,1,-5,1⟩,
  ⟨1,1,1,1,1,-5⟩]

def val (m : Ex) (y : Six Int) : Int :=
  y.a^m.a*y.b^m.b*y.c^m.c*y.d^m.d*y.e^m.e*y.f^m.f
def tot (rows : List (Six Int)) (m : Ex) : Int :=
  match rows with
  | [] => 0
  | y::ys => val m y + tot ys m

def w2 (k : Nat) : Int := if k = 4 then -54 else -162
def w4 (k : Nat) : Int := if k = 4 then 2 else 6
def w6 (k : Nat) : Int := if k = 4 then 7 else 1
def zeroTest (k : Nat) (m : Ex) :=
  w2 k * tot rows2 m + w4 k * tot rows4 m + w6 k * tot rows6 m == 0

theorem countRows : rows2.length=15 ∧ rows4.length=45 ∧ rows6.length=6 := by decide
theorem table : (cols 2).all (zeroTest 4) = true ∧ (cols 4).all (zeroTest 8) = true ∧
    (cols 1).all (fun m => tot rows6 m == 0) = true := by decide +kernel
theorem products : (rows2 ++ rows4).all (fun y => val ⟨1,1,1,1,1,1⟩ y == 0) = true ∧
    rows6.all (fun y => val ⟨1,1,1,1,1,1⟩ y == -5) = true := by decide +kernel

def half (m : Ex) : Ex := ⟨m.a/2,m.b/2,m.c/2,m.d/2,m.e/2,m.f/2⟩
def par (m : Ex) (s : Nat) : Prop :=
  m.a%2=s ∧ m.b%2=s ∧ m.c%2=s ∧ m.d%2=s ∧ m.e%2=s ∧ m.f%2=s
def idx (m : Ex) : Nat → Nat
  | 0 => m.a | 1 => m.b | 2 => m.c | 3 => m.d | _ => m.e
def mult (m : Ex) : Nat → Int
  | 0 => 1
  | n+1 => mult m n * (if idx m n % 2 = m.f % 2 then 2 else 0)
theorem cases6 (m : Ex) (hd : deg m=4 ∨ deg m=8) :
    mult m 5 = 0 ∨ (mult m 5 = 32 ∧
      ((par m 0 ∧ ((deg m=4 ∧ deg (half m)=2) ∨ (deg m=8 ∧ deg (half m)=4))) ∨
       (par m 1 ∧ deg (half m)=1))) := by
  simp only [mult,idx]
  split <;> split <;> split <;> split <;> split <;> simp
  unfold par deg half
  simp only [deg] at hd
  dsimp
  omega

variable {R : Type} [CommRing R]
def mon (m : Ex) (x : Six R) : R :=
  x.a^m.a*x.b^m.b*x.c^m.c*x.d^m.d*x.e^m.e*x.f^m.f
def flip (n : Nat) (x : Six R) : Six R :=
  match n with
  | 0 => { x with a := -x.a, f := -x.f }
  | 1 => { x with b := -x.b, f := -x.f }
  | 2 => { x with c := -x.c, f := -x.f }
  | 3 => { x with d := -x.d, f := -x.f }
  | _ => { x with e := -x.e, f := -x.f }
def avg (h : Six R → R) : Nat → Six R → R
  | 0,x => h x
  | n+1,x => avg h n x + avg h n (flip n x)

theorem negPow (x : R) (n : Nat) :
    (-x)^n = (if n%2=0 then (1:R) else -1)*x^n := by
  induction n with
  | zero => simp [Semiring.pow_zero,Semiring.one_mul]
  | succ n ih =>
    rw [Semiring.pow_succ,ih,Semiring.pow_succ]
    split <;> split <;> first | omega | grind

theorem paired (m : Ex) (n : Nat) (x : Six R) :
    mon m x + mon m (flip n x) =
     Int.cast (R:=R) (if idx m n%2=m.f%2 then 2 else 0) * mon m x := by
  match n with
  | 0 | 1 | 2 | 3 | _+4 =>
    simp only [mon,flip,idx,negPow]
    split <;> split <;> split <;> first | omega | (rw [Ring.intCast_ofNat 2]; grind) | (rw [Ring.intCast_zero]; grind)

theorem avgMon (m : Ex) (n : Nat) (x : Six R) :
    avg (mon m) n x = (mult m n:R) * mon m x := by
  induction n generalizing x with
  | zero => simp [avg,mult,Ring.intCast_one,Semiring.one_mul]
  | succ n ih =>
    rw [avg,ih,ih,← Semiring.left_distrib,paired,mult,Ring.intCast_mul]
    grind

theorem avgLinear (f g : Six R → R) (a : R) (n : Nat) (x : Six R) :
    avg (fun p => a * f p + g p) n x = a * avg f n x + avg g n x := by
  induction n generalizing x with
  | zero => rfl
  | succ n ih => rw [avg,ih,ih,avg,avg]; grind

def square (y : Six Int) (x : Six R) : Prop :=
  x.a^2=(y.a:R) ∧ x.b^2=(y.b:R) ∧ x.c^2=(y.c:R) ∧
  x.d^2=(y.d:R) ∧ x.e^2=(y.e:R) ∧ x.f^2=(y.f:R)
theorem power (x : R) (n : Nat) : x^n = (x^2)^(n/2) * x^(n%2) := by
  suffices e : ∀ k : Nat, x^(2*k)=(x^2)^k by
    rw [← e,← Semiring.pow_add]; congr 1; omega
  intro k
  induction k with
  | zero => simp [Semiring.pow_zero]
  | succ k ih => rw [Nat.mul_succ,Semiring.pow_add,ih,Semiring.pow_succ (x^2)]
def wr (x : Six R) := x.a*x.b*x.c*x.d*x.e*x.f
theorem squareMon (m : Ex) (y : Six Int) (x : Six R) (s : Nat)
    (h : square y x) (hp : par m s) (hs : s=0 ∨ s=1) :
    mon m x = (val (half m) y:R) * (if s=0 then 1 else wr x) := by
  obtain ⟨a,b,c,d,e,f⟩ := h
  obtain ⟨u,v,w,i,j,k⟩ := hp
  unfold mon
  rw [power x.a,power x.b,power x.c,power x.d,power x.e,power x.f,
    a,b,c,d,e,f,u,v,w,i,j,k]
  rcases hs with hs|hs <;> rw [hs] <;>
    simp only [val,half,wr,Ring.intCast_mul,Ring.intCast_pow,Semiring.pow_zero,
      Semiring.pow_one, ↓reduceIte, Nat.one_ne_zero] <;> grind

abbrev LiftR (S : Type) := Six Int → Six S
def data (l : LiftR R) (rs : List (Six Int)) (w : R) : Prop :=
  ∀ y ∈ rs, square y (l y) ∧ wr (l y) = w
def sm (l : LiftR R) (h : Six R → R) : List (Six Int) → R
  | [] => 0
  | y::ys => avg h 5 (l y) + sm l h ys
theorem totalMon (l : LiftR R) (rs : List (Six Int)) (w : R) (d : data l rs w)
    (m : Ex) (s : Nat) (hp : par m s) (hs : s=0 ∨ s=1) :
    sm l (mon m) rs = (mult m 5:R) * (tot rs (half m):R) * (if s=0 then 1 else w) := by
  induction rs with
  | nil => simp [sm,tot,Ring.intCast_zero,Semiring.zero_mul,Semiring.mul_zero]
  | cons y ys ih =>
    obtain ⟨q,e⟩ := d y (by simp)
    have a := ih (fun z h => d z (List.mem_cons_of_mem y h))
    rw [sm,a,avgMon,squareMon m y (l y) s q hp hs,e,tot,Ring.intCast_add]
    grind

theorem mixed (l : LiftR R) (rs : List (Six Int)) (m : Ex) (hm : mult m 5=0) :
    sm l (mon m) rs = 0 := by
  induction rs with
  | nil => rfl
  | cons y ys ih => rw [sm,ih,avgMon,hm,Ring.intCast_zero]; grind

def readout (k : Nat) (a b c : R) := (w2 k:R)*a+(w4 k:R)*b+(w6 k:R)*c
def test (l : LiftR R) (k : Nat) (h : Six R → R) :=
  readout k (sm l h rows2) (sm l h rows4) (sm l h rows6)
structure System (l : LiftR R) (w : R) : Prop where
  two : data l rows2 0
  four : data l rows4 0
  six : data l rows6 w
  prod : w^2 = -5
theorem monomial (l : LiftR R) (w : R) (d : System l w) (m : Ex)
    (hd : deg m=4 ∨ deg m=8) : test l (deg m) (mon m) = 0 := by
  unfold test readout
  rcases cases6 m hd with h|⟨hm,⟨h,dd⟩|⟨h,dd⟩⟩
  · rw [mixed l _ m h,mixed l _ m h,mixed l _ m h]; grind
  · have ok : zeroTest (deg m) (half m) = true := by
      rcases dd with ⟨a,b⟩|⟨a,b⟩
      · rw [a]; exact List.all_eq_true.mp table.1 _ (allCols _ _ b)
      · rw [a]; exact List.all_eq_true.mp table.2.1 _ (allCols _ _ b)
    have e := congrArg (Int.cast (R:=R)) (eq_of_beq ok)
    simp only [Ring.intCast_add,Ring.intCast_mul,Ring.intCast_zero] at e
    rw [totalMon _ _ _ d.two m 0 h (.inl rfl), totalMon _ _ _ d.four m 0 h (.inl rfl),
        totalMon _ _ _ d.six m 0 h (.inl rfl)]
    simp only [↓reduceIte]
    rw [hm,Ring.intCast_ofNat]
    grind
  · have ok : tot rows6 (half m) = 0 := eq_of_beq (List.all_eq_true.mp table.2.2 _ (allCols _ _ dd))
    rw [totalMon _ _ _ d.two m 1 h (.inr rfl),totalMon _ _ _ d.four m 1 h (.inr rfl),
        totalMon _ _ _ d.six m 1 h (.inr rfl),ok,Ring.intCast_zero]
    simp only [Nat.one_ne_zero, ↓reduceIte]
    grind

def poly : List (R × Ex) → Six R → R
  | [],_ => 0
  | (a,m)::ts,x => a*mon m x + poly ts x
def pureDeg (ts : List (R × Ex)) (k : Nat) : Prop :=
  ∀ z ∈ ts, deg z.2 = k

theorem smLinear (l : LiftR R) (rs : List (Six Int)) (f g : Six R → R) (a : R) :
    sm l (fun p => a * f p + g p) rs = a * sm l f rs + sm l g rs := by
  induction rs with
  | nil => rw [sm,sm,sm]; grind
  | cons y ys ih =>
    rw [sm,avgLinear,ih,sm,sm]
    grind

theorem smZero (l : LiftR R) (rs : List (Six Int)) :
    sm l (fun _ => 0) rs = 0 := by
  have a (n : Nat) (x : Six R) : avg (fun _ => 0) n x = 0 := by
    induction n generalizing x with
    | zero => rfl
    | succ n ih => rw [avg,ih,ih]; grind
  induction rs with
  | nil => rfl
  | cons y ys ih => rw [sm,a,ih]; grind

theorem allPolynomials (l : LiftR R) (w : R) (d : System l w)
    (k : Nat) (hk : k=4 ∨ k=8) (ts : List (R × Ex)) (h : pureDeg ts k) :
    test l k (poly ts) = 0 := by
  induction ts with
  | nil =>
    change test l k (fun _ => 0) = 0
    unfold test readout
    rw [smZero,smZero,smZero]
    grind
  | cons t ts ih =>
    obtain ⟨a,m⟩ := t
    have hm : deg m=k := h (a,m) (by simp)
    have mono : test l k (mon m)=0 := hm ▸ monomial l w d m (by omega)
    have z := ih (fun q hq => h q (List.mem_cons_of_mem _ hq))
    change test l k (fun p => a * mon m p + poly ts p) = 0
    unfold test readout at mono z ⊢
    rw [smLinear,smLinear,smLinear]
    grind

-- All paths of n independent sign flips, including the identity.
def onSigns (h : Six R → Prop) : Nat → Six R → Prop
  | 0,x => h x
  | n+1,x => onSigns h n x ∧ onSigns h n (flip n x)
def onGrid (l : LiftR R) (rs : List (Six Int)) (h : Six R → Prop) :=
  ∀ y ∈ rs, onSigns h 5 (l y)
theorem summed (l : LiftR R) (rs : List (Six Int)) (f g : Six R → R) (a b c : R)
    (he : onGrid l rs (fun x => a * f x + b * g x = c)) :
    a*sm l f rs + b*sm l g rs = (rs.length:R)*32*c := by
  have all (n : Nat) (x : Six R) (h : onSigns (fun z => a*f z+b*g z=c) n x) :
      a * avg f n x + b * avg g n x = (2:R)^n*c := by
    induction n generalizing x with
    | zero => rw [avg,avg,Semiring.pow_zero,Semiring.one_mul]; exact h
    | succ n ih =>
      rw [onSigns] at h
      have u := ih x h.1
      have v := ih (flip n x) h.2
      rw [avg,avg,Semiring.pow_succ]
      grind
  induction rs with
  | nil => rw [sm,sm,List.length_nil,Semiring.natCast_zero]; grind
  | cons y ys ih =>
    have u := all 5 (l y) (he y (by simp))
    have v := ih (fun p hp => he p (List.mem_cons_of_mem _ hp))
    rw [sm,sm,List.length_cons,Semiring.natCast_add,Semiring.natCast_one]
    grind

-- On the normalized rows 63 λ W² is zero, zero and -5 respectively.
-- The coefficient on the quartic G/λ is 3 on either boundary and 63 on the torus.
def fits (l : LiftR R) (g h : Six R → R) (a b : R) :=
  onGrid l rows2 (fun x => 3*a*g x + b*h x = 0) ∧
  onGrid l rows4 (fun x => 3*a*g x + b*h x = 0) ∧
  onGrid l rows6 (fun x => 63*a*g x + b*h x = -5)
theorem obstruction (l : LiftR R) (w : R) (d : System l w)
    (g h : List (R × Ex)) (hg : pureDeg g 4) (hh : pureDeg h 8)
    (a b : R) (hne : (960:R) ≠ 0) : ¬ fits l (poly g) (poly h) a b := by
  rintro ⟨u,v,z⟩
  have pg := allPolynomials l w d 4 (.inl rfl) g hg
  have ph := allPolynomials l w d 8 (.inr rfl) h hh
  have hx := summed l rows2 (poly g) (poly h) (3*a) b 0 u
  have hy := summed l rows4 (poly g) (poly h) (3*a) b 0 v
  have hz := summed l rows6 (poly g) (poly h) (63*a) b (-5) z
  rw [countRows.2.2,Semiring.ofNat_eq_natCast] at hz
  simp only [test,readout,w2,w4,w6,↓reduceIte, Ring.intCast_neg] at pg ph
  grind

theorem cokerNonzero [IsCharP R 0] (l : LiftR R) (w : R) (d : System l w)
    (h : List (R × Ex)) (hh : pureDeg h 8) :
    ¬ fits l (fun _ => 0) (poly h) 0 63 := by
  have nz : (960:R) ≠ 0 := by
    intro u
    have e := (IsCharP.ofNat_eq_zero_iff (α:=R) 0 960).mp u
    contradiction
  exact obstruction l w d [] h (by simp [pureDeg]) hh 0 63 nz
theorem quarticAndOctic [IsCharP R 0] (l : LiftR R) (w : R) (d : System l w)
    (g h : List (R × Ex)) (hg : pureDeg g 4) (hh : pureDeg h 8) :
    ¬ fits l (poly g) (poly h) 63 (-63) := by
  apply obstruction l w d g h hg hh
  intro u
  have e := (IsCharP.ofNat_eq_zero_iff (α:=R) 0 960).mp u
  contradiction

theorem normalization (x y z : R) :
    9*(-135*x+15*y+7*z)=(-45*(3*x)+5*(3*y))*9+63*z := by grind
theorem controls :
    (-135*2+15*4+7*630 : Int)=4200 ∧
    (-405*2+45*4+630 : Int)=0 ∧ (-405*4+45*16+900 : Int)=0 ∧
    (-405*0+45*0+(-5) : Int)= -5 := by decide

def liftOne (i w : R) (x : Int) : R :=
  if x=0 then 0 else if x=1 then 1 else if x=(-1) then i else w
def liftSix (i w : R) (y : Six Int) : Six R :=
  ⟨liftOne i w y.a,liftOne i w y.b,liftOne i w y.c,
   liftOne i w y.d,liftOne i w y.e,liftOne i w y.f⟩
abbrev legal (x : Int) := x=0 ∨ x=1 ∨ x=(-1) ∨ x=(-5)
abbrev legalRow (y : Six Int) := legal y.a ∧ legal y.b ∧ legal y.c ∧
  legal y.d ∧ legal y.e ∧ legal y.f
abbrev hasZero (y : Six Int) := y.a=0 ∨ y.b=0 ∨ y.c=0 ∨ y.d=0 ∨ y.e=0 ∨ y.f=0
theorem rowTypes (y : Six Int) (h : y ∈ rows2 ++ rows4 ++ rows6) : legalRow y := by
  have t : (rows2 ++ rows4 ++ rows6).all (fun x => by
    exact decide (legalRow x)) = true := by decide +kernel
  exact of_decide_eq_true (List.all_eq_true.mp t y h)
theorem zeroEntries (y : Six Int) (h : y ∈ rows2 ++ rows4) : hasZero y := by
  have t : (rows2 ++ rows4).all (fun x => by
    exact decide (hasZero x)) = true := by decide +kernel
  exact of_decide_eq_true (List.all_eq_true.mp t y h)

theorem squareEntry (i w : R) (hi : i^2 = -1) (hw : w^2 = -5)
    (x : Int) (h : legal x) : (liftOne i w x)^2 = (x:R) := by
  rcases h with h|h|h|h <;> rw [h] <;> simp [liftOne,Ring.intCast_zero,
    Ring.intCast_one,Ring.intCast_neg,hi,hw] <;> grind
theorem liftSystem (i w : R) (hi : i^2 = -1) (hw : w^2 = -5) :
    System (liftSix i w) w := by
  have sq (y : Six Int) (h : y ∈ rows2 ++ rows4 ++ rows6) : square y (liftSix i w y) := by
    obtain ⟨a,b,c,d,e,f⟩ := rowTypes y h
    exact ⟨squareEntry i w hi hw _ a, squareEntry i w hi hw _ b,
           squareEntry i w hi hw _ c, squareEntry i w hi hw _ d,
           squareEntry i w hi hw _ e, squareEntry i w hi hw _ f⟩
  have wr0 (y : Six Int) (h : y ∈ rows2 ++ rows4) : wr (liftSix i w y) = 0 := by
    rcases zeroEntries y h with e|e|e|e|e|e <;>
      simp only [liftSix,wr,e] <;> rw [show liftOne i w 0 = 0 by rfl] <;> grind
  constructor
  · intro y h
    have ht := List.mem_append_left rows4 h
    exact ⟨sq y (List.mem_append_left rows6 ht), wr0 y ht⟩
  · intro y h
    have ht := List.mem_append_right rows2 h
    exact ⟨sq y (List.mem_append_left rows6 ht), wr0 y ht⟩
  · intro y h
    refine ⟨sq y (List.mem_append_right _ h), ?_⟩
    simp only [rows6,List.mem_cons,List.not_mem_nil,or_false] at h
    rcases h with e|e|e|e|e|e <;> rw [e] <;> simp [wr,liftSix,liftOne] <;> grind
  · exact hw

end Normalized44
