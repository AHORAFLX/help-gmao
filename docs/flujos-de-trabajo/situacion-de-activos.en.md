# Asset status

Status shows the operational state of an asset or machine: available, stopped, or under maintenance. This page explains the available statuses, how to manage them, and how to automate status changes based on work order progress.

## Available statuses

Each asset is in one of these predefined statuses. Each has its own color so you can identify it at a glance.

| Status | Description |
|---|---|
| <fh-copy>RUN</fh-copy> (In operation) | The asset is operational and working correctly. |
| <fh-copy>STOP</fh-copy> (Unplanned stop) | Breakdown or unexpected stoppage of the asset. |
| <fh-copy>MAINT</fh-copy> (Under maintenance) | The asset is under scheduled or corrective maintenance. |
| <fh-copy>STANDBY</fh-copy> (Planned stop) | Scheduled or anticipated stop of the asset. |

## Manage statuses

You can modify or add statuses from `Configuración > Activos > Situaciones de Activos`.

!!! warning "RUN status"
    Type 0 (RUN) cannot be deleted because the system uses it in internal processes.

### See an asset's status

The status appears in the asset list and in the object's view:

![](../../docs_assets/images/5_f0PsQwEkFks5bqzeY40sFLFPmR9854DA.png)

![](../../docs_assets/images/vNuQOcyqL5QgZKclChBr5YFDVwoStEPlCg.png)

### Change the status manually

Launch the status change process from the asset's process menu:

![](../../docs_assets/images/eVRdoppBpl5PK7i8zGHzdkaVc3zxeRSBLA.png)

![](../../docs_assets/images/0LNoi-djr1L9mj4MTWP2YSRl8vJx7riivA.png)

### Check the history

Every status change, manual or automatic, is recorded in the asset's status change history. You can see it in the object's VIEW:

![](../../docs_assets/images/NfksQqV2vX4A5gu9pAPbS74aoPttQxnWQQ.png)

## Automate status changes

Asset status updates itself according to the status of Work Orders, with no manual intervention.

When an order changes status (for example, from Pending to In Progress), the system:

1. Identifies the machines linked to the order.
2. Changes their status according to the configured rules:
    - **Planned maintenance (preventive)**: follows the rules of the associated intervention.
    - **Breakdowns or urgent jobs**: follows the rules of the order type.
3. Records the change in the asset's history along with the justification.

??? example "Typical status changes"
    - When maintenance starts: Under maintenance.
    - When a breakdown is reported (which implies a machine stop): Unplanned stop.
    - When the order is closed: In operation.

### Configure the rules

Rules are defined at two levels:

=== "Interventions"

    Specify in the intervention whether you want to automate status changes based on the statuses that the orders linked to it go through:

    ![](../../docs_assets/images/4HNQfJda-8GjCv3Wy7sWCOcuDVhq6PU0kQ.png)

=== "Request types (Order types)"

    Specify in the order type whether you want to automate status changes based on the statuses that the orders of that type go through:

    ![](../../docs_assets/images/Xn_MJmUOGKqWDCWfeuyNRTBVX5D3BcvulA.png)

!!! warning "Important"
    - Intervention rules take priority over Order Type rules if both apply to a work order.
    - If there is no configuration, no automatic changes are applied.

### How status evolves with order states

The order does not need to pass through exactly the configured status to trigger an asset status.

- **Initial status**: activated when the order transitions from the status configured as initial to the status configured as final.
- **Final status**: activated when the order reaches the status defined as final or any later status, up to the last possible one, VALIDATED.

### Order cancellation

- The assets assigned to the order return to the status they had before the assignment.
- This keeps the asset from being stuck in an incorrect status (for example, Stopped due to breakdown) if no intervention is ultimately carried out.
- The history keeps the assignment and the subsequent reversal, including who cancelled the order and when.

### Unassigning an asset from an order

- An asset unassigned from an order in progress automatically returns to the status it had before being linked.
- Only the assets that remain assigned to the order keep a modified status.
- The history records the unassignment to keep traceability.

## Daily use

1. Update the order status, from mobile or desktop. For example, from Approved to In Progress.
2. The system detects the linked machines and changes their status.

??? example "Example: urgent repair of compressor A"
    - **Order**: Urgent repair of compressor A (Corrective).
    - **Rule**:
        - Approved → Unplanned stop
        - Closed → In operation
    - **Result**:
        - When approved: the compressor shows Unplanned stop.
        - When closed: it returns to In operation.

## Common problems

| Symptom | What to check |
|---|---|
| Status does not change | That the order has assets and configured rules. |
| Incorrect status on closing | The *Final status* configuration. |
| Double change | That there are no contradictory rules. |

## Best practices

- Test new rules with test orders.
- Review configurations every month.
- Use clear, distinct statuses.
