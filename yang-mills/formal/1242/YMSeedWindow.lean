import YMSeedRenew
import YMSeedBound

open MeasureTheory
namespace YMSeed.Wilson

theorem ratio (d : ℕ) :
    ((2:ℝ) * (d + 10) + 4)^4 * (1/8:ℝ)^(d+10) ≤ (24:ℝ)^4 * (1/8:ℝ)^10 := by
  induction d with
  | zero => norm_num
  | succ d ih =>
    rw [Nat.cast_succ, show d + 1 + 10 = d + 10 + 1 by omega, pow_succ (1/8:ℝ) (d+10)]
    refine le_trans ?_ ih
    have hd : 0 ≤ (d:ℝ) := by positivity
    have h : ((2:ℝ) * (d+1+10) + 4)^4 ≤
        (3/2 * ((2:ℝ) * (d+10) + 4))^4 :=
      pow_le_pow_left₀ (by positivity) (by linarith) 4
    rw [mul_pow] at h
    have h' := mul_le_mul_of_nonneg_right h
      (by positivity : 0 ≤ (1/8:ℝ)^(d+10))
    linarith only [h', show 0 ≤ (2 * ((d:ℝ) + 10) + 4)^4 * (1/8:ℝ)^(d+10) by positivity]

/-- A renewal comparison on 4-link observables, with a layer budget that
grows linearly in the side length, would suffice at fixed bare coupling.
Here the comparison rules on the two Wilson laws remain hypotheses. -/
theorem fixedWindow (n : ℕ) [NeZero n] (hn : 1 < n)
    (β : ℝ) (hβ : 0 ≤ β) (hs : β ≤ 1/24000)
    (patch : 24 < n → ∃ d : ℕ, n ≤ 2*(d+10)+4 ∧ ∀ t ∈ Set.Icc 0 β,
      ∃ R : ℕ → ℕ → ℝ → ℝ → Prop, YMSeed.Renew.Rules R ∧
        R (d+10) 4 1 (mean n t - mean (2*n) t)) :
    delta n β ≤ 1/1120 := by
  by_cases hsmall : n ≤ 24
  · apply smallSeed n hn β hβ
    have ht := mul_le_mul (pow_le_pow_left₀ (Nat.cast_nonneg n)
      (show (n:ℝ) ≤ 24 by exact_mod_cast hsmall) 4)
      (pow_le_pow_left₀ hβ hs 3) (by positivity) (by norm_num)
    linarith only [ht]
  obtain ⟨d,hd,hR⟩ := patch (by omega)
  let c := 3 * (1/8:ℝ)^(d+10)
  have hc : Continuous (fun t => mean n t - mean (2*n) t) :=
    (contMean n).sub (contMean (2*n))
  have hi := intervalIntegral.integral_mono_on (μ := volume) hβ (hc.intervalIntegrable _ _)
    (intervalIntegrable_const (c := c)) (by
      intro t ht
      obtain ⟨R,hp,hr⟩ := hR t ht
      exact (le_abs_self _).trans (YMSeed.Renew.four hp _ _ hr))
  rw [intervalIntegral.integral_const,sub_zero,smul_eq_mul] at hi
  rw [deltaFTC]
  have hnr : (n:ℝ) ≤ 2*(d+10:ℝ)+4 := by exact_mod_cast hd
  have heat := (mul_le_mul_of_nonneg_right
    (pow_le_pow_left₀ (Nat.cast_nonneg n) hnr 4)
    (by positivity : 0 ≤ (1/8:ℝ)^(d+10))).trans (ratio d)
  refine (mul_le_mul_of_nonneg_left hi (by positivity : 0 ≤ 6*(2*(n:ℝ))^4)).trans ?_
  unfold c
  linarith only [mul_le_mul heat hs hβ (by norm_num)]

#print axioms ratio
#print axioms fixedWindow
end YMSeed.Wilson

/-  Construction of the renewal relation on paper. The bridge to the actual
    periodic configuration spaces remains unformalized.

Take n > 24 and let r = floor((n-2)/2). Map the 2n torus to the n torus by
coordinate reduction, and pull a small configuration back by repetition.
For each oriented face of the larger torus, take its base point as origin.
Its four links have base points in [0,1]^4. Budget d, 0 ≤ d ≤ r, means the
current test depends on at most k links in [−(r−d),1+r−d]^4, each coordinate
relative to this origin. Even the largest box has width 2r+1 < n. Thus the
reduction map is injective on these links. Let R d k M z allow any z that
is the uniform average, over the initial faces, of the differences between
the two expectations (small minus large) of such continuous tests bounded
in absolute value by M ≥ 0. Initial tests are their plaquette half traces.
Every small plaquette has exactly 16 lifts. Hence the initial z equals the
difference of means. Empty supports produce zero differences.

For each test F independently, choose one link j of its support. Let G be
the Haar average in j and X be the coefficient t times the sum of the six
incident plaquette traces. In both laws the expectation of (F−G)exp(−X)
is zero by cancellation of the incident terms in the density followed by
Haar integration. For the small law, use injectivity in the enlarged box
to identify the unique tested copy of j and all six plaquettes. Consequently
the exact two children are G and (F−G)(1−exp(−X)). The first deletes j and
the second adds at most 24 links with base points shifted by at most one
in any coordinate. A constant test can use two zero children for differences.
The second norm is at most 2M·2·6/24000 = M/1000, since |X| ≤ 6/24000
and |exp(−X)−1| ≤ 2|X|. Use the same averaging weights for both children.
This gives the stated Rules and n ≤ 2r+4. The checked theorem handles
the consequences of those rules and the small boxes unconditionally.
-/
