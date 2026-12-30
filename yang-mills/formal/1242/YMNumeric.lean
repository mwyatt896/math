import YMSectorCosts
import YMCell443
import YMFit443
import YMCell444
import YMFit444
import YMCell445
import YMFit445
import YMCell446
import YMFit446

/- Assemble the finite tables and temporal inequalities at the *same*
spatial cost. This is a computation on the specified expressions. -/
namespace YMNumeric
open YMFit YMSectorTime
noncomputable section
theorem liftCost {x y : ℚ} {z : ℝ} (a : x < y) (b : (y:ℝ) ≤ z) : (x:ℝ) ≤ z :=
  le_trans (by exact_mod_cast a.le : (x:ℝ) ≤ (y:ℝ)) b

def S443 : ℝ := (spatial b443 117 58 67 cells443 : ℚ)

theorem check443 :
    YMCell.audit (443/1000) cells443 = true ∧ Pass 0.443 0 S443 ∧ Pass 0.443 0.145 S443 := by
  have hh : spatial b443 117 58 67 cells443 < 2207136443/1000000000 := terminal443.2.2.2.2.2.2.1
  exact ⟨YMCell.validated443, base443 _ (liftCost hh (by norm_num)), weighted443 _ (liftCost hh (by norm_num))⟩

def S444 : ℝ := (spatial b444 117 59 67 cells444 : ℚ)

theorem check444 :
    YMCell.audit (444/1000) cells444 = true ∧ Pass 0.444 0 S444 := by
  have hh : spatial b444 117 59 67 cells444 < 2218309026/1000000000 := terminal444.2.2.2.2.2.2.1
  exact ⟨YMCell.validated444, base444 _ (liftCost hh (by norm_num))⟩

def S445 : ℝ := (spatial b445 117 59 68 cells445 : ℚ)

theorem check445 :
    YMCell.audit (445/1000) cells445 = true ∧ Pass 0.445 0 S445 ∧ Pass 0.445 0.13 S445 := by
  have hh : spatial b445 117 59 68 cells445 < 2229502351/1000000000 := terminal445.2.2.2.2.2.2.1
  exact ⟨YMCell.validated445, base445 _ (liftCost hh (by norm_num)), weighted445 _ (liftCost hh (by norm_num))⟩

def S446 : ℝ := (spatial b446 117 59 68 cells446 : ℚ)

theorem check446 :
    YMCell.audit (446/1000) cells446 = true ∧ Pass 0.446 0 S446 ∧ Pass 0.446 0.14 S446 := by
  have hh : spatial b446 117 59 68 cells446 < 2240714407/1000000000 := terminal446.2.2.2.2.2.2.1
  exact ⟨YMCell.validated446, base446 _ (liftCost hh (by norm_num)), weighted446 _ (liftCost hh (by norm_num))⟩

#print axioms liftCost
#print axioms check443
#print axioms check444
#print axioms check445
#print axioms check446
end
end YMNumeric
