# Business cases — IT asset and software license operations

I worked through twelve simulated service requests and incidents using the same inventory. These cases show how the records change when an employee joins, moves or leaves, and when equipment or license capacity needs attention. Approvals, purchases, physical repair and vendor actions were simulated; the Snipe-IT actions and saved records were performed in the lab.

## Software license cases

| Case | Action and outcome | Evidence |
| --- | --- | --- |
| LIC-001 — Onboarding | Assigned Morgan Chan a StudioArt seat and laptop; equipment acceptance recorded. | [Assignment and acceptance history](../screenshots/onboarding-history.png) · [Employee portal](../screenshots/employee-portal.png) |
| LIC-002 — Procurement | GameDev IDE had no free seats; recorded one additional seat (4 → 5) under a simulated PO and assigned it to Jamie Ho. | [Seat addition and checkout](../screenshots/license-procurement-history.png) |
| LIC-003 — Offboarding | Reclaimed Ava Chen's laptop, mouse, StudioArt and Microsoft 365 seats; disabled her Snipe-IT login. | [Offboarding audit trail](../screenshots/offboarding-history.png) |
| LIC-004 — Transfer | Changed Liam Park's department and title, reclaimed StudioArt, assigned VideoEdit and retained Microsoft 365. | [Transfer and license history](../screenshots/department-transfer-history.png) |
| LIC-005 — Renewal | Compared six seats (CAD 1,800/year) with four (CAD 1,200/year). Recorded a simulated renewal to 2028-01-15, keeping two spare seats. | [Expiry change and decision](../screenshots/renewal-history.png) |
| LIC-006 — Reconciliation | Compared four actual lab assignments with a synthetic vendor roster. Identified one hypothetical former-employee entitlement; simulated correction yielded zero discrepancies. | [Observed roster](../screenshots/license-assignment-roster.png) · [Synthetic comparison](#reconciliation-note) |
| LIC-007 — Contractor | Assigned Robin Lau a RenderPro seat; simulated early closure, reclaimed the seat and disabled login. | [Checkout, check-in and account update](../screenshots/contractor-reclamation.png) |
| LIC-008 — Activation incident | Checked Mia Wong's recorded entitlement and available capacity; reviewed local service reachability and documented a hypothetical vendor escalation. | [Entitlement verified](../screenshots/license-assignment-roster.png) |

![Simulated procurement and added-seat checkout](../screenshots/license-procurement-history.png)

![Offboarding history](../screenshots/offboarding-history.png)

### Reconciliation note

For LIC-006, the observed StudioArt roster contained Mia Wong, Olivia Patel, Ryan Brooks and Morgan Chan. The synthetic vendor-before roster added former employee Ava Chen; the synthetic vendor-after roster marked her revoked. This is a set-comparison exercise, not an actual vendor audit. For LIC-008, no real activation error was generated or fixed, and the vendor-side root cause was hypothetical. Local connectivity checks were not proof of vendor service health.

## Hardware and inventory cases

| Case | Action and outcome | Evidence |
| --- | --- | --- |
| AST-001 — Receive and deploy | Registered a simulated laptop purchase, moved Pending to Ready to Deploy, assigned it to Jamie Ho and recorded acceptance. | [Checkout and acceptance history](../screenshots/deployment-history.png) |
| AST-002 — Repair and replacement | Checked the display-fault laptop in for repair, assigned a replacement, recorded maintenance completion and returned the original to available stock. | [Replacement decision](../screenshots/permanent-replacement.png) · [Completed maintenance](../screenshots/completed-maintenance.png) |
| AST-003 — Missing asset | Audited five of six laptops, marked the missing spare Lost/Stolen to block deployment, then recorded simulated recovery and restored Ready to Deploy. Final audit covered all six unique tags. | [Missing status](../screenshots/missing-asset.png) · [Recovery and status history](../screenshots/asset-recovery-history.png) · [Audit log](../screenshots/audit-log.png) |
| AST-004 — Stock lifecycle | Checked a headset out and back in, issued and marked toner consumed, allocated and reclaimed a RAM module. | [Accessory](../screenshots/headset-return-history.png) · [Consumable](../screenshots/toner-consumption-history.png) · [Component](../screenshots/ram-reclamation-history.png) |

![Laptop deployment and employee acceptance](../screenshots/deployment-history.png)

![Missing asset investigation, recovery and return to deployable status](../screenshots/asset-recovery-history.png)

The final reconciliation retained six laptops, 28 license seats and the expected stock balances. These are simulated business records, not production ticket statistics or proof of real financial savings.

[Back to project](../README.md)
