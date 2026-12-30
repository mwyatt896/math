# The transverse elliptic factors and an infinitesimal test

> **Work in progress** · [Research overview](../../README.md) · [Verification scope](../../CHECKS.md)

## 1. Trace projectors before any deformation

At fixed generic $U$ let $C$ be the smooth complete model of the transverse hyperelliptic curve, and $\phi:C\to E_U$ the actual point map. For the common first side its radical is $\eta$, and for the parameter-ten partner use $w=(r-2)^2w_v$. These give genera three and four. Denote either radical by $w$. The corresponding holomorphic differentials have basis $r^j dr/w$, $0\le j<g$. The map satisfies
$$
 \phi^*e=\alpha\,q(r)\,dr/w,\qquad
 q=r-2\ \text{or}\ r^2(r-5)
$$
for nonzero factors $\alpha$ independent of $r$. The abscissa $\ell$ is a quotient of coprime polynomials in $r$ up to scalar factors in $U$. Its degree $m$ is the degree of $\phi$, since the source and target maps to their coordinate lines both have degree two. Equivalently, for generic target ordinate each abscissa preimage gives precisely one sheet.

On coefficient columns the idempotent $\phi^*\phi_*/m$ is the column of $q$ times the row of traces $\operatorname{Tr}(r^j/q)$ divided by $m$. Indeed express each differential as $r^j/(\alpha q)$ times $\phi^*e$ and apply trace. With the coordinate order above, the map degrees and the unnormalized rows are
$$
 (48,\ (0,48,288)),\qquad
 (21,\ (-3/4,-3/2,-3,6)).
$$
For example, the common first projector sends $A+Br+Cr^2$ to $(B+6C)(r-2)$. The second at $8i$ is a genus-one curve with degree-twelve map and the identity projector on its one holomorphic differential.

To verify these identities use the generic abscissa equation $M=A(r)-lB(r)=0$, with scalar changes of the target coordinate allowed. The sum of $r^j/q$ over its roots is minus the sum of the residues of $(r^j/q)\,d\log M$ at the zeros of $q$ and infinity. At a double pole one also takes the derivative of $M'/M$. Projectors501.py implements this over the rational function field and checks rank and idempotence. The trace rows are independent of the target point and of $U$. The complementary projectors have ranks two and three on holomorphic differentials. On rational first cohomology the corresponding complementary dimensions are four and six by Hodge decomposition.

## 2. A deformation that allows the first pencil to change

For the compact class alone, isolation along the Dwork pencil follows immediately. If the transported class stayed Hodge then its period against $e_1$ would remain zero. The first derivative is the nonzero compact period against $e_2$. In particular the local Hodge condition on that one-dimensional pencil cuts a reduced point. This does not say whether the auxiliary branch data can move at fixed $c$.

Here is a stronger local test for a specified ansatz. Use constants $k,l,m,p,C,a$ and put $R=kr^2+lr+m$. Use the base point $(-2,-32,88,1,10,2)$. The two variants have
$$
 T=(r-a)^2R,\qquad P=p(r-C)^3(r-a)^5,\qquad
 F_u=U^2-TU+P.
$$
The parameter $U$ denotes the corresponding fixed elliptic parameter, $u$ or $v$, in separate tests.

* At ten use $s=r,\ c=C$, allowing all six parameters. Up to a nonzero constant, the second transverse square is
$$
 F_v=r\left((r-a)^5U^2+r^3(r-a)^2RU/p+r^6(r-C)^3/p\right).
$$
* At $8i$ fix $a=2$ and use $s=i(r-2),\ c=i(C-2)$, allowing five parameters. The second transverse square is
$$
 F_v=U^2-RU/p+(r-a)(r-C)^3/p.
$$

These follow directly from $v=Z/u$, $T_v=ZT/P$, $P_v=Z^2/P$, absorbing square factors into the radical. Factors independent of $r$ may be removed after a local scalar extension. Work at generic $U$.

**Claim.** For a simultaneous first-order deformation of the two displayed morphisms of smooth completed transverse curves into the respective fixed targets $E_U$, all the listed parameter velocities vanish. The morphisms themselves are allowed to change. The claim does not treat splitting the prescribed root multiplicities, a different base or a different starting pair of maps.

**Proof.** On $w^2=F(r)$ the point map pulls back a fixed invariant differential to $q\,dr/w$ up to a nonzero scalar. For the two first sides use $q=r-2$ and genus three, and for the two partners take $q=r^2(r-5),1$ and genus four, one respectively. The varying holomorphic differential has an arbitrary numerator velocity $\dot q$ of degree at most $g-1$, with any scalar variation absorbed. Since the target is fixed, its cohomology class must be horizontal. Equivalently differentiate on the complement of the branch points at fixed $r$. Variation of the pullback of a closed differential is the differential of contraction with the velocity, by the chain rule locally on the target. This contraction is a rational function. Taking its odd part gives $h/w$ for rational $h$. Thus
$$
 2F\dot q-q\dot F=2Fh'-F'h.
$$
A pole of $h$ of positive order $b$ at an ordinary finite point gives a pole of order $b+1$ on the right. At a simple root of $F$ its coefficient is proportional to $-2b-1$ at order $b$. Both are impossible. At infinity the leading coefficient for degree $d$ is proportional to $2d-2g-2$ in degree $d+2g+1$, whereas the left has degree at most $3g+1$. Thus $h$ is polynomial of degree at most $g+1$.

Collect all coefficients in degrees zero through $3g+1$. Eliminate the $g+(g+2)$ nuisance columns $2Fr^j$ and $F'r^j-2F(r^j)'$ by taking their left kernel. They are independent at the indicated smooth samples. These specializations cannot falsely reject a generic solution with parameter velocities constant in $U$. If the right side is in their span generically, all corresponding augmented minors vanish identically, and at a specialization retaining the full column rank it must still be in the span. Thus the specialization also works if a chosen formula for a nuisance coefficient has a denominator there.

Rigidity501.py constructs the matrices from the equations. In the six-parameter case the two blocks at $U=2$ have ranks three and four, with joint rank **six**. In the five-parameter case the blocks at $U=2$ have joint rank four. Adding $U=3$ gives **five**. Exact nonzero maximal minors and the one-sided kernels are in the reference output. This proves the claim. In particular no deformation through these two coefficient patterns reaches another parameter to first order.

A different component could exist. A useful search would eliminate the unknown differential from the corresponding generic equations on an altered branch profile, keeping smoothness and the common-cover twist. A local rank obstruction cannot exclude isolated solutions elsewhere.
