# Snipe-IT Asset & Software License Management Lab

I built this home lab to practise the asset and software license management side of IT support. I used Snipe-IT to manage equipment, employee assignments, software seats and day-to-day inventory requests for a fictional company, Northstar Game Studio.

The lab is self-hosted on an Ubuntu VM in VMware Workstation, using Snipe-IT v8.8.4, Docker and MariaDB. I used Windows PowerShell 5.1 for read-only API reporting. Everything runs on a private lab network.

![Final Snipe-IT dashboard](screenshots/dashboard.png)

## What I worked on

| Area | Work completed | Details |
| --- | --- | --- |
| Asset management | Equipment registration, asset labels, custom fields, check-in/out, employee acceptance, repair records and audits | [Asset and inventory management](cases/asset-management.md) |
| Software licensing | Seat allocation, onboarding, offboarding, transfers, procurement and renewals | [Software license management](cases/software-licenses.md) |
| Reporting and permissions | CSV import, saved reports, restricted access, REST API and PowerShell exports | [Reporting and API](cases/reporting-and-api.md) |
| Backup | Native backups, download troubleshooting, checksum and archive verification | [Backup verification](cases/backup.md) |

## Final inventory

| Inventory | Result |
| --- | --- |
| Hardware | 6 laptops; 3 deployed, 3 available |
| Software | 5 products; 28 seats, 23 assigned, 5 available |
| Accessories | 24 units; 22 available, 2 checked out |
| Consumables | 26 original units; 22 remaining, 2 issued, 2 consumed |
| Components | 7 units; 5 available, 2 allocated |
| People | 17 records, including a disabled reporting account |

I completed 12 simulated business workflows, including a software activation investigation. The final PowerShell report matched the asset and license inventory, and access tests returned HTTP 401 for missing or invalid tokens and HTTP 403 for a restricted account accessing the users endpoint.

The backup downloaded at the end of the lab contained 53 files, including a non-empty database dump. I verified extraction but did not restore the database.

## Files

- [PowerShell reporting script](scripts/Get-SnipeITInventory.ps1)
- [Hardware inventory](reports/Hardware-Inventory.csv)
- [License utilization](reports/License-Utilization.csv)
- [Products with no free seats](reports/License-Shortage.csv)

*This is a home lab, not workplace experience. All company, employee, asset, procurement and licensing records are simulated. The screenshots are from the lab; unrelated private information has been removed. No real vendor activation, physical repair, cloud integration or database restoration is claimed.*
