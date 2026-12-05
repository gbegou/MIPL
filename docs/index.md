---
layout: default
title: MIPL — Managerial Interaction Public License
math: true
---
# Managerial Interaction Public License

**Version 0.3 — An open framework for responsible managerial interaction.**

Free to adopt. Free to implement. No certification required.

## Preamble

Operational time and attention are finite resources. Managerial interactions consume those resources, whether through meetings, reporting, administrative requests or changes in priorities. MIPL aims to make such demands proportionate and accountable, protect operational continuity and reduce avoidable administrative overhead.

The framework provides two levels of voluntary adoption: MIPL-P, the fundamental principles, and MIPL-C, the principles supplemented by credit-based regulation.

The full specification follows. Dedicated documentation pages remain available through the navigation menu.

## MIPL-P — Fundamental principles

1. Finiteness: operational time and attention are finite.
2. Proportionality: requests MUST be proportionate to expected benefit.
3. Restraint: unnecessary requests MUST be avoided.
4. Accountability: management MUST account for the costs it generates.
5. Continuity: uninterrupted operational work MUST be protected.
6. Recovery: excessive solicitation MUST be compensated by reduced solicitation.
7. Administrative neutrality: beneficiaries MUST NOT bear the burden of administering the framework.
8. Requester responsibility: initiators MUST bear responsibility for declaring their requests.
9. Hierarchical neutrality: seniority MUST NOT confer exemption.
10. Non-entitlement: past restraint creates no entitlement to future excess.
11. Administrative minimalism: implementation overhead MUST remain proportionate to benefits.
12. Operational autonomy: adoption MUST be possible without external service providers.
13. Technological neutrality: no particular product or platform may be required.
14. Certification independence: paid certification, consultancy or training MUST NOT be a condition of conformance.

Principles-only adoption requires no credit accounting. MIPL is intended to eliminate overhead, not create a market for its administration. Commercial reuse of the text is permitted under CC BY-SA 4.0; it does not imply project endorsement.


---

## MIPL-C — Credit-based regulation

MIPL-C requires MIPL-P. Managerial Interaction Credits (MIC) represent the operational burden of requests. Each beneficiary has independent daily, weekly and annual balances shared across all requesting hierarchy levels. Each request debits all three balances. Allocations are limits, not targets.

### Accounting

Composite requests sum their components; preparation and follow-up are charged separately unless included. Apply all applicable multipliers and then fixed penalties. Exceptional overdrafts incur independent surcharges on uncovered costs; existing debt does not accrue compound interest. All balances receive the total debit. Unused positive balances expire; negative balances persist across renewals, including annual renewal. New allocations repay debt first.

### Recovery

Any negative balance triggers an Operational Recovery Period (ORP). Nonessential requests MUST be deferred until balances recover. Essential safety, legal and continuity obligations remain possible and are accounted for. Repeated or prolonged debt requires reassessment of managerial practices, not automatic quota increases.

### Rebates

Verified reductions in administrative burden may earn rebates applied to all balances, first repaying debt and then capped at the allocation. Mere absence of requests or removal of artificially created constraints earns no rebate.

### Declarative responsibility

The initiator MUST declare predictable requests in advance, including identity, purpose, estimated tariff, multipliers and projected balances. Unexpected requests MUST be regularized within one working day. Beneficiaries MAY correct classifications but MUST NOT be required to validate or maintain the ledger. Missing declarations do not exempt requests from accounting. Requests for accounting, justification or dispute resolution are themselves chargeable. Disputes do not suspend accounting; corrections may follow arbitration.

Management bears responsibility for funding, maintaining and administering the system. Ordinary spreadsheets or text files MUST be sufficient; records MUST be exportable in an open documented format. No paid certification or proprietary platform is required.

### Monitoring

Standard indicators include consumption, penalties, time in debt, maximum debt, ORP duration and rebates relative to consumption. Indicators are diagnostic, not targets. Additional reporting is chargeable. Numerical policies may be adapted without undermining mandatory mechanics.

See [reference policy](reference-policy.md) and [formalism](formalism.md).


---

## Reference policy — v0.3

Daily: 12 MIC; weekly: 45 MIC; annual: 1800 MIC. Daily renewal on working days.

### Tariffs (MIC)

| Interaction | Cost |
|---|---:|
| Information requiring no action | 0 |
| Simple relevant question | 1 |
| Substantive email | 2 |
| Simple administrative request or unplanned call | 3 |
| Meeting 15 min / 30 min / 1 h / 2 h | 3 / 5 / 10 / 20 |
| Specific reporting | 10 |
| Presentation preparation | 15 |
| Meeting over 2 h | 25 minimum |
| Reorganization of ongoing work | 30 |
| Major strategic or priority change | 50 |

### Multipliers

Normal anticipated request ×1; no agenda or interruption ×1.5 each; same-day request, meeting notice under 24 h or redundancy ×2 each; already transmitted information or contradictory instructions ×3 each; urgency caused by management's lack of anticipation ×4.

### Fixed penalties

Organizer over 10 min late +3; no useful meeting outcome, late cancellation of prepared meeting or justification of prior request +5 each; summary of summary or meeting to prepare meeting +10 each; changed instructions after completion +15.

### Declaration failures (provisional)

Late declaration ×1.5; missing or manifestly underestimated declaration ×2; repeated failure ×3; omitted aggravating factor +3; request for beneficiary to enter interaction +5. Interaction between overlapping declaration penalties remains open for amendment.

### Overdraft rates

Daily 25%; weekly 50%; annual 100%.

### Rebates

Advance cancellation of unnecessary meeting +3; autonomous resolution of administrative problem +5; removal of reporting task or effective protection of operational time +10; durable procedure simplification +20.

These numerical values are provisional reference parameters, not empirically calibrated thresholds.


---

## Mathematical formalism

Let $B$ be the nominal cost, $m_i$ the applicable multipliers, $p_j$ the fixed penalties, $S_k$ the balance and $Q_k$ the allocation for period $k$. The index $k$ ranges over daily, weekly and annual periods, and $\tau_k$ denotes the corresponding overdraft rate.

### Adjusted cost

$$
C = B \prod_i m_i + \sum_j p_j
$$

### Effective cost

The uncovered portion for each period is

$$
D_k = \max(0, C - \max(0,S_k)).
$$

The effective cost, including independent overdraft surcharges, is

$$
E = C + \sum_k \tau_k D_k.
$$

### Balance updates

Debit each balance:

$$
S_k \leftarrow S_k - E
$$

Renewal:

$$
S_k \leftarrow Q_k + \min(0,S_k)
$$

Rebate $b$:

$$
S_k \leftarrow \min(Q_k,S_k+b)
$$

Overdraft charges are computed independently from $C$, without cascading. Existing debt does not compound. An Operational Recovery Period (ORP) applies whenever any balance is negative.

### Worked example

For an adjusted cost of $C=40$ MIC, initial balances $(12,45,1800)$ and reference rates $(0.25,0.5,1)$:

$$
\begin{aligned}
D_k &= (28,0,0),\\
E &= 40+0.25\times28\\
  &=47.
\end{aligned}
$$

The resulting balances are

$$
(S_d,S_w,S_a)=(-35,-2,1753).
$$

Both daily and weekly balances are negative, triggering an ORP.


---

## Adoption and conformance

MIPL-P adopts the fundamental principles without numerical accounting. MIPL-C adopts those principles and the credit system. Adoption is a declaration of intent; conformance requires satisfaction of applicable mandatory provisions. Self-assessment is permitted; paid certification is neither necessary nor sufficient.

### Principles notice

Managerial interactions are governed by the fundamental principles of MIPL version 0.3 (MIPL-P-0.3), without requiring credit-based accounting.

### Credit notice

Managerial interactions are governed by MIPL version 0.3 (MIPL-C-0.3), including credit-based regulation and requester-side accounting, under the identified local policy.

Declarations SHOULD identify version, profile, scope and local policy. These identifiers are not official SPDX identifiers. Adoption is voluntary and does not override employment law, contractual obligations or safety requirements. Adoption of one version does not imply adoption of later versions.


---

## Licence and amendments

The specification is distributed under [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/).

[GitHub repository](https://github.com/gbegou/MIPL) · [Propose an amendment](https://github.com/gbegou/MIPL/issues) · [Versions](versions.md)

> Restraint creates no entitlement. Excess creates debt.
