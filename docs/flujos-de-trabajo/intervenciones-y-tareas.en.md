# Interventions and Tasks

## Intervention

To be used, interventions must be included in maintenance plans.

Interventions are defined as linked to an asset type. You can mark interventions as catalog interventions, which determines the interventions that can be selected in the maintenance plans of the item type linked to the intervention.

Basically, catalog interventions are those you want to reuse across several maintenance plans or that can be selected when planning a job. Non-catalog interventions are those you create for a specific maintenance plan and do not want to be shown for selection outside the scope of that maintenance plan.

A series of tasks and triggers can be linked to interventions when you link them to a maintenance plan.

When manually creating planned jobs on an asset, you can select one of the interventions linked to the asset's maintenance plans.

When you add the interventions that will make up the plan from a maintenance plan, you have 3 options:

- **Nueva**: opens the intervention creation form. You are given the option to create the intervention as a catalog intervention or not.
- **Catálogo**: shows the list of catalog interventions linked to the maintenance plan's asset type, and you can select one or several. This links these catalog interventions to the maintenance plan.
- **Importar/Clonar**: you select one or several interventions from the catalog and a *copy is made* of them, marking them as non-catalog and assigning these interventions to the maintenance plan.

## Tasks

Tasks reflect the different operations or jobs that technicians must perform during the execution of a work order.

When you define a task, you can link the following objects to it:

**Inputs**: these are the possible requests for information that you want technicians to report when performing the task. The following types are available:

| Type | Description |
|---|---|
| **Auditoría** | The user is asked to select one option from {Compliant, Non-compliant, Not applicable}. |
| **Contadores** | The user is asked to enter the reading value of the meter or meters assigned to the asset. |
| **Firma** | The user is asked to sign on the device. |
| **Foto** | The user is asked to take a photo with the device. |
| **Rango de Valores** | The user is asked for a rating from 1 to 5. |

**Materials/Components**: you specify the list of materials used by default in the task. This is to allow forecasting of material needs.

You can also relate the task to other objects, either to automate behavior or simply to link them to those objects:

- **Áreas**: if you assign the task to one or more areas, whenever a Work Order is generated for that area, this task is automatically included.
- **Tipos de Activo**: this is the way to indicate that this task is used in Work Orders that contain assets of this asset type. This way, when you open the catalog of available tasks from the work order to assign tasks to the order, you will only see the catalog tasks linked to the asset types of that order.
    - **Establecer Tarea option**: if you select this option, you are indicating that you want to assign this task whenever you create a request for an asset of this type.
- **Funciones**: here you can specify the functions that you want to be planned in the requests that receive these tasks, as long as they fall within the resource function assignment prioritization (see [How is automatic resource assignment prioritized in a request?](#how-is-automatic-resource-assignment-prioritized-in-a-request)).

You can include tasks in the application's task catalog, which allows them to be reused when designing maintenance plan interventions or when inserting them into a work order.

### Where are tasks assigned?

1. **From an intervention**: when defining the interventions of maintenance plans or planned jobs, you can include tasks to be performed in that intervention.
2. **From a request**: as we have seen, there are ways to automate task assignment when creating a request. You can also go to the request's tasks module and manually select tasks from the task catalog linked to the request's asset types.

In both cases, you can set the "Mostrar tareas de Tipos de Activo Padres" parameter to True to display, in addition to the tasks linked to the asset type specified in the intervention or request, those linked to all parent asset types of that asset type. In the specific case of the Request, the asset types are those derived from the assets linked to the request.

### Where are tasks performed?

1. **From the technicians app**: if the work order has associated tasks, they appear in the app so they can be managed. A work order cannot be finished until all tasks associated with the order have been marked as handled.
2. **From a request**: although tasks are usually managed from the technicians app, you can also manage tasks in the different Actions of requests.

### How is automatic resource assignment prioritized in a request?

!!! note "Note"
    This feature only applies when tasks are assigned through the processes that generate requests from planned jobs. If a task is assigned manually from the request, it does not apply and it is understood that it will also be planned manually.

There are 3 mutually exclusive priority levels for automatically assigning resources when creating a request. When the highest-priority level returns a resource, the following priorities are not run.

**Priorities in order of application**

1. If a function has been defined in the schedule setting of an asset's maintenance plan assignment.
2. If functions have been defined on the tasks (and Establecer Tarea has been set to True in the assignment) and these tasks have been assigned to the request. The planned time is based on the sum of minutes in the *Tiempo Estimado* field of the tasks.
3. If the assignment function field has been defined on the asset types. In that case, resources are assigned according to the asset types of the assets linked to the request.

When resources are assigned to the request, the planned time is set based on the following priority:

1. If there is a schedule setting on the maintenance plan intervention linked to the asset, this schedule is applied (regardless of whether a function has also been assigned; if no function has been assigned, this schedule is respected for the resources calculated under other priorities, see the previous paragraph). If not:
2. The parameterization established for these cases is applied:
    - **Planificación de Recursos Horarios por defecto**: indicates the start time.
    - **Minutos promedio de intervención por defecto**: indicates the minutes to apply from the start time to obtain the end time.
