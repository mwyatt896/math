# Hodge 44 · Branch 1 — The normalized interpolation obstruction

> **Work in progress** · [Research overview](../../../README.md) · [Verification scope](../../../CHECKS.md)

## Claim and exact input

Take six variables over any characteristic-zero commutative ring containing elements $i,w$ with $i^2=-1$, $w^2=-5$. Use $t=4w$ for the geometric application. At the level of squared coordinates take all permutations of
$$
(1,-1,0,0,0,0),\quad (1,1,-1,-1,0,0),\quad (1,1,1,1,1,-5).
$$
For the first two lists retain only those with positive first nonzero entry. Choose the roots $0,1,i,w$ respectively for the entries $0,1,-1,-5$. From each of the resulting 15, 45 and 6 rows take all 32 even sign changes, retaining multiplicity. The total is 2112 signed lifts. The projective row counts are 30, 360 and 96. Each point occurs with multiplicity 16, 4 and 2 respectively. The first two sets have zero coordinates, so the signs on those coordinates absorb the total sign constraint. Multiplication by a common sign identifies pairs of lifts. At the torus every sign matters and common negation gives the only identification. The script checks the three multiplicities on the exact lists in Lean.

Write $A_s$ for the mean on a support-size orbit. Set $\lambda_s=1/3,1/3,1/63$ in order and $W=\prod x_j$. The target $u=\lambda W^2$ has values $0,0,-5/63$. If division is unavailable, use the equations cleared of denominators below.

**Finite conclusion.** The target lies outside the image of octic evaluation. Even allowing quartics $G$ and octics $H$ together, no pair realizes $G/\lambda-H=u$. The proof evaluates polynomials with arbitrary coefficients and arbitrary finite term lists. It requires no computed rank of the full matrix.

## Proof and audit

The sign sum for a monomial with exponents $m_j$ is its value times
$$
\prod_{j=0}^4 \big(1+(-1)^{m_j+m_5}\big).
$$
The five generators independently flip coordinate $j$ and the last coordinate. This identity is proved by induction on the sign operations. Mixed parity vanishes. For even exponents the value is an integer monomial of half-degree on the squared rows. For odd exponents it is $W$ times such a monomial, with half-exponents rounded down. In the relevant degrees the only all-odd case has one remaining squared coordinate. It vanishes after summing over the six torus patterns, and the boundary factor $W$ is zero.

The original functional is $T=-135A_2+15A_4+7A_6$. Dividing the interpolation rows by $\lambda$ transports the functional to
$$
T_8(v)=T(\lambda v)=-45A_2(v)+5A_4(v)+A_6(v)/9 .
$$
On unaveraged sign sums over the three sets of squared rows, the integer weights $(-54,2,7)$ give $32\cdot6\,T$. The weights $(-162,6,1)$ give $32\cdot54\,T_8$. Lean checks the two weighted tables of all degree-two and degree-four half-exponents by kernel reduction. The preceding sign argument and linearity then prove annihilation for arbitrary quartics and octics. Multiplying the latter weights by the coordinate factors $1/\lambda_s$ yields nine times the former weights. The same functional therefore kills both terms of $G/\lambda-H$. Applying it to $63u$ gives $6\cdot32\cdot(-5)=-960$, which contradicts annihilation. The normalized value is $-5/567$. Applying the original functional to the unscaled octic $\sum x_j^8$ instead gives $4200$, a deliberate negative control.

## Verification scope

The standalone Lean file contains 27 checked theorems. The key names in namespace Normalized44 are liftSystem for the explicit square roots, paired and avgMon for actual sign sums, squareMon for reduction to squared rows, allPolynomials for sums with arbitrary coefficients, and obstruction, cokerNonzero and quarticAndOctic for the cleared equations. The only required nonvanishing constant in obstruction is 960. The characteristic-zero corollaries supply it. The index of the representative points in projective space and their identification with all singularities of the quadric section are a separate geometric argument. The no-interpolation result on this subset already rules out interpolation on any larger set containing these same rows with the indicated target.

The script reads the Lean patterns, constructs the actual signed lifts and deduplicates by projective common sign. It independently checks 126 quartic and 1287 octic exponent vectors using integer arithmetic in the two quadratic rings, and verifies normalization by rational arithmetic. Connecting the resulting finite cokernel class to coherent cohomology remains a separate theorem.

Run from this folder with Python 3 and the indicated Lean toolchain.

```sh
elan run leanprover/lean4:v4.33.0-rc1 lean Normalized.lean
python3 -B check.py
```
