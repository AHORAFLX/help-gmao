# Intervenciones y Tareas

Las intervenciones definen qué trabajo se hace sobre un activo y las tareas detallan qué debe hacer el técnico en cada orden de trabajo. Consulta esta página para decidir cómo definirlas y dónde asignarlas.

## Intervenciones

Una intervención solo se puede usar si está incluida en un plan de mantenimiento. Se define vinculada a un tipo de activo.

- **Intervención de catálogo**: se puede reutilizar en varios planes de mantenimiento o seleccionar al planificar un trabajo. Solo se ofrece en los planes de mantenimiento del tipo de activo vinculado.
- **Intervención fuera de catálogo**: se crea para un plan de mantenimiento concreto y no se muestra para seleccionarla fuera de ese plan.
- **Tareas y disparadores**: se vinculan a la intervención al asignarla a un plan de mantenimiento.
- **Trabajos planificados manuales**: al crearlos sobre un activo, puedes elegir una de las intervenciones vinculadas a los planes de mantenimiento del activo.

### Añadir intervenciones a un plan

Al dar de alta las intervenciones desde un plan de mantenimiento tienes 3 opciones:

| Opción | Qué hace |
|---|---|
| **Nueva** | Abre el formulario de alta de intervención. Puedes crearla como intervención de catálogo o no. |
| **Catálogo** | Muestra las intervenciones de catálogo vinculadas al tipo de activo del plan. Selecciona una o varias para vincularlas al plan. |
| **Importar/Clonar** | Selecciona una o varias intervenciones del catálogo. Se *realiza una copia* marcada como no catálogo y se asigna al plan. |

## Tareas

Las tareas son las operaciones que los técnicos deben realizar al ejecutar una orden de trabajo. Puedes vincular a cada tarea los objetos de las secciones siguientes.

### Entradas (inputs)

Son las solicitudes de información que el técnico debe reportar al realizar la tarea.

| Tipo | Descripción |
|---|---|
| **Auditoría** | Se solicitará seleccionar una opción entre {Conforme, No Conforme, No Aplica}. |
| **Contadores** | Se solicitará que se introduzca el valor de la lectura del contador o contadores asignados al activo. |
| **Firma** | Se solicitará firmar en el dispositivo. |
| **Foto** | Se solicitará realizar una foto con el dispositivo. |
| **Rango de Valores** | Se solicitará una valoración de 1 a 5. |

### Materiales y componentes

Indica la lista de materiales que se utilizan por defecto en la tarea, para poder prever las necesidades de materiales.

### Otros objetos vinculables

Puedes relacionar la tarea con otros objetos para automatizar o simplemente vincularla:

- **Áreas**: si asignas la tarea a una o varias áreas, se incluye automáticamente en toda orden de trabajo que se genere sobre esa área.
- **Tipos de Activo**: indica que la tarea se usa en órdenes de trabajo con activos de ese tipo. Al abrir el catálogo de tareas desde una orden, solo verás las tareas de catálogo vinculadas a los tipos de activo de esa orden.
    - **Establecer Tarea**: si lo marcas, la tarea se asigna siempre que se realice una petición sobre un activo de este tipo.
- **Funciones**: funciones que se planifican en las peticiones que reciban estas tareas, siempre que entren en la priorización de asignación de funciones de recursos (ver [¿Cómo se prioriza la asignación automática de recursos en una petición?](#como-se-prioriza-la-asignacion-automatica-de-recursos-en-una-peticion)).

Si incluyes las tareas en el catálogo de tareas, podrás reutilizarlas al diseñar intervenciones de plan de mantenimiento o al insertarlas en una orden de trabajo.

### ¿Dónde se asignan las tareas?

1. **Desde una intervención**: al definir las intervenciones de los planes de mantenimiento o de los trabajos planificados, puedes incluir las tareas a realizar.
2. **Desde una petición**: la asignación puede automatizarse al crear la petición. También puedes ir al módulo de tareas de la petición y seleccionar manualmente tareas del catálogo vinculadas a los tipos de activo de la petición.

En ambos casos puedes poner el parámetro "Mostrar tareas de Tipos de Activo Padres" a Verdadero. Así se muestran, además de las tareas del tipo de activo de la intervención o de la petición, las de todos sus tipos de activo padre. En una petición, los tipos de activo son los derivados de los activos vinculados a ella.

### ¿Dónde se realizan las tareas?

1. **Desde la app de técnicos**: las tareas asociadas a la orden de trabajo aparecen en la app para gestionarlas. No se puede finalizar una orden sin haber dado por gestionadas todas sus tareas.
2. **Desde una petición**: lo habitual es usar la app de técnicos, pero también puedes gestionar las tareas en las distintas Acciones de las peticiones.

### ¿Cómo se prioriza la asignación automática de recursos en una petición?

!!! note "Nota"
    Esta funcionalidad solo se aplica cuando las tareas se asignan mediante los procesos de generación de peticiones a partir de trabajos planificados. Si asignas una tarea manualmente desde la petición, no se aplica y la planificación también será manual.

Hay 3 niveles de prioridad excluyentes. Cuando el más prioritario devuelve un recurso, los siguientes no se ejecutan.

**Prioridades de asignación de recursos, por orden de aplicación**

1. Se ha definido una función en la fijación de horarios de la asignación de plan de mantenimiento de un activo.
2. Se han definido funciones en las tareas (con Establecer Tarea a True en la asignación) y esas tareas se han asignado a la petición. El tiempo planificado es la suma de minutos del campo *Tiempo Estimado* de las tareas.
3. Se ha definido el campo función de asignación en los tipos de activo. Los recursos se asignan según los tipos de activo de los activos vinculados a la petición.

**Prioridades para fijar la hora planificada**

Al asignar los recursos a la petición, la hora planificada se fija así:

1. Si existe una fijación de horario en la intervención de plan de mantenimiento vinculado al activo, se aplica ese horario. Se aplica tanto si se ha asignado función como si no; sin función, el horario se respeta en los recursos calculados por las otras prioridades.
2. Si no existe, se aplica la parametrización por defecto:
    - **Planificación de Recursos Horarios por defecto**: indica la hora de inicio.
    - **Minutos promedio de intervención por defecto**: indica los minutos a sumar a la hora de inicio para obtener la hora de fin.
