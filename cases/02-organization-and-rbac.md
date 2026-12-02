# Organization, access control and operational settings

I created a fictional company, Northstar Game Studio, with departmental and location records, asset models, categories, suppliers and status labels. I used these records to connect inventory to employees and distinguish assigned equipment from stock held in IT Storeroom.

![Employee register showing departments, locations, role groups and login states](../screenshots/people-and-roles.png)

I separated day-to-day access by role: IT Support Technician, Asset Auditor and License Coordinator. During inventory testing the technician could view records and open edit forms; the license coordinator was denied access to accessory, consumable and component lists. Those earlier GUI tests were operator-confirmed, not a full write-permission or API audit. A later dedicated reporting account was tested directly against the API.

![Read-only asset permission configuration for the reporting account](../screenshots/asset-view-permissions.png)

## Operational controls

I configured an equipment acceptance policy for laptops and recorded actual acceptance events in the application. I reviewed login attempts and inventory alerts, used CAD localization, and mapped five computer specification fields to three models. These settings make the inventory useful for support and accountability rather than just a list of devices.

[Saved equipment policy](../screenshots/equipment-policy.png) · [Laptop category acceptance configuration](../screenshots/laptop-acceptance-setting.png) · [Custom specification field mapping](../screenshots/asset-model-fields.png)

![Successful and failed login events (identifiers and network details redacted)](../screenshots/login-audit.png)

[Low inventory alert panel](../screenshots/stock-alerts.png)

The alert panel showed a toner count that differed from its detailed stock ledger, so I reconciled the detailed records rather than treating the alert as authoritative. I did not test email delivery, external identity integrations or every security setting.

Early M00–M02 setup screenshots were not all recoverable. The register and settings shown here are later verified application states, not reconstructed screenshots of the original creation steps.

[Back to project](../README.md)
