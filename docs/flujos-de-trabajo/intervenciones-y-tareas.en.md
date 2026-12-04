# Interventions and Tasks

Interventions define what work is done on an asset, and tasks detail what the technician must do in each work order. Use this page to decide how to define them and where to assign them.

## Interventions

An intervention can only be used if it is included in a maintenance plan. It is defined as linked to an asset type.

- **Catalog intervention**: can be reused across several maintenance plans or selected when planning a job. It is only offered in the maintenance plans of the linked asset type.
- **Non-catalog intervention**: created for a specific maintenance plan and not shown for selection outside that plan.
- **Tasks and triggers**: linked to the intervention when you assign it to a maintenance plan.
- **Manual planned jobs**: when you create them on an asset, you can select one of the interventions linked to the asset's maintenance plans.

### Add interventions to a plan

When you add interventions from a maintenance plan, you have 3 options:

| Option | What it does |
|---|---|
| **Nueva** | Opens the intervention creation form. You can create it as a catalog intervention or not. |
| **Catálogo** | Shows the catalog interventions linked to the plan's asset type. Select one or several to link them to the plan. |
| **Importar/Clonar** | Select one or several catalog interventions. A *copy is made*, marked as non-catalog, and assigned to the plan. |

## Tasks

Tasks are the operations technicians must perform when executing a work order. You can link the objects described in the following sections to each task.

### Inputs

These are the requests for information the technician must report when performing the task.

| Type | Description |
|---|---|
| **Auditoría** | The user is asked to select one option from {Compliant, Non-compliant, Not applicable}. |
| **Contadores** | The user is asked to enter the reading value of the meter or meters assigned to the asset. |
| **Firma** | The user is asked to sign on the device. |
| **Foto** | The user is asked to take a photo with the device. |
| **Rango de Valores** | The user is asked for a rating from 1 to 5. |

### Materials and components

Specify the list of materials used by default in the task, to forecast material needs.

### Other linkable objects

You can relate the task to other objects, either to automate behavior or simply to link it:

- **Áreas**: if you assign the task to one or more areas, it is automatically included in every Work Order generated for that area.
- **Tipos de Activo**: indicates that the task is used in Work Orders with assets of this asset type. When you open the task catalog from an order, you only see the catalog tasks linked to the asset types of that order.
    - **Establecer Tarea**: if selected, the task is assigned whenever you create a request for an asset of this type.
- **Funciones**: functions to be planned in the requests that receive these tasks, as long as they fall within the resource function assignment prioritization (see [How is automatic resource assignment prioritized in a request?](#how-is-automatic-resource-assignment-prioritized-in-a-request)).

If you include tasks in the task catalog, you can reuse them when designing maintenance plan interventions or when inserting them into a work order.

### Where are tasks assigned?

1. **From an intervention**: when defining the interventions of maintenance plans or planned jobs, you can include the tasks to be performed.
2. **From a request**: assignment can be automated when the request is created. You can also go to the request's tasks module and manually select tasks from the catalog linked to the request's asset types.

In both cases, you can set the "Mostrar tareas de Tipos de Activo Padres" parameter to True. This shows, in addition to the tasks linked to the asset type of the intervention or request, those linked to all its parent asset types. In a request, the asset types are those derived from the assets linked to it.

### Where are tasks performed?

1. **From the technicians app**: tasks associated with the work order appear in the app so they can be managed. A work order cannot be finished until all its tasks have been marked as handled.
2. **From a request**: the technicians app is the usual route, but you can also manage tasks in the different Actions of requests.

### How is automatic resource assignment prioritized in a request?

!!! note "Note"
    This feature only applies when tasks are assigned through the processes that generate requests from planned jobs. If you assign a task manually from the request, it does not apply and planning will also be manual.

There are 3 mutually exclusive priority levels. When the highest-priority level returns a resource, the following ones are not run.

**Resource assignment priorities, in order of application**

1. A function has been defined in the schedule setting of an asset's maintenance plan assignment.
2. Functions have been defined on the tasks (with Establecer Tarea set to True in the assignment) and those tasks have been assigned to the request. The planned time is the sum of minutes in the *Tiempo Estimado* field of the tasks.
3. The assignment function field has been defined on the asset types. Resources are assigned according to the asset types of the assets linked to the request.

**Priorities for setting the planned time**

When resources are assigned to the request, the planned time is set as follows:

1. If there is a schedule setting on the maintenance plan intervention linked to the asset, that schedule is applied. It applies whether or not a function was assigned; without a function, the schedule is respected for the resources calculated under the other priorities.
2. Otherwise, the default parameterization is applied:
    - **Planificación de Recursos Horarios por defecto**: indicates the start time.
    - **Minutos promedio de intervención por defecto**: indicates the minutes added to the start time to obtain the end time.
