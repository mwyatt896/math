import Std

namespace Wilson1070

/-- Scalar step of §1064. The covariance estimates and the expectation
    comparison are hypotheses, not assertions about the Wilson law. -/
theorem highMeanMAD (μ linear pairs variance mad : Rat)
    (high : 10 ≤ μ)
    (hlinear : 4 * (12/100 : Rat) * (μ - 5) ≤ linear)
    (hpairs : 10 * (2 * (19/100 : Rat)^2 + 2 * (19/100 : Rat) * (12/100)) ≤ pairs)
    (decomposition : variance = 4 * linear + 4 * pairs)
    (comparison : variance ≤ 15 * mad) :
    (14312/1000 : Rat) ≤ variance ∧ (95/100 : Rat) ≤ mad := by
  grind

#print axioms highMeanMAD
end Wilson1070

namespace Wilson1070
theorem alignedMAD (variance mad gain : Rat)
    (gain_floor : 16/100 ≤ gain)
    (variance_floor : 14312/1000 + gain ≤ variance)
    (comparison : variance ≤ 15 * mad) :
    (964/1000 : Rat) ≤ mad := by
  grind

theorem blockStep (coarse fine cross charge : Rat)
    (young : 2 * cross ≤ 2 * charge + fine / 2) :
    coarse - 2 * charge + fine / 2 ≤ coarse + fine - 2 * cross := by
  grind

theorem angleRange :
    (0 : Rat) < 1/(324/100) - (119/1000)/3 - 32/(48*16) := by
  grind
#print axioms alignedMAD
#print axioms blockStep
#print axioms angleRange
end Wilson1070
