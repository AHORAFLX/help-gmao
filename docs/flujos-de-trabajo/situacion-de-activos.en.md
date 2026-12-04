# Asset status

## Available statuses

This guide explains the status management feature for assets or machines in Bruno GMAO. Correctly configuring and understanding machine statuses is essential for efficient control of the operational state of assets, allowing clear tracking of their availability, maintenance, and potential incidents. In the system, machines can be in one of the following predefined statuses:

| Status | Description |
|---|---|
| <fh-copy>RUN</fh-copy> (In operation) | Indicates that the asset is operational and working correctly. |
| <fh-copy>STOP</fh-copy> (Unplanned stop) | Reflects a breakdown or unexpected stoppage of the asset. |
| <fh-copy>MAINT</fh-copy> (Under maintenance) | Indicates that the asset is under scheduled or corrective maintenance. |
| <fh-copy>STANDBY</fh-copy> (Planned stop) | Represents a scheduled or anticipated stop of the asset. |

Each status is associated with a specific color to make it easy to identify visually in the system, improving management and decision-making. This guide describes how to use and manage these statuses to ensure effective control of assets.

## Managing statuses

You can modify or add statuses from `Configuración > Activos > Situaciones de Activos`.

!!! warning "RUN status"
    Type 0 (RUN) cannot be deleted because it is a status used by the system in internal processes.

You can see the status of assets in the list and in the object's view:

![](../../docs_assets/images/5_f0PsQwEkFks5bqzeY40sFLFPmR9854DA.png)

![](../../docs_assets/images/vNuQOcyqL5QgZKclChBr5YFDVwoStEPlCg.png)

From the asset's process menu, you can launch the process to manually change the asset's status:

![](../../docs_assets/images/eVRdoppBpl5PK7i8zGHzdkaVc3zxeRSBLA.png)

![](../../docs_assets/images/0LNoi-djr1L9mj4MTWP2YSRl8vJx7riivA.png)

Every change to the asset's status, whether manual or automatic, is recorded in the asset's status change history, which you can see in the object's VIEW:

![](../../docs_assets/images/NfksQqV2vX4A5gu9pAPbS74aoPttQxnWQQ.png)

## Automating asset status changes

This consists of configuring asset status changes according to the progress of Work Orders, keeping the real status of assets up to date without manual intervention.

### What does this feature do?

When a Work Order changes status (for example, from Pending to In Progress):

1. It automatically identifies the machines linked to the order.
2. It changes their operational status according to preconfigured rules. A typical configuration would be:
    - **Planned maintenance (preventive)**: follows the rules of the associated intervention.
    - **Breakdowns or urgent jobs**: follows the rules of the order type.
3. It records the change in the asset's history along with the justification.

!!! example "Examples"
    - When maintenance starts: Under maintenance.
    - When a breakdown is reported (which implies a machine stop): Unplanned stop.
    - When the order is closed: In operation.

**Status flow**

The work order does not need to pass through exactly the configured status to trigger a specific asset status. The initial status is activated when the order transitions from the status configured as initial to the status configured as final. The final status, in turn, is activated when the order reaches the status defined as final or any later status, up to the last possible status of the order, which is VALIDATED. This logic ensures flexible management that adapts to the actual flow of order statuses in Bruno GMAO.

**Work order cancellation**

- When a work order is cancelled, the assets assigned to that order return to the status they had before the assignment.
- This ensures that the asset does not remain stuck in an incorrect status (for example, Stopped due to breakdown) if no intervention is ultimately going to be carried out.
- The status history keeps a trace of the assignment and the subsequent reversal, recording who cancelled the order and when.

**Unassigning an asset from a work order**

- When an asset is unassigned from an order in progress, that asset also automatically returns to the status it had before being linked to the order.
- This way, only the assets that remain assigned to the order keep a modified status.
- As with cancellation, the unassignment is recorded in the history to ensure traceability.

### How is it configured?

**Rules at the Intervention level**

You can specify at the intervention level whether you want to automate status changes based on the statuses that the orders linked to an intervention go through:

![](../../docs_assets/images/4HNQfJda-8GjCv3Wy7sWCOcuDVhq6PU0kQ.png)

**Rules at the Request Type level (Order Types)**

You can specify at the order type level whether you want to automate status changes based on the statuses that the orders linked to that type go through:

![](../../docs_assets/images/Xn_MJmUOGKqWDCWfeuyNRTBVX5D3BcvulA.png)

!!! warning "Important"
    - Intervention rules take priority over Order Type rules if both configurations apply to a work order.
    - If there is no configuration, no automatic changes are applied.

### Daily use

Workflow:

1. Update the order status (mobile or desktop). For example, change from Approved to In Progress.
2. The system:
    - Detects the linked machines.
    - Changes their operational status.

!!! example "Example"
    - Order: Urgent repair of compressor A (Corrective).
    - Rule:
        - Approved → Unplanned stop
        - Closed → In operation
    - Result:
        - When approved: the compressor shows Unplanned stop.
        - When closed: it returns to In operation.

## Common problems

- **Status does not change**: check that the order has assets and configured rules.
- **Incorrect status on closing**: review the *Final status* configuration.
- **Double change**: check that there are no contradictory rules.

## Best practices

- Test new rules with test orders.
- Review configurations every month.
- Use clear, distinct statuses.
