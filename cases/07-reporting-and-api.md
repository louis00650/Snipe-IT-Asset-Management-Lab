# Reporting, REST API and access control

## Data import and reporting

I prepared and imported a CSV containing three laptops, with a pre-import backup enabled. The import created three records with no updates, skipped duplicates or reported errors. I also saved a custom hardware inventory report and checked the exported data against the application. The duplicate test dataset was checked offline, not submitted to the application.

![Asset import result](../screenshots/asset-import.png)

![Saved hardware inventory report](../screenshots/custom-report.png)

I also separated summary reports from assignment-expanded reports: a consumables export with assignments produced 26 rows for two item records. I used the summary and the live stock ledger rather than summing repeated quantities.

## Read-only API access

I created a separate reporting account and permission group for viewing assets and licenses. The restricted account could view license inventory but could not edit it or view product keys. When the API keys menu was missing, I checked the account's permissions and enabled only its own token management permission. I created a REST-only token without MCP scopes.

![Restricted license view](../screenshots/restricted-license-access.png)

[Asset view permission settings](../screenshots/asset-view-permissions.png) · [REST-only token configuration](../screenshots/rest-only-token.png)

| Test | Observed result |
| --- | --- |
| Valid restricted token, hardware and licenses | Data retrieved |
| No token, hardware | HTTP 401 |
| Invalid token, hardware | HTTP 401 |
| Valid restricted token, users | HTTP 403 |

[401 response](../screenshots/api-401.png) · [403 response](../screenshots/api-403.png)

## PowerShell reporting

I used `Invoke-RestMethod` to retrieve the hardware and license lists. After correcting the license availability property names, I built a small script that calculates assigned and available seats, identifies fully allocated products and exports three CSV files. I resolved an execution-policy issue before running the script successfully.

![Successful automated inventory report](../screenshots/powershell-report.png)

The generated reports returned 6 assets, 5 license products and 28 seats (23 assigned, 5 available). The aggregate assigned-seat utilization was 82.14%. The reports matched the final lab inventory.

[Script](../scripts/Get-SnipeITInventory.ps1) · [Hardware CSV](../reports/Hardware-Inventory.csv) · [License CSV](../reports/License-Utilization.csv) · [Shortage CSV](../reports/License-Shortage.csv)

At the end of the lab I removed the reporting token, observed a subsequent HTTP 401, and disabled the reporting account. Its saved details showed zero API tokens. The token had been replaced once; the exact identity of the header in the final rejection test was not independently verified.

![Disabled reporting account and zero tokens](../screenshots/api-account-cleanup.png)

The script is intended for the small local lab: it requests up to 100 records per resource, stops on count mismatch, prompts for a token and overwrites its CSV outputs. HTTP was used only on the private lab network; a production deployment would require encrypted transport and appropriate credential controls. The lab token is no longer available.

[Back to project](../README.md)
