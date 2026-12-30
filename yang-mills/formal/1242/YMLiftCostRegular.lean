import YMLiftCostAssembly
import YMWitness18Private
open YMWitness18 YMRotations
noncomputable section
namespace YMLiftCost
set_option maxRecDepth 12000
variable {L P : Type} [DecidableEq L] [Fintype L] [Fintype P]
variable (e : E ↪ L) (A B C D : P → L) (β : ℝ)

theorem regular18 (h : Regular e A B C D) (f : (L → Q) → ℝ) (hf : Continuous f) :
    (2*rho β + 1) * (∑ i, coeffSq A B C D β (embedded e i) f) ≤
        rho β * ∑ j, energy A B C D β (e (κ j)) f ∧
    (∑ i, coeffSq A B C D β (embedded e i) f) ≤
        rho β / (3*rho β + 1) * ∑ j, energy A B C D β j f :=
  assembled e A B C D β (localPrivate e A B C D h) f hf

theorem regular447 (h : Regular e A B C D) (f : (L → Q) → ℝ) (hf : Continuous f) :
    (∑ i, coeffSq A B C D 0.447 (embedded e i) f) ≤
        0.28313 * ∑ j, energy A B C D 0.447 j f :=
  assembled447 e A B C D (localPrivate e A B C D h) f hf

#print axioms regular18
#print axioms regular447
end YMLiftCost
