# Closing types

Closing types let you close a work order and trigger automatic actions. You need them when a closure must change asset status, create a follow-up order, or mark the work as billable.

## What a closing type does

Closing a maintenance request goes beyond marking it as finished. Depending on the closing type, it can:

- Update the status of Assets.
- Create new requests for follow-up.
- Mark the task as billable.

This automates tasks to avoid errors, ensures closures only happen when requirements are met, and makes it easier to track pending work.

## Create a closing type

1. In the configuration section, open the `Tipos de cierre de Peticiones` menu.

    ![](../../docs_assets/images/C_v0Qi_p1VFBoxRr2nJL_i2cQZzYI1cZsw.png)

2. Click Nuevo and fill in the required fields:

    ![](../../docs_assets/images/HHeC-T3SUJGtDgEPVaFhzHToNa5H28g15g.png)

| Field | Description |
|---|---|
| **Código**, **Descripción** and **Color** | Identify the closing type. |
| **Estado de la OT en la que se activa el tipo de cierre** | The WO must be in this status for this closing type to be applied. |
| **Requerir Seguimiento** | When selected, the Tipo de Solicitud Seguimiento combo is shown. Applying the closing type creates a WO linked to the order being closed, of the type specified in the combo. |
| **Establecer Situación del Activo en** | When the closing type is applied, the assets linked to the order are set to the selected status. |
| **Bloquear Activo** or **Dar de Baja Activo** | Changes the status of the assets linked to the order to Blocked or Decommissioned, respectively. |

## Assign closing types to request types

In each request type, specify which closing types can be applied to that request type or work order.

![](../../docs_assets/images/DmzueRlHAJM7ayYii0DMm0yhY6-ShU43Gg.png)

## Apply a closing type to an order

!!! warning "Prerequisite"
    The WO must be of a type that has linked closing types and be in a status in which they can be applied (according to the Estado de la OT en la que se activa el tipo de cierre field).

1. An option to apply the closure appears in the menu of the WO processes:

    ![](../../docs_assets/images/rneC-NOfNHjVjsD88cQL3yMGW4f2FQAW9w.png)

2. A modal opens. Select the closing type and, optionally, add comments:

    ![](../../docs_assets/images/fx3_i9V8jgGwR8ZTyM7WhP0R4_mK2B2Kyg.png)

3. Check the result: the closing type applied to the order is shown (1) and, if it is configured to generate a follow-up order, the new linked order (2):

    ![](../../docs_assets/images/bhb2XImYpavGs_-LLhHhlyRgkwt6Vi50mw.png)

## Things to keep in mind

- **Impact on assets**: the closure can change the status and condition of the assets linked to the order.
- **Generation of new orders**: depending on the configuration, the closure can automatically create follow-up orders related to the original order.
- **Multiple closures**: it is not usual, but you can apply more than one closing type to the same order. Each additional closure can produce cumulative changes on the assets and generate new linked orders.

!!! warning "Irreversible action"
    Applying a closing type cannot be undone. In case of error, you will need to manually manage the assets to return them to their correct state or status.
