# How the integration works

This page describes how data is shared between AHORA ERP and Bruno GMAO. With the integration you can view the stock of the ERP warehouses and send Bruno Requests to the ERP as Work reports, so they continue to be managed there.

!!! warning "Prerequisite"
    Before you start, you must have completed the integration setup described in the document [Configuración de la Integración con AHORA ERP](configuracion-integracion.md).

## What to know before you begin

### One-way synchronization

- Data flows from AHORA ERP to Bruno GMAO, except for certain specific processes.
- Changes made in Bruno to linked objects are not passed back to the ERP.
- Data common to both applications is locked in Bruno.

### Configuration limitations

1. The ERP family tree must contain machines and materials in different nodes, because during integration setup you specify which levels of the family tree are machines and which are materials.
2. If ERP customer synchronization is enabled, customers must have plants, at least one of them as a work center.
3. If ERP company synchronization is enabled, companies must have branches, at least one of them as a work center.

### Limitations when sending Requests to ERP work reports

1. In Bruno you can work with the stock breakdowns that exist in the ERP, which are Lots and Serial numbers at material level. The other ERP breakdowns (Packaging, Properties, and Locations) are not taken into account.
2. Bruno Requests cannot be multi-asset, because the ERP does not support this in its work reports.
3. The work report configuration in the ERP must be set up to work with Customer and Plant.
4. ERP machine items must be linked to a plant. If it is an internal machine, an internal customer and plant must exist.

### Definitions

- **Synchronized Assets**: Bruno only selects machine items configured as <fh-copy>Unico=1</fh-copy> and <fh-copy>Generico=0</fh-copy>.

## ERP objects vs Bruno GMAO objects

The relationship between the objects of both applications is as follows:

![](../../docs_assets/images/p_kXmmDeR1vYQLLiiy_mX9lzIEAmZ9g_pw.png)

![](../../docs_assets/images/b4JXxbTsNC8_cXsOyhgtKZ8s9LlensedXQ.png)

![](../../docs_assets/images/MBy23UpnBAt34FcXmvP6V4Ket7Ju5Jj0NA.png)

Before you start working, check that the data for these objects is correct in the ERP so that it transfers to Bruno properly.

Shared data is locked in Bruno. To change it, edit it in the ERP: it is updated in Bruno at the next synchronization.

In the asset edit view, fields in gray are locked; the rest are Bruno-only and can be modified:

![](../../docs_assets/images/1fjGhtSylnxlMIuIRfHHOOlE7c-S8HBiXA.png)

## Assets vs machine items

When synchronizing machines, the process reads the <fh-copy>Ajena</fh-copy> field of <fh-copy>Articulos_Maquina</fh-copy> in the ERP to determine whether the asset is internal or external.

=== "Internal asset (Ajena=0)"

    The asset's company and center are set to the company and branch linked to the machine item. Both fields are identified from <fh-copy>IdDelegacion</fh-copy> of <fh-copy>Articulos_Maquina</fh-copy>.

=== "External asset (Ajena=1)"

    The asset's company and center are set to the customer and plant linked to the machine item. Both fields are identified from <fh-copy>IdCliente</fh-copy> of <fh-copy>Articulos_Maquina</fh-copy>.

In both cases, the `Generar parte a` field contains the plant linked to the machine item.

!!! warning "Required field in the ERP"
    The <fh-copy>IdCliente</fh-copy> field of <fh-copy>Articulos_Maquina</fh-copy> must be filled in in the ERP if you want to generate work reports for the asset.

## Stock visibility

From Bruno you can view the stock of materials and spare parts in the ERP warehouses:

![](../../docs_assets/images/qV-VJDQ3mlgtplt-MDRW7j1eenOP4Spoyw.png)

The ERP stock, ordered stock, and reserved stock are shown. Bruno adds two columns of its own that do not exist in the ERP:

- **Stock reserved in Bruno WOs**.
- **Available stock**: the material's stock in the warehouse taking those reservations into account.

Materials with Serial numbers or Lots are shown as labels at the end of the row.

![](../../docs_assets/images/cWAfSDsClkMq_xJJnMLVmZpN4r2U8XwGRg.png)

## Workshops

The Workshop object identifies each maintenance management unit. For example, you can distinguish between a workshop in Valencia and another in Madrid.

Each workshop defines the default warehouses used when working with ERP work reports. Workshops are synchronized with the ERP.

![](../../docs_assets/images/3fzOWueWosLshFAbpa1fvuQyy3AP3ivH_Q.png)

On the Asset form, specify which workshop performs interventions on that Asset by default:

![](../../docs_assets/images/pUN2TNAHrSqwF_qxUv4CQQd3hhtfPhD8Xw.png)

In Requests, specify which Workshop manages the work order. This field is required if you are going to send the Request to an ERP Work report, because the ERP needs the workshop to know which warehouses are involved in the Work report's stock movements.

## Material reservations

Stock movements and reservations take place in the ERP warehouses through the work report. That Work report is generated in the ERP when the Request is completed, so Bruno needs its own reservation system that works when the maintenance process starts.

### Reserve material on a Request

Requests have a module where you specify the stock of materials reserved for each one.

![](../../docs_assets/images/lK9etTVW2iLvhi9sFCCVlrid3qQHFyWXEQ.png)

You can automate entering reservations in WOs through tasks:

![](../../docs_assets/images/xRZBiWXOubbv8l5MD3hY8qJ91MB8YMztGA.png)

!!! note "Note"
    For details on how tasks work, see the document [Intervenciones y Tareas](../flujos-de-trabajo/intervenciones-y-tareas.md).

When you assign the task to the Request, if the `Reserva de materiales y repuestos al aprobar la solicitud` parameter is enabled, the materials in the Task move to the Request's Material Reservations when the Request changes from Generated to Approved status. For the warehouse in the reservation lines to be calculated correctly, the Request must have its Workshop filled in: the warehouse is taken from the workshop's operating warehouse.

??? note "What happens to reservations when the work report is generated"
    WO material reservations are temporary: they take effect during the life of the WO.

    Once the WO is validated and the Work report is generated in the ERP, the reservations are deleted. Material consumption is based on the actual consumption recorded in the Request's actions.

    In other words, reservations are not transferred to the ERP report; what is transferred is the material charged in the Request's actions.

### Generate a shipping note

A Request's material reservations can be converted into an ERP Shipping Note. This lets you move material from the materials warehouse to the workshop warehouse before the WO is executed (depending on the customer's logistics process).

1. Add material reservation lines to the WO. The `Generar albarán de envío` option is enabled in the WO menu.

    ![](../../docs_assets/images/IIYFMzgvvW_MoiscCfHjBkqNxBWjrMhDuQ.png)

2. Run `Generar albarán de envío`. A Shipping Note in Generated status is created in the ERP and shown assigned to the WO.

    ![](../../docs_assets/images/s7Xr3VEyn1FWCzP_gAhO4q5oXFGE6EWfMQ.png)

3. Update the shipping note from the ERP when the transfer to the workshop warehouse takes place, which usually happens when technicians pick up the material. At this step, any breakdowns of the material by lots or Serial numbers are recorded in the shipping note.

## Generate ERP work report

!!! warning "Requirements for generating work reports"
    - Work report generation only supports single-asset WOs. It is not possible with a multi-asset WO.
    - Machine items must have stock (<fh-copy>stock=1</fh-copy>) in the ERP in order to generate work reports for them.

When you validate the Request, a button appears to generate the work report in the ERP.

![](../../docs_assets/images/AD6o5mFqm7ILZnm_DTcBRazZes-8fDHu3w.png)

Once the work report has been generated, the button lets you regenerate it or delete the WO from Bruno.

??? example "What is transferred when the work report is generated"
    - The work report is generated for the plant shown in the `Generar parte a` field.
    - The ERP workshop linked to the Bruno workshop that manages the WO is specified.
    - The ERP machine item linked to the Asset of the Bruno Request is specified.
    - The material lines recorded in the actions are transferred to the material lines of the ERP work report, and the WO's material reservations are deleted. These consumptions are generated against the warehouse specified by the Workshop assigned to the WO.
    - The labor lines of employee-type resources in the actions are transferred to the labor lines of the ERP work report.
    - The labor lines of subcontractor-type resources in the actions are transferred to the external work lines of the ERP work report, as long as the subcontractor-type resource has a supplier assigned that is synchronized with the ERP suppliers.
    - The expenses assigned to the request are transferred, as long as they have an assigned supplier that is linked to the ERP, the expense-request relationship is flagged to be transferred to the ERP, and the transfer % is greater than 0.

Once the Work report has been generated, the process continues in the ERP. Close the work reports from the ERP to complete the warehouse stock consumption process.

To close the work report automatically when it is generated from Bruno GMAO, enable the `Cerrar parte al generarlo` parameter.

## ERP vs Bruno stock process

The diagrams show the basic stock processes related to maintenance management; they do not include all ERP processes that act on stock. ERP processes are shown in blue and Bruno GMAO processes in purple.

### Process without shipping notes

![](../../docs_assets/images/WUGlAAvAPoawJw4Hqe8uM6V54Zxy2OSZkA.png)

### Process with shipping notes

![](../../docs_assets/images/cVeNI1RNL2GeMKSCpzDHU0iU-qClPCZtrA.png)
