# Snipe-IT Asset & Software License Management Lab

I built this home lab to practise the asset and software license management side of IT support. Using a fictional company, Northstar Game Studio, I managed laptops, software entitlements, employee assignments and inventory requests in Snipe-IT. I also automated inventory reporting with PowerShell and verified application backups.

![Final Snipe-IT dashboard](screenshots/dashboard.png)

## Lab environment

Snipe-IT v8.8.4 · Ubuntu VM · Docker · MariaDB · VMware Workstation · Windows PowerShell 5.1. Everything runs on a private lab network.

## Project walkthrough

| Area | What I worked on | Details |
| --- | --- | --- |
| Environment | Self-hosted application, system information, localization | [01 — Lab environment](cases/01-environment-and-setup.md) |
| Organization and access | Master records, roles, equipment policy, login audit and alerts | [02 — Organization and RBAC](cases/02-organization-and-rbac.md) |
| Hardware | Asset registration, check-in/out, custom fields, labels and acceptance | [03 — Hardware management](cases/03-hardware-management.md) |
| Software | Entitlement records, capacity, assignments and renewal dates | [04 — Software licensing](cases/04-software-license-management.md) |
| Inventory | Accessories, consumables, component allocation and stock balances | [05 — Inventory management](cases/05-inventory-management.md) |
| Business cases | Eight license scenarios and four asset/inventory scenarios | [06 — 12 business cases](cases/06-business-cases.md) |
| Reporting and API | CSV import, custom reports, least-privilege API access and PowerShell exports | [07 — Reporting and API](cases/07-reporting-and-api.md) |
| Backup | Download troubleshooting, SHA-256 and archive verification | [08 — Backup verification](cases/08-backup-verification.md) |

## Final inventory

| Inventory | Result |
| --- | --- |
| Hardware | 6 laptops; 3 deployed, 3 available |
| Software | 5 products; 28 seats, 23 assigned, 5 available |
| Accessories | 24 units; 22 available, 2 checked out |
| Consumables | 26 original units; 22 remaining, 2 issued, 2 consumed |
| Components | 7 units; 5 available, 2 allocated |
| People | 17 records, including a disabled reporting account |

## Selected results

- Managed 12 simulated service requests and incidents, retaining the application history for assignments, acceptance, maintenance and license changes.
- Built a PowerShell script that retrieved hardware and license records through the REST API and generated three CSV reports. The results matched the lab inventory; two software products had no free seats (82.14% aggregate assigned-seat utilization).
- Verified API authentication and access restrictions: HTTP 401 for missing or invalid tokens and HTTP 403 for a restricted account accessing the users endpoint. Removed the reporting token and disabled the account at closure.
- Investigated a backup size mismatch, downloaded a replacement copy and verified extraction of 53 files, including a non-empty MariaDB dump. Database restore was not tested.

![PowerShell reporting result](screenshots/powershell-report.png)

## Files

- [PowerShell reporting script](scripts/Get-SnipeITInventory.ps1)
- [Hardware inventory](reports/Hardware-Inventory.csv)
- [License utilization](reports/License-Utilization.csv)
- [Products with no free seats](reports/License-Shortage.csv)

This is a home lab, not workplace experience. Company, employee, asset, procurement and licensing records are simulated. The screenshots are actual application evidence with unrelated personal information removed. No real vendor activation, physical repair, cloud integration or database restoration is claimed.
