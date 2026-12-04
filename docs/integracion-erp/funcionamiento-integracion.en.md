# How the integration works

With the AHORA ERP integration in Bruno GMAO, you can view stock by the warehouses that exist in the ERP.

You can also send Bruno Requests to the ERP as Work reports so that they continue to be managed within the ERP itself.

!!! warning "Prerequisite"
    Before you start, you must have completed the integration setup described in the document [Configuración de la Integración con AHORA ERP](configuracion-integracion.md).

## Before you begin

**One-way synchronization**

Data synchronization between AHORA ERP and Bruno is generally one-way. Except for certain specific processes, data always flows from AHORA ERP to Bruno GMAO, and changes made in Bruno to linked objects are not passed back to the ERP. In addition, data common to both applications is locked in Bruno.

**Configuration limitations**

1. The ERP family tree must contain machines and materials in different nodes, because during integration setup you specify which levels of the family tree are machines and which are materials.
2. If ERP customer synchronization is enabled, customers must have plants, at least one of them as a work center.
3. If ERP company synchronization is enabled, companies must have branches, at least one of them as a work center.

**Limitations when sending Requests to ERP work reports**

1. In Bruno you can work with the stock breakdowns that exist in the ERP, which are Lots and Serial numbers at material level. The other ERP breakdowns (Packaging, Properties, and Locations) are not taken into account.
2. Bruno Requests cannot be multi-asset, because the ERP does not support this in its work reports.
3. The work report configuration in the ERP must be set up to work with Customer and Plant.
4. ERP machine items must be linked to a plant. If it is an internal machine, an internal customer and plant must exist.

**Definitions**

- When synchronizing Assets, Bruno only selects machine items configured as <fh-copy>Unico=1</fh-copy> and <fh-copy>Generico=0</fh-copy>.

## ERP objects vs Bruno GMAO objects

The relationship between the objects of both applications is as follows:

![](../../docs_assets/images/p_kXmmDeR1vYQLLiiy_mX9lzIEAmZ9g_pw.png)

![](../../docs_assets/images/b4JXxbTsNC8_cXsOyhgtKZ8s9LlensedXQ.png)

![](../../docs_assets/images/MBy23UpnBAt34FcXmvP6V4Ket7Ju5Jj0NA.png)

Before you start working, check that the data for these objects is correct in the ERP so that it can be transferred to Bruno properly.

Data shared between both applications is locked in Bruno so that it cannot be modified. If it needs to be changed, make the change in the ERP and the data is updated in Bruno at the next synchronization.

The following is an example of locked fields in the asset edit view. Fields in gray are locked; the rest are Bruno-only and can be modified:

![](../../docs_assets/images/1fjGhtSylnxlMIuIRfHHOOlE7c-S8HBiXA.png)

## Assets vs machine items

When the integration process synchronizes machines, it uses the <fh-copy>Ajena</fh-copy> field of <fh-copy>Articulos_Maquina</fh-copy> in the ERP to determine whether the asset is internal or external.

- If <fh-copy>Ajena=0</fh-copy> (internal asset), the asset's company and center are set to the company and branch linked to the machine item. Both fields are identified from <fh-copy>IdDelegacion</fh-copy> of <fh-copy>Articulos_Maquina</fh-copy>.
- If <fh-copy>Ajena=1</fh-copy> (external asset), the asset's company and center are set to the customer and plant linked to the machine item. Both fields are identified from <fh-copy>IdCliente</fh-copy> of <fh-copy>Articulos_Maquina</fh-copy>.

In either case, the `Generar parte a` field is set to the plant linked to the machine item.

!!! warning "Required field in the ERP"
    The <fh-copy>IdCliente</fh-copy> field of <fh-copy>Articulos_Maquina</fh-copy> must be filled in in the ERP if you want to generate work reports for the asset.

## Stock visibility

From Bruno you can view the stock of materials and spare parts in the ERP warehouses:

![](../../docs_assets/images/qV-VJDQ3mlgtplt-MDRW7j1eenOP4Spoyw.png)

The ERP stock, ordered stock, and reserved stock are shown. In addition, two Bruno-specific columns are added: the stock reserved in Bruno WOs and the material's available stock in the warehouse taking these reservations into account. This data is not available in the ERP.

If there are materials with Serial numbers or Lots, they are shown as labels at the end of the row.

![](../../docs_assets/images/cWAfSDsClkMq_xJJnMLVmZpN4r2U8XwGRg.png)

## Workshops

The Workshop object identifies each maintenance management unit. For example, you can distinguish between a workshop in Valencia and another in Madrid.

Each workshop defines the default warehouses to be used when working with ERP work reports. Workshops are synchronized with the ERP.

![](../../docs_assets/images/3fzOWueWosLshFAbpa1fvuQyy3AP3ivH_Q.png)

On the Asset form, you must specify which workshop performs interventions on that Asset by default:

![](../../docs_assets/images/pUN2TNAHrSqwF_qxUv4CQQd3hhtfPhD8Xw.png)

In Requests you can specify which Workshop manages that work order. This field is required if you are going to send Requests to ERP Work reports, because the ERP needs the workshop in the Work report to know which warehouses are involved in the Work report's stock movements.

## Material reservations

Stock movements and reservations take place in the ERP warehouses through the work report. This Work report is generated in the ERP when the Request is completed, so Bruno needs a material reservation system that makes reservations when the maintenance process starts.

For this purpose, Requests have a module where you specify the stock of materials reserved for each Request.

![](../../docs_assets/images/lK9etTVW2iLvhi9sFCCVlrid3qQHFyWXEQ.png)

Entering material reservations in WOs can be automated through tasks:

![](../../docs_assets/images/xRZBiWXOubbv8l5MD3hY8qJ91MB8YMztGA.png)

!!! note "Note"
    For details on how tasks work, see the document [Intervenciones y Tareas](../flujos-de-trabajo/intervenciones-y-tareas.md).

When you assign the task to the Request, if the `Reserva de materiales y repuestos al aprobar la solicitud` parameter is enabled, the materials in the Task are moved to the Request's Material Reservations when the Request changes from Generated to Approved status. At this point it is important to have the Workshop filled in on the Request, because the warehouse in the reservation lines is calculated from the workshop's operating warehouse.

WO material reservations are temporary: they take effect during the life of the WO. Once the WO is validated and the Work report is generated in the ERP, these reservations are deleted and material consumption is based on the actual consumption recorded in the Request's actions. In other words, material reservations are not transferred to the ERP report; what is transferred is the material charged in the Request's actions.

A Request's material reservations can be converted into an ERP Shipping Note. This lets you move material from the materials warehouse to the workshop warehouse before the WO is executed (this depends on the customer's logistics process).

When you add material reservation lines, the `Generar albarán de envío` option is enabled in the WO menu:

![](../../docs_assets/images/IIYFMzgvvW_MoiscCfHjBkqNxBWjrMhDuQ.png)

This generates a Shipping Note in the ERP in Generated status, which is shown assigned to the WO:

![](../../docs_assets/images/s7Xr3VEyn1FWCzP_gAhO4q5oXFGE6EWfMQ.png)

The shipping note is then updated from the ERP when the transfer to the workshop warehouse takes place, which usually happens when technicians go to pick up the material needed for the order. At this step, any breakdowns of the material by lots or Serial numbers are recorded in the shipping note.

## Generate ERP work report

!!! warning "Requirements for generating work reports"
    - Work report generation only supports single-asset WOs. It is not possible with a multi-asset WO.
    - Machine items must have stock (<fh-copy>stock=1</fh-copy>) in the ERP in order to generate work reports for them.

When you validate the Request, a button is displayed to generate the work report in the ERP.

![](../../docs_assets/images/AD6o5mFqm7ILZnm_DTcBRazZes-8fDHu3w.png)

Once the work report has been generated, the button lets you regenerate it or delete the WO from Bruno.

When the work report is generated:

- The work report is generated for the plant shown in the `Generar parte a` field.
- The ERP workshop linked to the Bruno workshop that manages the WO is specified.
- The ERP machine item linked to the Asset of the Bruno Request is specified.
- The material lines recorded in the actions are transferred to the material lines of the ERP work report, and the WO's material reservations are deleted. These consumptions are generated against the warehouse specified by the Workshop assigned to the WO.
- The labor lines of employee-type resources in the actions are transferred to the labor lines of the ERP work report.
- The labor lines of subcontractor-type resources in the actions are transferred to the external work lines of the ERP work report, as long as the subcontractor-type resource has a supplier assigned that is synchronized with the ERP suppliers.
- The expenses assigned to the request are transferred, as long as they have an assigned supplier that is linked to the ERP, the expense-request relationship is flagged to be transferred to the ERP, and the transfer % is greater than 0.

Once the ERP Work report has been generated, the process continues in the ERP. Work reports must be closed from the ERP to complete the warehouse stock consumption process.

If you want the work report to close automatically when it is generated from Bruno GMAO, enable the `Cerrar parte al generarlo` parameter.

## ERP vs Bruno stock process

The following is the basic diagram of the stock processes related to maintenance management. Not all ERP processes that act on stock are included. ERP processes are shown in blue and Bruno GMAO processes in purple.

### Process without shipping notes

![](../../docs_assets/images/WUGlAAvAPoawJw4Hqe8uM6V54Zxy2OSZkA.png)

### Process with shipping notes

![](../../docs_assets/images/cVeNI1RNL2GeMKSCpzDHU0iU-qClPCZtrA.png)
