# Closing types

This document will guide you through using the feature to apply closing types to work orders.

## Introduction to closure management

Closing a maintenance request goes beyond marking it as finished. You can choose between different closing types that trigger automatic actions, such as:

- Updating the status of Assets.
- Creating new requests for follow-up.
- Marking the task as billable.

Key benefits:

- Automates tasks to avoid errors.
- Ensures closures only happen when requirements are met.
- Makes it easier to track pending work.

## Creating closing types

In the configuration section, go to the `Tipos de cierre de Peticiones` menu.

![](../../docs_assets/images/C_v0Qi_p1VFBoxRr2nJL_i2cQZzYI1cZsw.png)

To create one, click Nuevo and fill in the required fields:

![](../../docs_assets/images/HHeC-T3SUJGtDgEPVaFhzHToNa5H28g15g.png)

| Field | Description |
|---|---|
| **Código**, **Descripción** and **Color** | Identify the closing type. |
| **Estado de la OT en la que se activa el tipo de cierre** | The WO must be in this status for this closing type to be applied. |
| **Requerir Seguimiento** | When selected, the Tipo de Solicitud Seguimiento combo is shown. When this closing type is applied, a WO linked to the order being closed is created, and the WO type is the one specified in this combo. |
| **Establecer Situación del Activo en** | If an asset status is specified here, when the closing type is applied the assets linked to that order are set to the selected status. |
| **Bloquear Activo** or **Dar de Baja Activo** | Changes the status of the assets linked to the order to Blocked or Decommissioned, respectively. |

## Assigning closing types to request types

In the request types, you must assign which closing types can be applied to that request type or work order.

![](../../docs_assets/images/DmzueRlHAJM7ayYii0DMm0yhY6-ShU43Gg.png)

## How to apply a closing type to a request

!!! warning "Prerequisite"
    The WO must be of a type that has linked closing types and be in a status in which they can be applied (according to the Estado de la OT en la que se activa el tipo de cierre field).

Steps to apply a closing type to a WO:

An option is enabled in the menu of the WO processes:

![](../../docs_assets/images/rneC-NOfNHjVjsD88cQL3yMGW4f2FQAW9w.png)

A modal opens where you select the closing type and optional comments:

![](../../docs_assets/images/fx3_i9V8jgGwR8ZTyM7WhP0R4_mK2B2Kyg.png)

You will see the closing type that was applied to the order (1) and, if the closing type is configured to generate a follow-up order, the new linked order (2):

![](../../docs_assets/images/bhb2XImYpavGs_-LLhHhlyRgkwt6Vi50mw.png)

## Things to keep in mind

When applying a closing type, you should consider the following:

- **Impact on assets**: the closure can change the status and condition of the assets linked to the order.
- **Generation of new orders**: depending on the configuration, the closure can automatically create follow-up orders related to the original order.
- **Multiple closures**: although it is not usual, it is possible to apply more than one closing type to the same order. Each additional closure can produce cumulative changes on the assets and generate new linked orders.

!!! warning "Irreversible action"
    Applying a closing type cannot be undone. In case of error, you will need to manually manage the assets to return them to their correct state or status.
