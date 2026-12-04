# Maintenance plans

A maintenance plan (MP) defines the preventive maintenance of an asset: which interventions must be done and how often. You need it so the review calculation can generate preventive jobs.

- **MP intervention**: each action performed on the asset throughout its life cycle.
- **Trigger** (*Disparador*): the recurrence setting of each intervention within the MP. It tells the review calculation when to create a preventive review job.

## Create a maintenance plan

Fill in the fields of the creation form:

![](../../docs_assets/images/DLCgT5TOsc3LFyNuPPhQ5Ntg_JMzwe_QmA.png)

| Field | Description |
|---|---|
| **Descripción** | Name of the maintenance plan. |
| **Fecha** | Creation date of the plan. |
| **Tipo de Activo** | (Optional) Links the MP to an asset type. When adding interventions, only those of that type are shown. |
| **Deshabilitado** | A disabled plan is no longer taken into account when calculating preventive reviews. |
| **Observaciones** | (Optional) Informational comments. |

## Assign interventions to the plan

For more information about interventions and tasks, see [Interventions and Tasks](intervenciones-y-tareas.md).

Add interventions from the interventions tab of the MP:

![](../../docs_assets/images/5NUrmtiU9GaBet7A9JV8uBGIrq2CpskBxw.png)

There are 3 ways to assign them:

| Option | What it does | Effect of changing the intervention in the catalog |
|---|---|---|
| **Catálogo** | Shows the interventions from the catalog (only those of the asset type if the MP has one) and links the intervention itself. | It changes in all MPs where it was assigned this way. |
| **Importar/Clonar** | Makes a copy of the catalog intervention and links the copy. | The MP is not affected. |
| **Nuevo** | Creates the intervention on the spot and leaves it linked. | Not applicable. |

## Configure tasks and triggers

When you open the configuration of an MP intervention, you see two tabs: *Disparadores* (Triggers) and *Tareas* (Tasks).

### Intervention tasks

If you link the intervention with **Catálogo** or **Importar/Clonar** and it has tasks defined, they are imported into the MP intervention. If it has no tasks, create or assign them manually.

![](../../docs_assets/images/0iErq6TZfbV1AXTp1QXTEbMnFyuYoA0VmA.png)

To add tasks manually, there are 3 options:

| Option | What it does | Effect of changing the task in the catalog |
|---|---|---|
| **Catálogo** | Shows the tasks from the task catalog and links the task itself. | It changes in all MP interventions where it was assigned this way. |
| **Importar/Clonar** | Makes a copy of the catalog task and links the copy. | The intervention is not affected. |
| **Nuevo** | Creates the task on the spot and leaves it linked to the MP intervention. | Not applicable. |

From the same screen you can create, delete, or modify the inputs associated with the tasks. Tasks are carried over to the WOs generated from the MP intervention.

### Common trigger fields

In the triggers, you specify the information the review calculation needs to know when to create review jobs from each intervention. All triggers share these fields:

![](../../docs_assets/images/SOCZNuc-W7_OAKSq21krHvFFc2vpOhSRnw.png)

| Field | Description |
|---|---|
| **Tipo de disparador** | Defines how the review is triggered (see the types below). |
| **Fecha Activación** | Date from which the trigger takes effect and can generate preventive review jobs. |
| **Petición automática** | The review calculation creates planned jobs, from which the user generates WOs (work order requests). If you enable this option, the linked WO is created at the same time as the planned job. |
| **Aceptar al crear** | (Shown if Petición automática is enabled). The WO is created in Accepted status. If not enabled, it is created in Generated status. |
| **Deshabilitado** | Leaves the trigger inactive: it is not taken into account in the review calculation. |

Trigger types:

| Type | Description |
|---|---|
| **Fechas** | Measures elapsed time. |
| **Contador** | Measures the accumulation of cycles of a cumulative meter. |
| **Medidor** | Runs when a reading from a non-cumulative meter falls outside the allowed range. |
| **Eventos** | Runs when a certain system event occurs. Events must be defined beforehand. |

### Configure each trigger type

=== "Date"

    ![](../../docs_assets/images/ulxVCaz8k-G0WKoY91XN7LjEz5i_8rpTaw.png)

    | Field | Description |
    |---|---|
    | **Frecuencia** | Time unit used for counting. Options: Day, Week, Month, Year, Monday, Tuesday, Wednesday, Thursday, Friday, Saturday, Sunday. |
    | **Número de frecuencia** | Every how many frequency units the trigger runs. |
    | **Días antes de la planificación** | How many days in advance the planned review job is generated. It defines how long before the due date the jobs to be planned are visible in the system. |
    | **Planificación fija** | Indicates whether the cycles are fixed or depend on the previous review. |
    | **Ilimitado** | If enabled, the trigger runs for the entire life of the asset, or as long as it is active. If not, specify how many times it runs; once it reaches that number, it no longer triggers. |

    ??? example "Días antes de la planificación"
        Weekly trigger (frequency: weekly, frequency number: 1) with Días antes de planificación = 2. If the next review is on 02/26, the review job for 02/26 is generated starting on 02/24.

    ??? example "Planificación fija"
        An annual review is usually done in February, but one year it ends up being done in March. The following year it will be done in February if you enable Planificación fija, or in March if you do not.

    All months are active by default. Clear the months in which you do not want reviews generated: if a review falls in a cleared month, it is generated in the next enabled month.

    ![](../../docs_assets/images/p26SjZp1tr_97ivXQFOSVHo5QS7wm9wumw.png)

=== "Counter"

    ![](../../docs_assets/images/aaYcjSWu6ybLF0PRmFx4zH3_9tg4h914IA.png)

    | Field | Description |
    |---|---|
    | **Tipo de Contador** | Type of meter that controls the trigger. An asset can have several meters of different types. To generate reviews on an asset, it must have the trigger's meter type enabled. |
    | **Para cada** | Number of cycles between one review and the next. |
    | **Hasta** | If left empty, it is generated throughout the asset's entire life cycle. Enter a number to limit it. |
    | **Planificación Fija** | Indicates whether the cycles are fixed or depend on the previous review. Same as in Dates, but based on meter cycles. |
    | **Ciclos antes de planificar** | How many cycles before the trigger is met the planned job is generated. Equivalent to Días antes de planificación in Dates. |

    ??? example "Ciclos antes de planificar"
        With 2,000 cycles in this field and a review due at 30,000 cycles, the review job for the 30,000 cycles is generated starting at 28,000 cycles.

    !!! warning "Reading required"
        A reading that exceeds 28,000 cycles must be recorded in the system on the meter of the asset in question.

=== "Dual"

    ![](../../docs_assets/images/CEX3LMyBQ6BfCnrz_UzvRsHVDYfPYCAWCw.png)

    A DUAL trigger combines the data of a DATE trigger and a COUNTER trigger. The review calculation evaluates both and generates the review when either one is met, advancing both to the next calculation cycle.

    ??? example "Dual trigger example"
        A DUAL trigger is met every month or every 500 hours. It is 08/30/2024, one month has passed since the last review (07/30/2024), and the hour meter reads 300 hours: it triggers by the monthly frequency. In the current intervention planning, you set the current values for date (08/30/24) and meter (500 hours). The system is then ready to generate the new review on 09/30/24 or at 1000 hours, whichever comes first.

=== "Gauge"

    ![](../../docs_assets/images/ua9xhKw-i3N2Vl-FRzbmxLi5Ny4pfzOq1A.png)

    Similar to the counter type but simplified: you select the non-cumulative meter type (gauge) and define the valid range.

    - **Tipo de Medidor**: type of gauge that controls the trigger. An asset can have several gauges of different types. To generate reviews on an asset, it must have the trigger's meter type enabled.
    - **Valor mínimo válido** | **Valor máximo válido**: range of valid measurements. If a gauge reading outside this range enters the system, the trigger runs.

=== "Event"

    ![](../../docs_assets/images/D1OIb6_ytdOcdxZYz503eRYbRoTbnYBcVg.png)

    Select an event from the list of available events. The event already includes the logic to run at the moment it defines.

## Create linked interventions

An MP intervention can launch work orders linked to the main order, usually for work before or after it. For example, an ITV (vehicle inspection) intervention may require a prior PRE-ITV work order.

### Register a linked intervention

1. Open the Peticiones vinculadas tab of the main intervention in the maintenance plan.

    ![](../../docs_assets/images/-nxcBHwNu8AEw87kLDoGC7e9RSTE5RCKKg.png)

2. Add the linked intervention and specify:
    - An intervention belonging to the asset type in question.
    - The number of days of difference from the main order and whether they fall before or after its date.
    - Whether to keep them together: if you change the date of the main order, the linked orders change their date, keeping the same difference in days.

    ![](../../docs_assets/images/qVcYFeg7-Jl6llHwziyqMsB28pZfrqcaqA.png)

The review calculation generates the planned job only for the main intervention. The WOs of the linked interventions are generated when you generate the WO of the main intervention.

### See the result in the orders

??? example "Step-by-step process"
    1. When reviews are calculated, the planned job is generated (in this example, configured not to generate the WO automatically):

        ![](../../docs_assets/images/M_NLyK6ovcEeuGZIHCq2aKy7in6EAr_3QQ.png)

    2. When you generate the WO from the planned job, the same planned job now has 2 work orders:

        ![](../../docs_assets/images/Sn85QNN3vbAZLtZDHMUhUkw4ac-pyvX3_w.png)

    3. The main order shows its associated orders, generated with the difference in days specified in the plan:

        ![](../../docs_assets/images/0qelhzXJbFvDREhBH21ZtsHgZWasX8X38A.png)

### Keep orders together

From the linked requests you can see whether "Mantener juntas" is enabled. Click the icon to change it (in color it is active, in gray it is disabled):

![](../../docs_assets/images/74xJ2YHYYslLpwtm3D0aLFl_aQu2EqeuiQ.png)

- With "Mantener juntas" enabled, changing the date of the main order changes the date of the linked order, preserving the difference in days.
- Changing the date of the dependent order never changes the date of the main order.

### Identify main and dependent orders

When you open the linked order, it shows that it is linked to a main order. Click that line to open it:

![](../../docs_assets/images/NFFD-0XmuKtZIuWR2IIZMl86_i4uB0pVmQ.png)

In the request list, a green icon with an up arrow marks a main order with dependent orders, and a yellow icon with a down arrow marks a dependent order:

![](../../docs_assets/images/Qjsk6hTscoZM0DrCkLWmMPKrMu_YA93Ahw.png)

## Assign maintenance plans to assets

An asset's first preventive review takes the asset's commissioning date as its initial date. You can modify it on the Asset edit page.

### Assign a plan from the asset record

1. Open the Asset record and assign it one or several maintenance plans.

    ![](../../docs_assets/images/ZaruIj57BcobGGD5wEAQNZWbU4bGPI0rYw.png)

2. Specify the date from which the plan becomes active:

    ![](../../docs_assets/images/oJdFHPbV-4r0ASpgPZyn41IrP8mZp4fTqg.png)

3. (Optional) Set schedules for any intervention in the plan:

    ![](../../docs_assets/images/XZuiYL6erOxM2h9gEaCguY1Dk8bbJMZ34Q.png)

    When the WOs for those interventions are generated, their start and end times are set based on these schedules.

4. (Optional) Specify the resource planning function. Resources that meet the function on the date the WO is generated are assigned:

    ![](../../docs_assets/images/udy4BS9oWIT2yzlpb3ZT4fveQHrGrLTa6w.png)

### Assign plans in bulk

1. In the asset list, select the assets to assign the plan to.
2. Run the `Asignar Plan de Mantenimiento` process.

    ![](../../docs_assets/images/H1xOmrKDcdjc7FknHoIB6waIRQpMgQKx0Q.png)
