import WyattScaleBuffer

/- Actual Wilson configurations and microscopic insertions, with no claim
that straight products push forward the interacting law at the next grade. -/
set_option autoImplicit false
noncomputable section
open YangMills
namespace WyattYM.Scale
variable {g : GaugeGroup} (A : Selection g)

theorem pathZero (N j : ℕ) (x : Site (side A N j)) (i : Axis) :
    path A N j x i 0 = embed A N j x := by
  ext a
  by_cases h : a = i <;> simp [path,h]

theorem pathNext (N j : ℕ) (x : Site (side A N j)) (i : Axis) (d : ℕ) :
    path A N j x i (d+1) = path A N j x i d + Pi.single i 1 := by
  funext a
  by_cases h : a = i <;> simp [path,h,add_assoc]

theorem pathEnd (N j : ℕ) (x : Site (side A N j)) (i : Axis) :
    path A N j x i (factor A N) = embed A N j (x + Pi.single i 1) := by
  funext a
  by_cases h : a = i
  · subst a
    have eq : (x + Pi.single i 1 : Site (side A N j)) i =
        ((((x i).val:ℤ)+1:ℤ) : ZMod (side A N j).val) := by simp
    rw [embedCoord A N j _ _ _ eq]
    simp [path,embed,add_mul]
  · simp [path,embed,h]

def chain (N j : ℕ) (x : Site (side A N j)) (i : Axis)
    (U : Configuration g (side A (N+1) j)) : ℕ → g.image
  | 0 => 1
  | d+1 => chain N j x i U d * U (path A N j x i d,i)

def block (N j : ℕ) (U : Configuration g (side A (N+1) j)) : Configuration g (side A N j) :=
  fun e => chain A N j e.1 e.2 U (factor A N)

def gauge {l : ℕ+} (t : Site l → g.image) (U : Configuration g l) : Configuration g l :=
  fun e => t e.1 * U e * (t (e.1 + Pi.single e.2 1))⁻¹

theorem chainGauge (N j : ℕ) (x : Site (side A N j)) (i : Axis)
    (t : Site (side A (N+1) j) → g.image) (U : Configuration g (side A (N+1) j)) (d : ℕ) :
    chain A N j x i (gauge t U) d =
      t (embed A N j x) * chain A N j x i U d * (t (path A N j x i d))⁻¹ := by
  induction d with
  | zero => simp [chain,pathZero]
  | succ d ih =>
    rw [chain,chain,ih,pathNext]
    simp [gauge,mul_assoc]

theorem blockGauge (N j : ℕ)
    (t : Site (side A (N+1) j) → g.image) (U : Configuration g (side A (N+1) j)) :
    block A N j (gauge t U) = gauge (t ∘ embed A N j) (block A N j U) := by
  funext e
  unfold block gauge
  exact (chainGauge A N j e.1 e.2 t U _).trans (by rw [pathEnd]; rfl)

theorem pullGauge (N j : ℕ) (v : A.C.Token) (x : Site (side A N j))
    (t : Site (side A (N+1) j) → g.image) (U : Configuration g (side A (N+1) j)) :
    A.C.insertion N (A.order j) v x (block A N j (gauge t U)) =
    A.C.insertion N (A.order j) v x (block A N j U) := by
  rw [blockGauge]
  exact A.lattice.regular.invariant N (A.order j) v x _ _

theorem chainCongr (N j : ℕ) (x : Site (side A N j)) (i : Axis)
    (U V : Configuration g (side A (N+1) j)) (m : ℕ)
    (eq : ∀ d, d < m → U (path A N j x i d,i) = V (path A N j x i d,i)) :
    chain A N j x i U m = chain A N j x i V m := by
  induction m with
  | zero => rfl
  | succ m ih =>
    rw [chain,chain,ih (fun d hd => eq d (by omega)),eq m (by omega)]

def exterior (N j : ℕ) (c : Color) (x : Site (side A N j)) :=
  ∀ k : Centers A j, color A k = c → ¬ box A N j k x

theorem blockExterior (N j : ℕ) (c : Color)
    (U V : Configuration g (side A (N+1) j))
    (eq : ∀ e, exterior A (N+1) j c e.1 → U e = V e) (e : Site (side A N j) × Axis)
    (left : exterior A N j c e.1) (right : exterior A N j c (e.1 + Pi.single e.2 1)) :
    block A N j U e = block A N j V e :=
  chainCongr A N j e.1 e.2 U V _ (fun d hd =>
    eq _ (pathExterior A N j e.1 e.2 c left right ⟨d,hd⟩))

/-- The November support theorem requires both endpoints in the stencil.
Consequently, exterior stencils pull back to the finer exterior. -/
theorem pullLocal (v : A.C.Token) :
    ∃ stencil : Finset (Axis → ℤ), ∀ N j (x : Site (side A N j)) (c : Color),
    let sites := stencil.image fun z => (fun i => (z i : ZMod (side A N j).val)) + x
    (∀ y ∈ sites, exterior A N j c y) → ∀ U V : Configuration g (side A (N+1) j),
    (∀ e, exterior A (N+1) j c e.1 → U e = V e) →
    A.C.insertion N (A.order j) v x (block A N j U) =
      A.C.insertion N (A.order j) v x (block A N j V) := by
  obtain ⟨st,hst⟩ := A.lattice.regular.localSupport v
  refine ⟨st,?_⟩
  intro N j x c sites safe U V eq
  exact hst N (A.order j) x _ _ fun e l r => blockExterior A N j c U V eq e
    (safe _ l) (safe _ r)

#print axioms pathZero
#print axioms pathNext
#print axioms pathEnd
#print axioms chainGauge
#print axioms blockGauge
#print axioms pullGauge
#print axioms chainCongr
#print axioms blockExterior
#print axioms pullLocal
end WyattYM.Scale
