# Yang–Mills §§1263–1272 · Which margins can the iteration reach?

20 December 2026 · Six parallel branches and joint verification

**Decision.** Test two positive time lags for each word under the original phase average. Before paying for more iterations, bound the best margin the record can support. A shared symmetry can make a target unreachable even when the update is optimal. On a periodic geometry the opposite cut contributes a measurable correction. The physical Wilson margin and continuum comparison remain open.

## §1263 · Fixed-record iteration (01–12, 64)

At one cutoff let $D$ be the trial record, $Q$ its conditional projection, $T$ an ordered color sweep and $y$ a target visible to every color. For $x$ measurable on $D$ use
$$q_0=x,\qquad q_{r+1}=q_r+QT^*(y-Tq_r),\qquad C(q)=\|y\|^2-\|Tq-y\|^2.$$
For any trial $u$ on that record, Land1272 proves
$$r(C(u)-C(q_r))+\|q_r-u\|^2\le\|x-u\|^2.$$
Consequently the error converges to the infimum over that record. A strict feasible threshold is reached in finite time. This says nothing uniform about the number of steps without a cost bound. For instance a singular value of 0.001 leaves about 99.98% squared residual after 100 steps from zero in that mode. See Land.md.

## §1264 · Obstruction independent of sweep order (13–18)

For a visible $h$ with $Qh=0$, every admissible trial satisfies $\langle Tq,h\rangle=0$. Thus
$$C(q)\le\|y-h\|^2.$$
If visible $w$ has $Qw=Qy$ and equal norm, putting $m=(y+w)/2$ gives the exact identity
$$C(q)=\tfrac12(\|y\|^2+\langle y,w\rangle)-\|Tq-m\|^2.$$
Dual1272 checks both results. Even a nonsymmetric sweep cannot evade this obstruction. Enlarging the record may change it. A reflection fixing each spatial link on a slice works for readings of that slice. Invariance of a record as a set alone does not make all its functions invariant.

## §1265 · The opposite cut (55–60)

On a time circle of length $2B$, take $O$ strictly inside $(1,B-1)$ and let $R$ be its time reflection about zero. Write $P_{a,b}$ for prediction on the spatial slices $X_a,X_b$. Set
$$y=P_{1,B+1}O,\quad w=P_{-1,B-1}R,\quad U=P_{1,B-1}O,\quad V=P_{-1,B+1}R.$$
Assume reflection symmetry and conditional separation across the indicated spatial cuts. Write $c=\langle O,R\rangle=\|P_{0,B}O\|^2$ and $C_1=\|y\|^2$. The replacement of $O$ by $y$ against $R$ is valid, as is replacing $R$ by $w$ against $O$. Replacing both at once can fail because $y$ reads $X_{B+1}$ inside the reflected interval.

The correction is
$$b=\langle y,w\rangle-c=\langle U-y,V-w\rangle,\qquad |b|\le f=\|U-y\|^2.$$
Indeed the first two replacements give $b=\langle O-y,R-w\rangle$. The residual $O-U$ pairs to zero against $R-w$, which lies outside the smaller open interval. The reflected residual $R-V$ similarly pairs to zero against $U-y$. Reflection gives equal increment norms. The same separation gives $P_{1,B+1}U=y$, hence $f=\|U\|^2-C_1$. The algebra through the absolute bound is checked by farCorrection under the stated orthogonality and norm hypotheses. Their geometric realization is a paper step.

Mirror.py enumerates all 1,024 binary rings of length ten with edge weights 2 for agreement and 1 otherwise. For $O=X_3$, $C_1-c=0$ but $b=-103680/8716961$. Under the common projection and visibility hypotheses even the best credit falls strictly below $c$. This is a control on the reasoning, not evidence for a Wilson obstruction of that sign.

## §1266 · A sufficient iteration budget (66–67)

Take a comparison trial $u$ and numbers $\kappa,\delta>0$. The new joint theorem mirrorBudget checks that
$$2\|Tu-m\|^2+ f+2(\kappa+\delta)C_1\le C_1-c,\qquad
\|x-u\|^2\le R_0 C_1,\quad R_0\le r\delta,\quad r\ge1$$
imply $C(q_r)\ge c+\kappa C_1$. Here $f$ can be any bound on $|b|$. Conversely if $C_1-c+b<2\kappa C_1$, no iteration using the same visible pair and record attains that margin. Between those tests use the signed correction before discarding a record. For a shifted record, recheck $Qy=Qw$ or use the general dual bound. No division by a possibly zero norm is needed.

## §1267 · Conditional information (19–30, 68)

Info.md decomposes the likelihood ratio by revealing the second slice one block at a time. The nonnegative function $W$ defined there bounds information by $\int W\,d\mu$ and squared prediction of a centered $h$ by $\int h^2 W\,d\mu$. To control a whole physical span one must bound this second quadratic form on that span. A strictly positive rare-copy example gives only 0.00001482 nats but squared prediction above 0.999997. Lean verifies the entropy and weighted integral inequalities under explicit inputs. The Wilson budget remains missing.

## §1268 · Half-slab integration (31–36, 65)

Slab1272 derives the two-copy and four-copy integral formulas from a continuous compact half-action and cancels the reference densities. Under agreement with the rectangular partition law, entropy at most $1/144$ nats yields directional defect at most $1/72$. For mutual information the reference must use the correct marginals. The Wilson link reindexing, Haar invariance under the required transformations and agreement of the actual rectangular actions with these glued integrals are still needed. See Slab.md.

## §1269 · Five-face separation (37–42, 63)

Five.py finds 280,175 connected families rooted at a face and 1,267 shapes after symmetry reduction. Each passes the full incidence test against direct and exterior competitors. FiveParity.py independently tests the weaker parity conditions using the same enumeration. Five.md gives the extreme-frequency witness $g$ for normalized fundamental SU(2) traces with distinct faces on the lifted lattice or periods at least 22. The eleven-face collision shows why this test cannot justify arbitrary depth by induction.

## §1270 · Combining the two finite branches (43–48, 61–62)

Cost.md derives the integrated shift estimate and adaptive interpolation. For two through four faces its incidence checks cover 109 shapes. Squared extraction cost has coupling degree 24 and 32 for triples and quadruples, respectively.

**Joint paper refinement for five faces.** Use $g$ from Five.md in place of the product-centered witness in Cost.md. If $s$ links occur there are $2^s$ extreme frequency choices, each coefficient bounded by one since the original trace product is bounded by one. Conditioning preserves the resulting $2^s$ supremum bound. Set each interpolation order $d_i$ to its target multiplicity. For every rejected rival the exhaustive incidence test gives a deficient link outside the conditional star, or simply a deficient link for a direct rival. Interpolation in that link is exact for the rival. Integrating in that rotation annihilates it by the extreme-frequency property. Other rotations do not depend on this rotation parameter. A missing link suffices for arbitrary continuous single-face terms. On the target, interpolation in all links is exact. The support and zero-mean arguments for the Gram bound are unchanged.

Thus in the notation of Cost.md use
$$C=\max_H (4e)^s\left[\prod_{i\in A_H}(2d_i+1)^2(8d_i)^{4d_i}\right](1+24|\beta|)^{40},$$
since $\sum d_i=20$. With $z_*=4^{-5}2^{12}e^{-20}$ the assembly bound is
$$D(v)\le \frac{19(1333620)^2\,16\,C}{12^2 z_*^2}\|Lf\|^2.$$
This substitutes a degree-40 bound for the conservative degree-320 estimate in Five.md, with potentially large constants. The derivation uses both paper arguments and finite enumeration. Lean verifies the integrated inequality given curvature and invariance, and scalar cost lemmas. No uniform bound as coupling grows follows.

## §1271 · Physical comparison (49–54, 69–70)

For each word use $v_x=(I-S_x)w_x$ with the original phase measure and $M_d=\int\mathrm{Re}\langle S_x^d v_x,v_x\rangle\,d\mu(x)$. Pair1272 proves a sufficient route via $M_{2n+2}\le q^2M_{2n}$ for every $n\ge1$ and a common $0<q<1$. This avoids identifying a selected-phase vector directly with an averaged finite reading. Pair.md specifies the two separated probes, required one-sided comparisons and phase continuity. The inner mesh limit precedes the outer volume limit. Both cuts must use common cofinal witnesses. With the hypotheses for every word, the checked conclusion is exclusion on $(0,-\log q)$. The physical hypotheses have yet to be proved.

## §1272 · Audit and decision (71–72)

Seven modules and a joint import audit produced 35 theorem reports, each with only standard Lean axioms. Adding 35 to the previous ledger of 1,611 gives 1,646 reported statements. Only this round's 35 were jointly audited here. The numbers label work assignments and do not count independent physical results. The costly upstream rebuild stayed paused.

**Next experiment.** Construct the two separated probes for one nontrivial Wilson word and its shifts on the same finite law. Record $C_1-c$, the signed opposite-cut term, and the midpoint error as quadratic forms on all linear combinations. Check the common projection and both visibility hypotheses before applying the ceiling. If it fails, retain the violating direction and change the trial record. If the ceiling permits a margin, seek a bounded-cost comparator and measure its cost as the mesh shrinks. Repeat over the dense word family with a shared contraction factor. In parallel, test the weighted information form on those same word directions. No positive cutoff-independent margin or completed continuum mass-gap proof is claimed.

