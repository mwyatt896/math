# Yang–Mills §§1056–1062 | Conditional deviation near the worst mean

Continuation of Yang-Mills-1042-1055.md under its analytical assumptions for SU(2) Wilson strips. Fields are normalized by β before squaring. All rates are lattice rates.

## 1056. Split by the actual conditional mean

Given the complement of A_k, x is the squared norm of a sum of four or five independent tilted sphere vectors and y is fixed. Put μ=E x and M=5+20F(6b)² as before. If μ≤M−1/2, the affine resolvent already saves half its slope. Thus a deviation bound is only needed for μ>M−1/2. This excludes four terms since 4+12F²≤M−1. The split is used only inside conditional expectations. No derivatives of the case indicator enter.

## 1057. Select one summand

Omit each of five vectors in turn. The average second moment of the remaining sum W is 4+3(μ−5)/5 by counting cross terms. Choose an omission attaining at least that value using only the conditional laws. Write R=|W|. The product tilt gap 3 gives

    3 Var R ≤ E Σ_j [1−(W·Z_j/R)²] ≤ 4−E R²/4.

The second inequality follows by Cauchy. Regularize the norm at zero and take limits. Consequently (E R)²≥13 E R²/12−4/3>2.2² at the checked b.

## 1058. A uniform density estimate

Given W, project the omitted independent vector onto W/R. For tilt length t≤2.7 and axial component of absolute value a, its density at a coordinate of absolute value z is bounded above by

    2√(1−z²) exp(az+(t²−a²)(1−z²)/6) / [π(1+t²/8+t⁴/192)].

The sphere slice contributes the semicircle density. Its transverse exponential average is sinh(u)/u≤exp(u²/6) by the power series, with u²=(t²−a²)(1−z²). The denominator retains three positive terms of the four-coordinate partition function. The script bounds this expression by 2 on 27 by 100 rectangles, maximizing the upper quadratic in a exactly. Thus for any center c the expected absolute projection difference is at least the integral of 1−4r from 0 to 1/4, namely 1/8.

## 1059. Return to the two fields

Since x=R²+1+2R times the projection (meaning x=R²+1+2R Z for projection Z), conditioning on W gives E|x−y|≥E R/4>0.55 in the high-mean case. No joint independence of the two fields is used.

## 1060. Convert either saving into a cost reduction

In §1052 notation use slope s, a=1−sM, B=a+25s, w=0.0014, and K from §1055. Keep Ks/B²≥2w. For U(x)=q+K−K/(a+sx), charge U(x)−w|x−y|. The baseline conditional resolvent mean is 1−s(M−μ). In the high-mean case the added denominator saves at least 0.55Kw/(K/a+25w)² by reciprocal subtraction. Set

    ε=0.95 × 0.55w × [(K/B)/(K/a+25w)]².

Lowering q by ε costs at most (100/99) ε B²/K since εB/K≤0.01. This is covered by the high-mean saving or by s/2 in the low-mean case, as checked directly. Average the two orientations as in §1052. The derivative counts and temporal estimate remain unchanged.

## 1061. Isolate the improvements

At b=0.442 the previous 60-cell cost was 3.006576. The 120-cell calculation gives the following zero-weight costs.

| Variant | Cost |
|---|---:|
| No joint correction, mode 1 | 3.000224693 |
| Previous variance correction, mode 3 | 2.999970728 |
| Conditional split, mode 2 | 2.996526956 |

The finer partition with the old correction already crosses 3 narrowly. The new estimate increases the margin and raises the diagnostic exponent from about 0.00879 to 0.09576.

## 1062. Transfer and limits

Wilson-1056-1062.py checks rational cosh upper bounds at 0.210 for b=0.441 and 0.095 for b=0.442. Apply the §1053–55 weighted strip argument under the inherited hypotheses. At b=0.443 the cost 3.009875 remains inconclusive. Floating acosh outputs are diagnostics. These checks do not verify the earlier analytic chain or construct a continuum theory. A further step is to replace the uniform density ceiling by a tilt-dependent concentration integral and bound the remaining cell discretization loss separately.
