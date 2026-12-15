# How much probability survives a disagreement?

*Matthew Wyatt · 15 December 2026 · Independent, AI-assisted research note*

[Paper 012](../preprints/Agent-disagreement-under-review-constraints-December-15-2026/paper.pdf) · [Proofs and checks](../preprints/Agent-disagreement-under-review-constraints-December-15-2026/) · [Runnable benchmark](../experiments/agent-disagreement/) · [All nine panel splits](../experiments/agent-disagreement/split-review.csv) · [Manuscript map](../CONTENTS.md)

Eight agents agree that a case should receive optional review with probability 1%. Seven prefer one reviewer and the eighth prefers another. Should the minority reviewer receive one eighth of the review opportunities, or half?

The answer depends on what we want the router to preserve. This note asks for the smallest possible loss of probability relative to **each** agent on **each** action. It treats a distribution as a proposal. The usefulness of the proposed actions is a separate question.

## 1. A local comparison

Fix a history and a common menu of $m$ permitted actions. For $k$ agents with proposals $p_i$, let $K(q)$ be the least constant satisfying $p_i(a)\le K(q)q(a)$ for every agent and action. The factor is infinite if $q$ drops an action with positive proposed mass. Define

$$
M_a=\max_i p_i(a),\qquad Z=\sum_a M_a.
$$

**Proposition 1.** The smallest possible factor is $Z$, attained by $q(a)=M_a/Z$.

**Proof.** Any feasible distribution satisfies $Kq(a)\ge M_a$. Summing shows $K\ge Z$. Normalizing the maxima gives equality. This is the finite normalized maximum likelihood construction. $\square$

The maximum pairwise total variation distance is $\epsilon=\max_{i,j}\frac12\sum_a |p_i(a)-p_j(a)|$. For two agents the pointwise identity $2\max(x,y)=x+y+|x-y|$ gives $Z=1+\epsilon$.

**Proposition 2.** For arbitrary positive $k,m$ the sharp upper bound is

$$
Z\le 1+(\min(k,m)-1)\epsilon.
$$

**Proof.** Retain one maximizer per action, discarding duplicates. At most $\min(k,m)$ agents remain and all the maxima are unchanged. Fix a retained reference $r$. The sum of the positive increments each other retained agent contributes over $p_r$ is its total variation distance from $p_r$, at most $\epsilon$. Adding the increments bounds the increase over the reference mass of one.

For sharpness, give every agent a common uniform component of mass $1-\epsilon$ and place its remaining mass on one action. Cycle those actions through the menu. The sum of maxima is $1-\epsilon+\min(k,m)\epsilon$. Whenever at least two distinct choices are present the largest pairwise distance is $\epsilon$. With one action or one agent the factor is one. $\square$

## 2. Limiting optional review

For each review group $R$, require $q(R)\le\rho_R$. Assume positive limits and one permitted fallback outside the union of the groups.

**Proposition 3.** Even when groups overlap the optimal factor is

$$
K^\star=\max\left\{Z,\ \max_R\frac{\sum_{a\in R}M_a}{\rho_R}\right\}.
$$

**Proof.** The lower bounds $q(a)\ge M_a/K$ sum to at most one overall and at most $\rho_R$ on each group. This forces both terms. Give each action its lower bound at $K^\star$ and put all leftover probability on the fallback. This meets every constraint. A zero limit is compatible with finite coverage exactly when the entire group has zero proposed mass, in which case it may be omitted. $\square$

**Example.** In the opening panel the three maxima are $0.99,0.01,0.01$. A joint review limit of $0.01$ makes $K^\star=2$. The minority queue receives $0.005$ instead of the average proposal's $0.00125$. That fourfold gain uses probability taken from the majority queue. If all eight agents prefer eight distinct reviewers, the same 1% limit forces $K^\star=8$. In that case uniform averaging is already optimal.

A probability limit does not enforce a hard count of reviews. Permissions and mandatory approvals must be handled before constructing the menu.

## 3. Repeated decisions

At each shared history $h_t$ suppose a comparator can choose a different agent. Let $P$ denote its path law and $Q$ the law obtained by sampling from the router. Assume common proposal rules and common external transition kernels given a history and action. Multiplying the one-step inequalities along any path $\pi$ gives

$$
P(\pi)\le Q(\pi)\prod_{t=1}^d K_t.
$$

The unrestricted router uses $K_t=Z(h_t)$. Under review constraints use the applicable $K_t^\star$. For genuine binary choices without caps, pairwise distance at most $1/d$ at every visited history yields a factor at most $(1+1/d)^d\le e$ for any number of agents. A guarantee for every path needs the bound at every relevant history. Auditing one log covers only that log.

The bound compares probabilities. It provides no estimate of runtime, model accuracy or the cost of eliciting proposals. Complete agreement on a wrong action has factor one.

## 4. What to test on live agents

[Anthropic's information cascade experiment](https://www.anthropic.com/research/multi-agent-governance) suggests comparing private proposals before and after seeing other agents' messages. [OpenAI's work on monitoring](https://openai.com/safety-alignment/how-we-detect-frontier-model-misalignment/) motivates holding optional review load fixed.

On labeled tasks, compare averaging, voting and the constrained router at matched review rates. Measure how often the correct minority proposal is selected, how often a correct majority proposal is lost and the net change in verified task success. The [experiments](../experiments/agent-disagreement/) check exact probabilities on synthetic inputs. Evidence about live agents remains to be collected.

## Mathematical context

- [Shtarkov (1987), Universal Sequential Coding of Single Messages](https://www.mathnet.ru/eng/ppi811). The minimax normalization in Proposition 1 comes from universal coding.
- [Makur and Singh, Doeblin Coefficients and Related Measures](https://arxiv.org/abs/2309.08475). Equation (7) calls $Z$ the max-Doeblin coefficient.
- [Liu, Attias and Roy (2024), Sequential Probability Assignment with Contexts](https://proceedings.neurips.cc/paper_files/paper/2024/hash/19a94fdf9e1c5b387830e4c4fef6972a-Abstract-Conference.html). This note applies the local comparison repeatedly. It makes no global minimax claim for a restricted class of sequential policies.

These are direct calculations for the stated routing model. No priority claim is made.
