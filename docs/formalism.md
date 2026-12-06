---
layout: default
title: Mathematical formalism
math: true
---
# Mathematical formalism

Let $B$ be the nominal cost, $\mathcal F$ the set of multiplier families, $\mathcal M_f$ the applicable multipliers within family $f$, $p_j$ the fixed penalties, $S_k$ the balance and $Q_k$ the allocation for period $k$. The index $k$ ranges over daily, weekly and annual periods, and $\tau_k$ denotes the corresponding overdraft rate.

## Adjusted cost

$$
M_f=\max(\{1\}\cup\mathcal M_f),\qquad C=B\prod_{f\in\mathcal F}M_f+\sum_j p_j
$$

## Effective cost

The uncovered portion for each period is

$$
D_k = \max(0, C - \max(0,S_k)).
$$

The effective debit for each accounting period is

$$
E_k = C + \tau_k D_k.
$$

## Balance updates

Debit each balance:

$$
S_k \leftarrow S_k - E_k
$$

Renewal:

$$
S_k \leftarrow Q_k + \min(0,S_k)
$$

Rebate $b$:

$$
S_k \leftarrow \min(Q_k,S_k+b)
$$

Overdraft charges are computed independently and charged only to their corresponding balance. Splitting a fixed aggregate adjusted cost into transactions leaves final balances unchanged if no renewal or rebate intervenes. Existing debt does not compound. An Operational Recovery Period (ORP) applies whenever any balance is negative.

## Worked example

For an adjusted cost of $C=40$ MIC, initial balances $(12,45,1800)$ and reference rates $(0.25,0.5,1)$:

$$
\begin{aligned}
D_k &= (28,0,0),\\
(E_d,E_w,E_a)&=(47,40,40).
\end{aligned}
$$

The resulting balances are

$$
(S_d,S_w,S_a)=(-35,5,1760).
$$

Only the daily balance is negative, triggering an ORP.

## Numerical precision

For a nominal cost of 3 MIC and a family multiplier of 1.5, the adjusted cost is 4.5 MIC. With a zero daily balance, the daily debit is 5.625 MIC at the reference surcharge rate of 25%. A displayed debit of 5.63 MIC does not alter the underlying debit or balance. Recovery decisions use the underlying balance.
