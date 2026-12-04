# Maintenance plans

Maintenance plans (MPs) make up the preventive maintenance of assets.

They are strategies and programs designed to ensure the efficient, long-lasting operation of equipment, machinery, facilities, or other assets in an organization. These plans are essential to guarantee the availability, reliability, and optimal performance of assets throughout their life cycle.

An MP consists of a list of interventions that represent the different types of actions we must perform on the asset throughout its life cycle. In each MP intervention, the recurrence of that intervention within that MP is configured; we call this configuration a *Trigger* (*Disparador*).

These triggers tell us when to create preventive review jobs for the asset during the review calculation.

## Creating a maintenance plan

![](../../docs_assets/images/DLCgT5TOsc3LFyNuPPhQ5Ntg_JMzwe_QmA.png)

| Field | Description |
|---|---|
| **Descripción** | Name we give to the maintenance plan. |
| **Fecha** | Creation date of the maintenance plan. |
| **Tipo de Activo** | (Optional) We can link the MP to an asset type so that, when adding interventions, only the interventions linked to that asset type are shown. |
| **Deshabilitado** | If we disable a maintenance plan, it is no longer taken into account when calculating preventive reviews. |
| **Observaciones** | (Optional) Comments and notes for information purposes. |

## Assigning interventions

!!! note "Note"
    For more information about interventions and tasks, see the following link: [Interventions and Tasks](intervenciones-y-tareas.md)

![](../../docs_assets/images/5NUrmtiU9GaBet7A9JV8uBGIrq2CpskBxw.png)

When assigning interventions to the MP, there are 3 options:

- **Catálogo**: shows the list of interventions from the intervention catalog. If the MP is linked to an asset type, it only shows the interventions of that asset type. With this option, we are linking the catalog intervention itself; therefore, if the intervention is modified in the catalog, you are automatically modifying that intervention in all the MPs where it was assigned this way.
- **Importar/Clonar**: works like the previous option, except that here we are not linking the catalog intervention itself; instead, we first make a copy and link that copy. Therefore, it is not affected if that intervention is modified in the intervention catalog.
- **Nuevo**: with this option, instead of selecting existing interventions, we can create them on the spot and leave them linked.

## Intervention configuration: triggers and tasks

When we open the intervention configuration, we see two tabs: *Disparadores* (Triggers) and *Tareas* (Tasks).

### Tasks

When we link an intervention to the MP using the Catálogo or Importar/Clonar option, if the intervention has a list of tasks defined, they are imported into the configuration of that MP's intervention. Otherwise, no tasks appear and we have to create or assign them manually.

![](../../docs_assets/images/0iErq6TZfbV1AXTp1QXTEbMnFyuYoA0VmA.png)

To add tasks manually, there are 3 options:

- **Catálogo**: shows the list of tasks from the task catalog. With this option, we are linking the catalog task itself; therefore, if the task is modified in the catalog, you are automatically modifying that task in all the MP interventions where it was assigned this way.
- **Importar/Clonar**: works like the previous option, except that here we are not linking the catalog task itself; instead, we first make a copy and link that copy. Therefore, it is not affected if that task is modified in the task catalog.
- **Nuevo**: with this option, instead of selecting existing tasks, we can create them on the spot and leave them linked to the MP intervention.

From this same screen, we can create, delete, or modify the inputs associated with the tasks.

These tasks are carried over to the WOs generated from these MP interventions.

### Triggers

In the triggers, we specify the information the review calculation needs to know when to create review jobs from each MP intervention.

All triggers share a common section:

![](../../docs_assets/images/SOCZNuc-W7_OAKSq21krHvFFc2vpOhSRnw.png)

| Field | Description |
|---|---|
| **Tipo de disparador** | Defines how the review is triggered. The available types are described in the following table. |
| **Fecha Activación** | Date from which this trigger takes effect and can start generating preventive review jobs. |
| **Petición automática** | The preventive review calculation creates planned jobs from which the user can generate WOs (work order requests). If this option is enabled, the linked WO is also created at the moment the planned job is generated. |
| **Aceptar al crear** | (Shown if Petición automática is enabled). If we enable this option, the WO is set to Accepted status when it is created. If we do not enable it, the WO is created in Generated status. |
| **Deshabilitado** | We can disable the trigger to leave it inactive so that it is not taken into account in the review calculation. |

Trigger types:

| Type | Description |
|---|---|
| **Fechas** | Triggers that measure based on elapsed time. |
| **Contador** | Triggers that measure based on the accumulation of cycles of a cumulative meter. |
| **Medidor** | Triggers that run when a reading from a non-cumulative meter falls outside the allowed range. |
| **Eventos** | Triggers that run when a certain event occurs in the system. These events must be defined beforehand. |

**DATE trigger type**

![](../../docs_assets/images/ulxVCaz8k-G0WKoY91XN7LjEz5i_8rpTaw.png)

| Field | Description |
|---|---|
| **Frecuencia** | The time unit or frequency we count in. Options: Day, Week, Month, Year, Monday, Tuesday, Wednesday, Thursday, Friday, Saturday, Sunday. |
| **Número de frecuencia** | Every how many frequency units the trigger must run. |
| **Días antes de la planificación** | How many days before the trigger is met we want the planned review job to be generated automatically. This basically specifies how far in advance we want the jobs to be planned to be visible in the system. |
| **Planificación fija** | Indicates whether the cycles are fixed or depend on the previous review. |
| **Ilimitado** | If we enable this option, the trigger runs for the entire life of the asset or, at least, as long as the trigger is active. If we do not enable it, we must specify the number of times we want it to run. Once it has run that number of times, it is not triggered again. |

!!! example "Días antes de la planificación"
    If we have a weekly trigger (frequency: weekly, frequency number: 1) and Días antes de planificación = 2, if the next review is on 02/26, the review job for 02/26 is generated starting on 02/24.

!!! example "Planificación fija"
    If we have an annual schedule that is usually carried out in February and in a given year, for whatever reason, it ends up being carried out in March, the following year it will be carried out in February if we enable Planificación fija, or in March if we do not.

In date triggers, we can also specify the active months of the trigger. All months are enabled by default, but we can clear the months in which, if a review falls in that month, it is generated in the next month that is enabled.

![](../../docs_assets/images/p26SjZp1tr_97ivXQFOSVHo5QS7wm9wumw.png)

**COUNTER trigger type**

![](../../docs_assets/images/aaYcjSWu6ybLF0PRmFx4zH3_9tg4h914IA.png)

| Field | Description |
|---|---|
| **Tipo de Contador** | The type of meter that controls the trigger. An asset can have several meters of different types. For a trigger to generate preventive review jobs on a specific asset, that asset must have enabled the meter type that matches the meter type of the corresponding trigger. |
| **Para cada** | Number of cycles that elapse between one review and the next. |
| **Hasta** | If we leave this field empty, it is generated throughout the asset's entire life cycle. If we want to limit it to reaching a certain number, we specify it here. |
| **Planificación Fija** | Indicates whether the cycles are fixed or depend on the previous review. Same as we saw for dates, but in this case based on meter cycles. |
| **Ciclos antes de planificar** | How many cycles before the trigger is met we want the planned review job to be generated automatically. It is similar to the Días antes de planificación field in the Dates section. |

!!! example "Ciclos antes de planificar"
    If we enter 2,000 cycles in this field and the next review is generated when the asset reaches 30,000 cycles, the review job for the 30,000 cycles is generated for that asset starting at 28,000 cycles.

!!! warning "Reading required"
    A reading that exceeds 28,000 cycles must be recorded in the system on the meter of the asset in question.

**DUAL trigger type**

![](../../docs_assets/images/CEX3LMyBQ6BfCnrz_UzvRsHVDYfPYCAWCw.png)

In DUAL triggers, we define the data of a DATE trigger and the data of a COUNTER trigger. During the review calculation, both definitions are evaluated and the review is generated when either one is met, advancing both to the next calculation cycle.

!!! example "Example"
    In the example, we have a DUAL trigger in which we define that it is met every month or every 500 hours. Suppose it is 08/30/2024, one month has passed since the last review (07/30/2024), and the hour meter reads 300 hours; in this case, it will be triggered by the monthly frequency. In the current intervention planning, we set the current trigger values, both for date (08/30/24) and for meter (500 hours), so the system is ready to generate the new review on 09/30/24 or at 1000 hours, whichever comes first.

**GAUGE trigger type**

![](../../docs_assets/images/ua9xhKw-i3N2Vl-FRzbmxLi5Ny4pfzOq1A.png)

Similar to the counter type but simplified: here we only select the non-cumulative meter type (gauge) and define the valid range.

- **Tipo de Medidor**: the type of gauge that controls the trigger. An asset can have several gauges of different types. For a trigger to generate preventive review jobs on a specific asset, that asset must have enabled the meter type that matches the meter type of the corresponding trigger.
- **Valor mínimo válido** | **Valor máximo válido**: we define the range of valid measurements. If a gauge reading outside this range enters the system, the trigger runs.

**EVENT trigger type**

![](../../docs_assets/images/D1OIb6_ytdOcdxZYz503eRYbRoTbnYBcVg.png)

For this type of trigger, we only need to select an event from the list of available events. The event already includes the logic needed to run at the moment the event defines.

## Linked interventions

In a maintenance plan intervention, we can specify that, when the work order for that intervention is generated, we want work orders linked to the main order to be launched, usually to perform work before or after the execution of that main order. For example, when we have an ITV (vehicle inspection) intervention, we want to first carry out a work order to perform a PRE-ITV.

To register these linked interventions, we do so from the Peticiones vinculadas tab of the main intervention specified in the maintenance plan.

![](../../docs_assets/images/-nxcBHwNu8AEw87kLDoGC7e9RSTE5RCKKg.png)

When adding a linked intervention, we specify an intervention belonging to the asset type in question, the number of days of difference from the main work order, and whether those days are before or after the date of the main order. We also specify whether we want to keep them together with the main order; that is, if we change the date of the main order, we want the linked orders to change their date, keeping the same difference in days they previously had.

![](../../docs_assets/images/qVcYFeg7-Jl6llHwziyqMsB28pZfrqcaqA.png)

When calculating reviews, the planned job is generated only for the main intervention of the maintenance plan. The work orders of the linked interventions are generated when we generate the work order of the main intervention.

Let's look at the process.

When calculating reviews, the planned job is generated (we have configured it not to generate the work order automatically):

![](../../docs_assets/images/M_NLyK6ovcEeuGZIHCq2aKy7in6EAr_3QQ.png)

When we generate the work order from the planned job, we see that for the same planned job we now have 2 work orders:

![](../../docs_assets/images/Sn85QNN3vbAZLtZDHMUhUkw4ac-pyvX3_w.png)

When we open the main order, we see its associated orders and see that they were generated with the difference in days specified in the maintenance plan:

![](../../docs_assets/images/0qelhzXJbFvDREhBH21ZtsHgZWasX8X38A.png)

From the linked requests, we can see whether the "Mantener juntas" value is enabled or not, which we can change by clicking the icon (in color it is active and in gray it is disabled):

![](../../docs_assets/images/74xJ2YHYYslLpwtm3D0aLFl_aQu2EqeuiQ.png)

If "Mantener juntas" is enabled and we change the date of the main order, the date of the linked order is changed, preserving the difference in days between the two. This only happens when we change the date of the main order; changing the date of the dependent order never changes the date of the main order.

If we open the linked order, we see an indication that it is linked to a main order, and we can access it by clicking that line:

![](../../docs_assets/images/NFFD-0XmuKtZIuWR2IIZMl86_i4uB0pVmQ.png)

Finally, in the request list we can see whether an order is a main order with dependent orders or a dependent order (a green icon with an up arrow indicates a main order and a yellow icon with a down arrow indicates a dependent order):

![](../../docs_assets/images/Qjsk6hTscoZM0DrCkLWmMPKrMu_YA93Ahw.png)

## Assigning maintenance plans to assets

For an asset to generate its first preventive review, it takes the asset's commissioning date as the initial date, which we can modify on the Asset edit page.

From the Asset record, we can assign one or several maintenance plans to it.

![](../../docs_assets/images/ZaruIj57BcobGGD5wEAQNZWbU4bGPI0rYw.png)

When assigning it, we specify the date from which the maintenance plan becomes active:

![](../../docs_assets/images/oJdFHPbV-4r0ASpgPZyn41IrP8mZp4fTqg.png)

Optionally, we can set schedules for any intervention included in the maintenance plan:

![](../../docs_assets/images/XZuiYL6erOxM2h9gEaCguY1Dk8bbJMZ34Q.png)

This means that, when the WOs for those interventions are generated, their start and end times are set based on this schedule setting. In addition, we can specify the resource planning function so that it assigns the resources that meet the function on the date the WO is generated:

![](../../docs_assets/images/udy4BS9oWIT2yzlpb3ZT4fveQHrGrLTa6w.png)

Finally, we can bulk-assign maintenance plans to assets from the asset list by selecting the assets to assign and running the `Asignar Plan de Mantenimiento` process:

![](../../docs_assets/images/H1xOmrKDcdjc7FknHoIB6waIRQpMgQKx0Q.png)
