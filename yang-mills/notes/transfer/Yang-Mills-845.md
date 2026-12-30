# 845 · Which information does a temporal layer erase?
19 December 2026 · Sequel to §§839–844 · SU(2), unit coupling

Use the finite reflected bridge law of §840. Write X,Y for the inner and next endpoint records, f=q_r(X), I_r=Var f. For 1≤r<h both sides of this pair admit one more clean layer in the full path representation, because 2h−r−1≥1. The identity I_r−I_{r+1}=E Var(f|Y) is under that fixed outer horizon.

## Parallel erasure

Partition the spatial links into six colors by direction and parity of the sum of the two transverse coordinates. On even tori no plaquette contains two links of the same color. Use the same partition across replicas and endpoints. Choose one color C. Reveal the neighboring slices immediately before X and after Y, all temporal gauge variables on these three transitions, and X,Y outside C. Call this record R_C.

Given R_C the pairs (X_i,Y_i) for i in C are independent. Spatial half weights combine to single-link fields since only one unknown per plaquette remains. Temporal weights contribute fields or the interaction X_i·O_iY_i with O_i orthogonal. Thus these are exactly the pinned pair laws of §§721,736. Use their maximal correlation bound 1/4 at unit coupling. This step inherits that earlier lemma. A self-contained weaker constant is given below.

For each fixed record decompose f into orthogonal components f_S centered separately on each coordinate in S under the product X marginal. This is obtained by expanding the product of the coordinate means plus their complementary projections. Prediction onto Y_C preserves orthogonality of different supports by independence and centering. The tensor product on support S has norm at most 4^(−|S|). Consequently

    I_r−I_{r+1} ≥ E Var(f | Y,R_C)
                 ≥ E Σ_{S nonempty} (1−16^(−|S|)) ‖f_S‖²
                 ≥ (15/16) E Var(f | R_C).

The norm inside the expectation is conditional. The bound does not shrink as more links are included. It concerns the variance left AFTER revealing R_C. Do not sum color bounds without a divisor. One may take the maximum of the six averaged bounds.

For a weaker proof independent of the pair lemma, a conditional Y density at fixed X dominates e⁻² times the normalized single-site tilt from its Y field, since the interaction lies in [−1,1]. The corresponding X conditional also has a common component of mass e⁻². The two-step operator contracts oscillation by (1−e⁻²)². It is compact positive self-adjoint on the X marginal with continuous kernel, so each nonzero centered eigenfunction is continuous and has eigenvalue at most that factor. Replace 1/16 above by (1−e⁻²)².

## Remaining quantitative test

Let b_r be max_C E Var(q_r | R_C)/I_r when I_r>0. If a predictor reaches zero variance it stays there. Otherwise

    I_h ≤ I_1 exp(−(15/16) Σ_{r=1}^{h−1} b_r).

By §841, a positive linear lower bound αN on the sum for every swap step suffices. An exponentially small final variance also suffices independently. The lower bound has not been proved. In particular a large conditional erasure fraction does not imply large b_r.

## Why the isolated temporal channel cannot settle this

Choose n disjoint plaquettes and a fair hidden sign S. With probability 1−η take Haar links conditioned on every selected normalized trace being within η of S, otherwise use unrestricted Haar. This is a strictly positive gauge-invariant prior. For q=exp(first selected trace), E|q−exp(S)|²=O(η) and Var(q) tends to sinh²(1) as η tends to zero.

Apply only the normalized temporal convolution for d steps in temporal gauge, without spatial weights. Let a>0 be the mean scalar part under the one-link tilt exp(Re g). By centrality the mean quaternion is a times the identity. Conditional on the initial links, the output plaquette traces are independent, and their means are the initial traces times a^(4d), by multiplying the four independent mean rotations at each step. The sign of their sum estimates S with error at most

    η + exp(−n a^(8d)(1−η)²/2).

This is Hoeffding on [−1,1]. Using exp(estimated sign) as a predictor bounds E Var(q|output) by a constant times this expression plus O(η). For η=exp(−n) and d=o(log n) the lost fraction tends to zero. Any nested information thinning from a record containing X to the same output has that same total mean-square loss by orthogonal projection. Changing the order alone cannot fix this example.

This prior is not the Wilson bridge. The obstruction rules out a general short-block contraction based solely on the temporal kernel. The next question is whether the actual Wilson bridge prevents q_r from being predictable from the complementary records at almost every radius. No volume-uniform gap or continuum claim follows here.
