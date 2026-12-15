# Agent disagreement

[Paper 012](../../preprints/Agent-disagreement-under-review-constraints-December-15-2026/paper.pdf) · [Extended checks](../../preprints/Agent-disagreement-under-review-constraints-December-15-2026/code/check.py) · [Mathematical note](https://github.com/mwyatt896/math/blob/main/notes/agent-disagreement.md) · [Matched review rates](split-review.csv) · [Repeated decisions](results.csv) · [Example input](example.json)

**How much probability should one dissenting specialist keep when seven others disagree?** This offline benchmark compares routing rules on a shared set of permitted actions. The examples use exact, synthetic distributions. No model calls or external actions are involved.

## Seven agents prefer A and one prefers B

Each specialist assigns 99% to routine handling and 1% to an optional review queue. Seven choose queue A. One chooses queue B. Hold the total probability of review at 1%.

| Routing rule | Routine | Review A | Review B | Worst probability ratio |
| --- | ---: | ---: | ---: | ---: |
| Average the eight distributions | 99% | 0.875% | 0.125% | 8 |
| Minimize the worst ratio under the review cap | 99% | 0.500% | 0.500% | 2 |

The second rule gives B **four times as much probability**. It takes exactly that increase from A. If B is the only useful reviewer this helps. If A is the only useful reviewer it hurts. The rule protects representation of proposals. Whether that improves decisions is an empirical question.

Try [all nine splits](split-review.csv). The two rules agree on the unanimous and evenly split panels. With dissent, the second rule cares about the strongest proposal for each queue, regardless of how many agents repeat it.

## Eight agents prefer eight different reviewers

Now each specialist names a different queue. Pairwise total variation distance is still 1%. Taking actionwise maxima and normalizing assigns **8/107, about 7.48%**, to review. Limiting this probability to 1% raises the optimal worst ratio from 1.07 to 8. Here averaging already achieves the constrained optimum.

## Run locally

Use Python 3.10 or later with the standard library. From this directory run

~~~sh
python3 -B route_audit.py example.json
python3 -B benchmark.py
python3 -B split_review.py
python3 -B -m unittest discover -v
~~~

Compare the first three outputs with [example-output.json](example-output.json), [results.csv](results.csv) and [split-review.csv](split-review.csv), respectively. The tests enumerate 3,860 multisets of two to four proposals on a three-action probability grid, along with sharp examples, cap checks, invalid inputs, switching controls and all nine panel splits.

[example.json](example.json) is the two-reviewer case. Each array entry describes a single decision. Each agent must give a distribution summing exactly to one on the same action names, including zeros. Use decimal or fraction strings for exact inputs. A cap group lists actions and a probability limit. When caps are present, choose an allowed fallback outside every capped group. The output gives exact probabilities as rational strings and an approximate natural log of the cumulative bound. The field **mean_factor** evaluates a uniform mixture before caps.

## What the bound says

At history $h$, let $p_i(a\mid h)$ be agent $i$'s distribution over a shared finite menu of $m$ actions. Suppress $h$ and form

$$
M_a=\max_i p_i(a),\qquad Z=\sum_a M_a,\qquad q(a)=M_a/Z.
$$

The probability guarantee assumes the router samples from $q$. The audit computes the distribution without executing the action. Every proposal obeys $p_i(a)\le Zq(a)$. Conversely any router satisfying $p_i(a)\le Kq(a)$ for all agents and actions must have $K\ge Z$ by summation. This proves one-step optimality for the worst probability ratio. A deterministic vote can assign zero to an action someone proposes, making this ratio infinite.

Let a comparator pick one of the agents at each history, freely switching between decisions. Multiplication of conditional probabilities along a path $\pi$ gives

$$
P_{\mathrm{switch}}(\pi)\le Q(\pi)\prod_t Z(h_t).
$$

This assumes the same conditional proposals, menus and external transition rules at each compared history. A trace audit only covers the histories supplied. To conclude a uniform bound of $e$, show that $\sum_t\log Z(h_t)\le1$ on **every** relevant path. For a single fixed agent comparator, simply drawing one of $k$ agents uniformly at the start already gives factor $k$ relative to each fixed agent. The ability to switch is important.

### How many actions matter?

For two agents, the identity $\max(x,y)=(x+y+|x-y|)/2$ gives $Z=1+\mathrm{TV}(p_1,p_2)$. For $k$ agents let $\epsilon$ be their largest pairwise TV distance. Then

$$
Z\le 1+(\min(k,m)-1)\epsilon.
$$

**Proof.** Retain one maximizing agent for each action and remove duplicates. At most $\min(k,m)$ agents remain and the envelope is unchanged. Pick a retained agent $r$ as reference. Bound each coordinate's increase over $p_r$ by the sum of all remaining positive differences. For each other agent $i$ these sum to $\sum_a(p_i(a)-p_r(a))_+=\mathrm{TV}(p_i,p_r)\le\epsilon$. Adding the reference mass proves the bound.

**Sharpness.** Mix a common uniform distribution of mass $1-\epsilon$ with a private action of mass $\epsilon$ per agent. Cycle private actions through the menu. The envelope has exactly the stated total. For the repeated examples below, an agent favoring the same action on every round realizes the displayed ratio on the path repeating that action.

| Agents | Actions | Max pairwise TV | Per-step factor | 100-step worst ratio |
| ---: | ---: | ---: | ---: | ---: |
| 2 | 2 | 0.01 | 1.01 | 2.705 |
| 8 | 2 | 0.01 | 1.01 | 2.705 |
| 8 | 3 | 0.01 | 1.02 | 7.245 |
| 8 | 4 | 0.01 | 1.03 | 19.219 |
| 8 | 8 | 0.01 | 1.07 | 867.716 |

For genuine binary choices, a pairwise TV limit of $1/d$ for $d$ decisions suffices for the $e$ bound with any number of agents. Splitting a large menu into a tree introduces new conditional decisions. Audit those too. Rare paths can have large ratios and tiny absolute probabilities. These numbers do not predict runtime or failure rates.

### Review probability limits

Require $q(R)\le\rho_R$ for each named review group $R$. Assume an allowed fallback outside their union. The optimal one-step factor becomes

$$
K^\star = \max\left\{ Z,\ \max_R\frac{\sum_{a\in R} M_a}{\rho_R} \right\}.
$$

**Proof.** Each action needs mass at least $M_a/K$. Summing these floors over the full menu and over each group gives both lower bounds. Set the floors using $K^\star$ and put all remaining mass on the fallback. This attains the bounds, including for overlapping groups. A zero cap with positive envelope mass is infeasible for finite coverage. Zero over zero adds no restriction. Use $K^\star$ in place of $Z$ for the cumulative calculation.

A probability limit controls the conditional chance of review. A hard count quota requires separate state and enforcement. If policy requires human approval, it remains mandatory. Do not treat the fallback as a way to bypass it.

## A falsifiable governance experiment

1. Start with tasks where one specialist sometimes has correct private evidence. Include misleading early public signals and unanimous errors. Record independent proposals before discussion and a second round after evidence sharing.
2. Fix the permission check, owner assignment, retry behavior and total model budget. Compare a manager, majority vote, uniform mixing, normalized maxima and the constrained variant. Log exact policies used for sampling. A single model answer does not identify a distribution. If estimating probabilities, report sampling uncertainty and watch for missed rare actions.
3. Measure verified task success, fraction of uniquely correct minority choices selected, duplicate or missed execution, review frequency, tokens and latency. Report paired differences across tasks and random seeds at matched review budgets. Log each step's $Z$, $K$ and cumulative log bound separately.
4. Reject the practical benefit claim if the router fails to preserve more correct minority choices or improves coverage only by exceeding the review budget. An agent proposing every bad alternative is a useful stress test. Unanimous error has $Z=1$.

Keep authorization, exclusive ownership, idempotency and human escalation external to the router. This benchmark offers no deployment guarantee.

## Research connections

- [Anthropic, The political economy of multi-agent governance](https://www.anthropic.com/research/multi-agent-governance) and its [experiment harness](https://github.com/anthropics/multi-agent-political-economy). Information cascades motivate the private-evidence control. Duplicate work motivates the separate execution measure.
- [OpenAI, Preserving human understanding in the age of superintelligence](https://openai.com/index/preserving-human-understanding/) motivates logging inspectable decisions. [BrowseComp](https://openai.com/index/browsecomp/) compares ways of combining completed attempts. The [Agents SDK parallel example](https://github.com/openai/openai-agents-python/blob/main/examples/agent_patterns/parallelization.py) illustrates where a selector might sit.
- [Shtarkov, Universal Sequential Coding of Single Messages (1987)](https://www.mathnet.ru/eng/ppi811) and [Makur and Singh, Doeblin Coefficients and Related Measures](https://arxiv.org/abs/2309.08475) give the mathematical context of normalized maximum likelihood and the max-Doeblin coefficient. [Liu, Attias and Roy (2024)](https://proceedings.neurips.cc/paper_files/paper/2024/hash/19a94fdf9e1c5b387830e4c4fef6972a-Abstract-Conference.html) study sequential minimax log loss. The calculations here make a local comparison against switching agents.

This independent, AI-assisted benchmark applies existing mathematical ideas. It has not been evaluated on live agents or integrated into either lab's software. No claim of priority is made.
