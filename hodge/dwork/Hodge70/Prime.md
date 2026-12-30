# I. Twice an odd prime

> **Work in progress** · [Research overview](../../README.md) · [Verification scope](../../CHECKS.md)

## 1. Classification

For n=2p with p an odd prime there are 2p pure profiles plus six more precisely when p=5 or 7. Their ordered dimension is

    (2p)! [p/2 + 2^(−p) + 3/4 · 1_{p∈{5,7}}].

Under B's geometric comparisons they are algebraic on every smooth finite complex Dwork fibre. A §4 identifies them with the full rational primitive Hodge space only at very general parameters. This small-dimensional reduction does not invoke algebraicity for general CM abelian varieties.

## 2. Midpoint obstruction

Let M and V be the missing and doubled residues of C §2, both of cardinality h here, with 0 missing. They alternate after all unit dilations. Two elements in the same set cannot differ by a unit. For h≥3 each set has a single parity since a cross-parity pair must differ by p, leaving no place for a third element. Hence M is even. For any distinct pair in M choose a unit taking the difference to 2 modulo 2p. The intervening odd residue must be doubled. Thus V is odd and modulo p contains the midpoint of every distinct pair in M. The reverse condition follows identically.

Let A,B be their images in the prime field. Both have size h by parity. The polynomial

    (x−y) ∏_{b∈B} (x+y−2b)

vanishes on A×A. For 4≤h<p its coefficient at x^(h−1)y² equals binom(h,2)−h=h(h−3)/2 ≠ 0. Yet this coefficient must vanish. Take all h first coordinates and any three second coordinates in A. Sum polynomial values divided by the two products of node differences at each grid point. Univariate Lagrange interpolation annihilates powers below h−1 and 2 respectively and takes the threshold powers to one. Total degree h+1 leaves exactly the displayed coefficient. This rules out every intermediate h.

For h=3 and p>3 let c be the average of A. The three pair midpoints are distinct, so B=c−(A−c)/2. Its average is c. Applying the reverse relation gives A−c=(A−c)/4. A nonzero member has orbit length 1,2 or 3 under multiplication by four. Hence p divides 3, 15 or 63. Only 5 and 7 remain. The case p=3,h=3 is alternating.

## 3. Enumeration

For h=1, V={p}. For h=2 a pair is either antipodal or has a single parity. The parity of the sum difference forces exactly one antipodal pair. If M={0,p}, then V={a,2p−a}, 1≤a<p, by the sum. Otherwise M={0,2a} and V={a,a+p}, 1≤a<p. Dilation permutes each list since a may be replaced by its negative in the first and reduced modulo p in the second. Both lists alternate and have the required sum. For h=p all evens are missing and all odds doubled. The number of orderings per profile is (2p)!/2^h.

Prime.py enumerates all disjoint sets for p=3,5,7 and tests all units. It obtains exactly six extra triples each for 5 and 7 and checks the base lists through p=97. Prime.lean checks small pairing capacity under the reverse midpoint constraint, the doubled coefficient identity and the arithmetic orbit obstruction. The polynomial grid argument is written mathematics.

## 4. Surface endpoints

For h=1,2 use B's symmetric row on n−h distinct singleton residues. Eliminating the product and its partner leaves 2h variables. For h=p take two complete odd blocks of size p. Pair the even number of auxiliaries in each block by Newton elimination. The two remaining variables give a binary quadratic.

For p=5,7 and h=3 take all odd residues once as a block. Pair each extra odd v with v+p modulo 2p whenever this even residue is present. Prime.lean verifies that the number of pairs is two at p=5 and three at p=7. At p=5 the block sizes are (5,2,2,1), leaving four variables after pairing squares. At p=7 they are (7,2,2,2,1). The size-seven product contributes a square after completing the coupling. Pair this square with the spare middle square of the three size-two blocks, leaving four variables. Distinctness inside each block ensures noncancellation under the first average.

The quotient cone is smooth off the vertex by the chain rule from the original smooth fibre, and removing split products preserves that property. For weighted suspension, finite transfer and rotated paths see H68 A and H67 Quotient. On surface endpoints pull back to a resolution and apply Lefschetz (1,1), then push forward. The geometric comparison remains subject to independent audit.
