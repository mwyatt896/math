import YMSharp
open MeasureTheory Finset
namespace YMSharpColumn
variable {P E G : Type} [DecidableEq E] [Fintype E] [Fintype P] [Group G]
  [TopologicalSpace G] [IsTopologicalGroup G] [CompactSpace G] [MeasurableSpace G]
  [BorelSpace G]
def faces (a b c d : P → E) (p : P) : Finset E := {a p,b p,c p,d p}
noncomputable def link (a b c d : P → E) (tr : G → ℝ) (β : ℝ) (i : E) (U : E → G) :=
  YMMeasure.law (YMHaar.normalized G) (fun y =>
    let W := Function.update U i y
    β * ∑ p, tr (W (a p)*W (b p)*(W (c p))⁻¹*(W (d p))⁻¹))
theorem wilson (a b c d : P → E) (tr : G → ℝ) (ht : Continuous tr)
    (htr : ∀ x, |tr x| ≤ 1) (β : ℝ)
    (deg : ∀ j, (univ.filter fun p => j ∈ faces a b c d p).card ≤ 6)
    (j : E) (U V : E → G) (agree : ∀ e, e ≠ j → U e = V e)
    (f : E → G → ℝ) (hf : ∀ i, Continuous (f i)) (h : ∀ i x, |f i x| ≤ 1/2) :
    (∑ i ∈ univ.erase j, |(∫ x, f i x ∂link a b c d tr β i U) -
      (∫ x, f i x ∂link a b c d tr β i V)|) ≤ Real.tanh |β| * 18 := by
  let F := faces a b c d
  let T := fun p (W : E → G) => tr (W (a p)*W (b p)*(W (c p))⁻¹*(W (d p))⁻¹)
  have loc : ∀ p U V, (∀ e ∈ F p, U e = V e) → T p U = T p V := by
    intro p L R eq
    unfold T
    rw [eq (a p) (by simp [F,faces]), eq (b p) (by simp [F,faces]),
        eq (c p) (by simp [F,faces]), eq (d p) (by simp [F,faces])]
  have sz (p : P) : (F p).card ≤ 4 := by
    unfold F faces
    exact (card_insert_le _ _).trans (Nat.succ_le_succ
      ((card_insert_le _ _).trans (Nat.succ_le_succ
        ((card_insert_le _ _).trans (Nat.succ_le_succ (card_singleton _).le)))))
  refine le_trans ?_ (mul_le_mul_of_nonneg_left (YMIncidence.column F sz deg j) (by rw [Real.tanh_eq_sinh_div_cosh]; exact div_nonneg (Real.sinh_nonneg_iff.mpr (abs_nonneg β)) (Real.cosh_pos _).le))
  rw [Finset.mul_sum]
  apply sum_le_sum
  intro i _
  exact YMSharp.single (YMHaar.normalized G) F T loc
    (fun p => ht.comp (YMAction.continuous_plaquette (a p) (b p) (c p) (d p)))
    (fun _ _ => htr _) β i j U V agree (f i) (hf i) (h i)
#print axioms wilson
end YMSharpColumn
