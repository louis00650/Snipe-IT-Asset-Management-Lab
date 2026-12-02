# Asset and inventory management

I set up a fictional IT inventory with companies, departments, locations, hardware models, status labels and employee records. I used the asset tag and serial number to identify laptops, kept track of the assigned user and location, and separated available equipment from deployed equipment.

![Final hardware inventory](../screenshots/hardware-inventory.png)

I also configured a five-field computer specification fieldset for three asset models, generated a printable asset label, and verified that an employee could acknowledge the equipment acceptance policy. The label is a lab preview, not proof of a physical installation.

[Custom field mapping](../screenshots/asset-model-fields.png) · [Printable asset label (QR redacted)](../screenshots/asset-label.png)

![Employee acceptance record](../screenshots/asset-acceptance.png)

## Equipment lifecycle

| Case | What I did | Result |
| --- | --- | --- |
| AST-001 | Registered a simulated laptop purchase, moved the asset from Pending to Ready to Deploy, checked it out and recorded acceptance | Laptop assigned to the new developer |
| AST-002 | Recorded a display fault, checked the original laptop in for repair and issued a replacement | The employee kept the replacement; the repaired record returned to available stock |
| AST-003 | Audited six laptops, marked a missing spare Lost/Stolen and recorded the simulated recovery | All six unique asset tags accounted for; three deployed and three available |
| AST-004 | Checked a headset out and back in, marked toner consumed, and allocated and reclaimed a RAM module | Correct stock balances and assignment history |

The repair and audit scenarios were administrative simulations. I did not perform physical repair, component installation or physical inspection.

![Completed maintenance records](../screenshots/completed-maintenance.png)

![Missing asset temporarily blocked from deployment](../screenshots/missing-asset.png)

![Audit log after recovery](../screenshots/audit-log.png)

## Other inventory

I practised three different types of inventory: returnable accessories, consumables that are used up, and components linked to specific assets. I checked the detailed stock records rather than relying only on the dashboard. The toner dashboard count did not match the detailed ledger, so I used the detailed count of four remaining.

| Type | Final balance |
| --- | --- |
| Accessories | 24 total, 2 checked out, 22 available |
| Consumables | 26 initial, 2 issued, 2 consumed, 22 remaining |
| Components | 7 total, 2 allocated, 5 available |

[Accessories register](../screenshots/accessories.png) · [Consumables register](../screenshots/consumables.png) · [Components register](../screenshots/components.png)

I verified component custody at the asset level as well, including a 512 GB SSD allocation to NS-LAP-002.

[Component assignment record](../screenshots/component-assignment.png)

[Back to project](../README.md)
