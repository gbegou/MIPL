# MIPL-C — Credit-based regulation

Version 0.3

MIPL-C requires MIPL-P. Managerial Interaction Credits (MIC) represent the operational burden of requests. Each beneficiary has independent daily, weekly and annual balances shared across all requesting hierarchy levels. Each request debits all three balances. Allocations are limits, not targets.

## Credit unit and numerical precision

The MIC is an abstract accounting unit representing temporal, cognitive, administrative and organisational burden. Reference tariffs MAY be calibrated against equivalent meeting duration, but calibration MUST NOT limit burden to elapsed time. Reference allocations MAY be adapted to local working conditions provided the regulatory functions of the accounting periods are preserved.

Fractional credits MUST be supported. Intermediate rounding MUST NOT introduce material dependence on transaction granularity. Numerical precision MUST remain proportionate to the framework's purposes. Display rounding MUST NOT modify underlying balances; recovery is determined from the underlying balance. Specialised numerical or accounting software MUST NOT be required.

## Accounting

Composite requests sum their components; preparation and follow-up are charged separately unless included. Aggravating multipliers MUST be organised into families representing distinct categories of managerial failure or operational burden. Within each family only the highest applicable multiplier MUST be retained, or one if none applies. Multipliers from distinct families MUST be combined multiplicatively. Fixed penalties MUST be added afterwards. Classification MUST avoid multiple penalties for substantially identical circumstances while preserving cumulative penalties for distinct failures. Each interaction MUST be charged against all three balances. Where a balance is insufficient, an overdraft surcharge MUST be applied to the uncovered portion. Surcharges MUST be calculated independently for each accounting period and charged exclusively to the corresponding balance. Exhaustion of one allocation MUST NOT generate additional charges against another. Existing debt MUST NOT accrue compound interest. Unused positive balances expire; negative balances persist across renewals, including annual renewal. New allocations repay debt first.

## Recovery

Any negative balance triggers an Operational Recovery Period (ORP). Nonessential requests MUST be deferred until balances recover. Essential safety, legal and continuity obligations remain possible and are accounted for. Repeated or prolonged debt requires reassessment of managerial practices, not automatic quota increases.

## Rebates

Verified reductions in administrative burden may earn rebates applied to all balances, first repaying debt and then capped at the allocation. Mere absence of requests or removal of artificially created constraints earns no rebate.

## Declarative responsibility

Every chargeable interaction MUST be accounted for. Declaration requirements MUST remain proportionate to the operational burden and consequences for available balances. Zero-cost interactions MAY be exempted from individual declaration. Low-cost interactions MAY use simplified or aggregated records, provided attribution, accounting dates, applicable costs and chronological information necessary to establish recovery conditions remain identifiable.

Interactions expected to generate or increase an overdraft MUST receive extended declaration, including projected balances and justification. This does not authorise nonessential requests during recovery. Declaration deadlines MUST reflect the applicable regime and predictability of the interaction. Declaration failures MUST be assessed against the applicable regime.

The initiator remains responsible for declaration and regularisation. Beneficiaries MAY correct classifications but MUST NOT be required to enter, acknowledge or systematically validate interactions. Missing declarations do not exempt requests from accounting. Requests for accounting, justification or dispute resolution are themselves chargeable. Disputes do not suspend accounting; corrections may follow arbitration.

The accounting mechanism MUST NOT require information whose collection serves no operational, accounting or diagnostic purpose.

Management bears responsibility for funding, maintaining and administering the system. Ordinary spreadsheets or text files MUST be sufficient; records MUST be exportable in an open documented format. No paid certification or proprietary platform is required.

## Monitoring

Standard indicators include consumption, penalties, time in debt, maximum debt, ORP duration and rebates relative to consumption. Indicators are diagnostic, not targets. Additional reporting is chargeable. Numerical policies may be adapted without undermining mandatory mechanics.

See [reference policy](reference-policy.md) and [formalism](formalism.md).
