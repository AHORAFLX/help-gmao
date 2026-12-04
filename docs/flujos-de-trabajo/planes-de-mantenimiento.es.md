# Planes de mantenimiento

Un plan de mantenimiento (PM) define el mantenimiento preventivo de un activo: qué intervenciones hay que hacer y cada cuánto. Lo necesitas para que el cálculo de revisiones genere trabajos preventivos.

- **Intervención de PM**: cada actuación que se realiza sobre el activo a lo largo de su ciclo de vida.
- **Disparador**: configuración de recurrencia de cada intervención dentro del PM. Indica cuándo debe crear el cálculo de revisiones un trabajo de revisión preventiva.

## Crear un plan de mantenimiento

Rellena los campos del formulario de alta:

![](../../docs_assets/images/DLCgT5TOsc3LFyNuPPhQ5Ntg_JMzwe_QmA.png)

| Campo | Descripción |
|---|---|
| **Descripción** | Nombre del plan de mantenimiento. |
| **Fecha** | Fecha de creación del plan. |
| **Tipo de Activo** | (No obligatorio) Vincula el PM a un tipo de activo. Al añadir intervenciones, solo se muestran las de ese tipo. |
| **Deshabilitado** | Un plan deshabilitado deja de tenerse en cuenta en el cálculo de revisiones preventivas. |
| **Observaciones** | (No obligatorio) Comentarios informativos. |

## Asignar intervenciones al plan

Para más información sobre intervenciones y tareas, consulta [Intervenciones y Tareas](intervenciones-y-tareas.md).

Añade las intervenciones desde la pestaña de intervenciones del PM:

![](../../docs_assets/images/5NUrmtiU9GaBet7A9JV8uBGIrq2CpskBxw.png)

Hay 3 formas de asignarlas:

| Opción | Qué hace | Efecto de modificar la intervención en el catálogo |
|---|---|---|
| **Catálogo** | Muestra las intervenciones del catálogo (solo las del tipo de activo si el PM tiene uno) y vincula la propia intervención. | Se modifica en todos los PM donde se asignó así. |
| **Importar/Clonar** | Hace una copia de la intervención del catálogo y vincula la copia. | No afecta al PM. |
| **Nuevo** | Crea la intervención en ese momento y la deja vinculada. | No aplica. |

## Configurar tareas y disparadores

Al abrir la configuración de una intervención del PM verás dos pestañas: *Disparadores* y *Tareas*.

### Tareas de la intervención

Si vinculas la intervención con **Catálogo** o **Importar/Clonar** y esta tiene tareas definidas, se importan a la intervención del PM. Si no tiene tareas, créalas o asígnalas manualmente.

![](../../docs_assets/images/0iErq6TZfbV1AXTp1QXTEbMnFyuYoA0VmA.png)

Para añadir tareas manualmente hay 3 opciones:

| Opción | Qué hace | Efecto de modificar la tarea en el catálogo |
|---|---|---|
| **Catálogo** | Muestra las tareas del catálogo y vincula la propia tarea. | Se modifica en todas las intervenciones de PM donde se asignó así. |
| **Importar/Clonar** | Hace una copia de la tarea del catálogo y vincula la copia. | No afecta a la intervención. |
| **Nuevo** | Crea la tarea en ese momento y la deja vinculada a la intervención de PM. | No aplica. |

Desde la misma pantalla puedes crear, eliminar o modificar los inputs asociados a las tareas. Las tareas se trasladan a las OT generadas a partir de la intervención de PM.

### Campos comunes de los disparadores

En los disparadores indicas la información que el cálculo de revisiones necesita para saber cuándo crear trabajos de revisión a partir de cada intervención. Todos comparten estos campos:

![](../../docs_assets/images/SOCZNuc-W7_OAKSq21krHvFFc2vpOhSRnw.png)

| Campo | Descripción |
|---|---|
| **Tipo de disparador** | Define cómo se dispara la revisión (ver tipos más abajo). |
| **Fecha Activación** | Fecha desde la que el disparador entra en vigor y puede generar trabajos de revisiones preventivas. |
| **Petición automática** | El cálculo de revisiones crea trabajos planificados, a partir de los cuales el usuario genera OT (peticiones de orden de trabajo). Si activas esta opción, la OT vinculada se crea a la vez que el trabajo planificado. |
| **Aceptar al crear** | (Visible si Petición automática está activada). La OT se crea en estado Aceptado. Si no se activa, se crea en estado Generado. |
| **Deshabilitado** | Deja el disparador inactivo: no se tiene en cuenta en el cálculo de revisiones. |

Tipos de disparador:

| Tipo | Descripción |
|---|---|
| **Fechas** | Mide el tiempo transcurrido. |
| **Contador** | Mide la acumulación de ciclos de un contador de tipo acumulativo. |
| **Medidor** | Se ejecuta cuando la lectura de un contador no acumulativo queda fuera del rango permitido. |
| **Eventos** | Se ejecuta cuando se manifiesta un evento del sistema. Los eventos deben definirse previamente. |

### Configurar cada tipo de disparador

=== "Fecha"

    ![](../../docs_assets/images/ulxVCaz8k-G0WKoY91XN7LjEz5i_8rpTaw.png)

    | Campo | Descripción |
    |---|---|
    | **Frecuencia** | Unidad de tiempo en la que se cuenta. Opciones: Día, Semana, Mes, Año, Lunes, Martes, Miércoles, Jueves, Viernes, Sábado, Domingo. |
    | **Número de frecuencia** | Cada cuántas unidades de frecuencia se ejecuta el disparador. |
    | **Días antes de la planificación** | Con cuántos días de antelación se genera el trabajo planificado de revisión. Define cuánto tiempo antes son visibles en el sistema los trabajos a planificar. |
    | **Planificación fija** | Indica si los ciclos son fijos o dependen de la revisión anterior. |
    | **Ilimitado** | Si lo activas, el disparador se ejecuta durante toda la vida del activo, o mientras esté activo. Si no, indica cuántas veces se ejecuta; al alcanzar ese número ya no se dispara. |

    ??? example "Días antes de la planificación"
        Disparador semanal (frecuencia: semanal, nº frecuencia: 1) con Días antes de planificación = 2. Si la siguiente revisión es el 26/02, el trabajo de revisión del 26/02 se genera a partir del 24/02.

    ??? example "Planificación fija"
        Una revisión anual se hace habitualmente en febrero, pero un año se realiza en marzo. Al año siguiente se realizará en febrero si activas Planificación fija, o en marzo si no la activas.

    Por defecto, todos los meses están activos. Desmarca los meses en los que no quieras generar revisiones: si una revisión cae en un mes desmarcado, se genera en el siguiente mes habilitado.

    ![](../../docs_assets/images/p26SjZp1tr_97ivXQFOSVHo5QS7wm9wumw.png)

=== "Contador"

    ![](../../docs_assets/images/aaYcjSWu6ybLF0PRmFx4zH3_9tg4h914IA.png)

    | Campo | Descripción |
    |---|---|
    | **Tipo de Contador** | Tipo de contador que controla el disparador. Un activo puede tener varios contadores de distinto tipo. Para generar revisiones sobre un activo, este debe tener habilitado el tipo de contador del disparador. |
    | **Para cada** | Número de ciclos entre una revisión y la siguiente. |
    | **Hasta** | Si lo dejas vacío, se genera durante todo el ciclo del activo. Indica un número para limitarlo. |
    | **Planificación Fija** | Indica si los ciclos son fijos o dependen de la revisión anterior. Igual que en Fechas, pero en función de los ciclos del contador. |
    | **Ciclos antes de planificar** | Cuántos ciclos antes de que se cumpla el disparador se genera el trabajo planificado. Equivale a Días antes de planificación en Fechas. |

    ??? example "Ciclos antes de planificar"
        Con 2.000 ciclos en este campo y una revisión prevista a los 30.000 ciclos, el trabajo de revisión de los 30.000 ciclos se genera a partir de los 28.000 ciclos.

    !!! warning "Lectura necesaria"
        Debe registrarse en el sistema una lectura que supere los 28.000 ciclos en el contador del activo en cuestión.

=== "Dual"

    ![](../../docs_assets/images/CEX3LMyBQ6BfCnrz_UzvRsHVDYfPYCAWCw.png)

    Un disparador DUAL combina los datos de un disparador FECHA y de uno CONTADOR. El cálculo de revisiones evalúa ambos y genera la revisión cuando se cumple uno de los dos, haciendo avanzar ambos al siguiente ciclo de cálculo.

    ??? example "Ejemplo de disparador dual"
        Un disparador DUAL se cumple cada mes o cada 500 horas. Estamos a 30/08/2024, ha pasado un mes desde la última revisión (30/07/2024) y el contador de horas marca 300 horas: se dispara por la frecuencia mensual. En la planificación de la intervención actual se establecen los valores actuales de fecha (30/08/24) y de contador (500 horas). Así, el sistema genera la nueva revisión el 30/09/24 o a las 1000 horas, lo que ocurra primero.

=== "Medidor"

    ![](../../docs_assets/images/ua9xhKw-i3N2Vl-FRzbmxLi5Ny4pfzOq1A.png)

    Similar al de tipo contador, pero simplificado: seleccionas el tipo de contador no acumulativo (medidor) y defines el rango válido.

    - **Tipo de Medidor**: tipo de medidor que controla el disparador. Un activo puede tener varios medidores de distinto tipo. Para generar revisiones sobre un activo, este debe tener habilitado el tipo de contador del disparador.
    - **Valor mínimo válido** | **Valor máximo válido**: rango de mediciones válidas. Si entra en el sistema una lectura fuera de este rango, se ejecuta el disparador.

=== "Evento"

    ![](../../docs_assets/images/D1OIb6_ytdOcdxZYz503eRYbRoTbnYBcVg.png)

    Selecciona un evento de la lista de eventos disponibles. El evento ya incluye la lógica para ejecutarse en el momento que defina.

## Crear intervenciones vinculadas

Una intervención de PM puede lanzar órdenes de trabajo vinculadas a la orden principal, normalmente para trabajos anteriores o posteriores. Por ejemplo, una intervención de ITV puede requerir una OT previa de PRE-ITV.

### Registrar una intervención vinculada

1. Abre la pestaña Peticiones vinculadas de la intervención principal del plan de mantenimiento.

    ![](../../docs_assets/images/-nxcBHwNu8AEw87kLDoGC7e9RSTE5RCKKg.png)

2. Añade la intervención vinculada e indica:
    - Una intervención perteneciente al tipo de activo en cuestión.
    - Los días de diferencia con la orden principal y si son antes o después de su fecha.
    - Si quieres mantenerlas juntas: si cambias la fecha de la orden principal, las vinculadas cambian de fecha manteniendo la misma diferencia de días.

    ![](../../docs_assets/images/qVcYFeg7-Jl6llHwziyqMsB28pZfrqcaqA.png)

El cálculo de revisiones genera el trabajo planificado solo de la intervención principal. Las OT de las intervenciones vinculadas se generan cuando generas la OT de la principal.

### Ver el resultado en las órdenes

??? example "Proceso paso a paso"
    1. Al calcular las revisiones se genera el trabajo planificado (en este ejemplo, configurado para no generar la OT automáticamente):

        ![](../../docs_assets/images/M_NLyK6ovcEeuGZIHCq2aKy7in6EAr_3QQ.png)

    2. Al generar la OT del trabajo planificado, el mismo trabajo tiene ahora 2 órdenes de trabajo:

        ![](../../docs_assets/images/Sn85QNN3vbAZLtZDHMUhUkw4ac-pyvX3_w.png)

    3. En la orden principal se ven sus órdenes asociadas, generadas con la diferencia de días indicada en el plan:

        ![](../../docs_assets/images/0qelhzXJbFvDREhBH21ZtsHgZWasX8X38A.png)

### Mantener juntas las órdenes

Desde las peticiones vinculadas puedes ver si "Mantener juntas" está activado. Pulsa el icono para cambiarlo (en color está activo, en gris desactivado):

![](../../docs_assets/images/74xJ2YHYYslLpwtm3D0aLFl_aQu2EqeuiQ.png)

- Con "Mantener juntas" activado, al modificar la fecha de la orden principal cambia la de la vinculada, respetando la diferencia de días.
- Modificar la fecha de la orden dependiente nunca modifica la de la principal.

### Identificar órdenes principales y dependientes

Al abrir la orden vinculada se indica que está vinculada a una orden principal. Pulsa esa línea para acceder a ella:

![](../../docs_assets/images/NFFD-0XmuKtZIuWR2IIZMl86_i4uB0pVmQ.png)

En la lista de peticiones, un icono verde con flecha hacia arriba indica una orden principal con órdenes dependientes, y uno amarillo con flecha hacia abajo indica una orden dependiente:

![](../../docs_assets/images/Qjsk6hTscoZM0DrCkLWmMPKrMu_YA93Ahw.png)

## Asignar planes de mantenimiento a activos

La primera revisión preventiva de un activo toma como fecha inicial su fecha de puesta en marcha, que puedes modificar en la página de edición del Activo.

### Asignar un plan desde la ficha del activo

1. Abre la ficha del Activo y asígnale uno o varios planes de mantenimiento.

    ![](../../docs_assets/images/ZaruIj57BcobGGD5wEAQNZWbU4bGPI0rYw.png)

2. Indica a partir de qué fecha se activa el plan:

    ![](../../docs_assets/images/oJdFHPbV-4r0ASpgPZyn41IrP8mZp4fTqg.png)

3. (Opcional) Fija horarios para cualquier intervención del plan:

    ![](../../docs_assets/images/XZuiYL6erOxM2h9gEaCguY1Dk8bbJMZ34Q.png)

    Al generar las OT de esas intervenciones, se fijan sus horas de inicio y finalización según estos horarios.

4. (Opcional) Indica la función de planificación de recursos. Se asignan los recursos que cumplen la función en la fecha de generación de la OT:

    ![](../../docs_assets/images/udy4BS9oWIT2yzlpb3ZT4fveQHrGrLTa6w.png)

### Asignar planes de forma masiva

1. En la lista de activos, marca los activos a los que asignar el plan.
2. Ejecuta el proceso `Asignar Plan de Mantenimiento`.

    ![](../../docs_assets/images/H1xOmrKDcdjc7FknHoIB6waIRQpMgQKx0Q.png)
