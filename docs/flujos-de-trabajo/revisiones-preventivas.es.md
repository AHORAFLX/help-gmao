# Revisiones preventivas

El cálculo de revisiones (CR) genera las órdenes de trabajo de los planes de mantenimiento preventivo de los activos. Consulte esta página para ejecutar el cálculo y entender cuándo y por qué se genera cada revisión. La definición de los planes está en [Planes de Mantenimiento](planes-de-mantenimiento.md).

!!! note "Qué es una Revisión"
    Una Revisión es el Trabajo Planificado de una intervención de un plan de mantenimiento asignado a un Activo.

!!! warning "Requisito previo"
    Solo se calculan las revisiones de activos en estado Activo. El proceso no gestiona activos en estado Bloqueado o Baja.

## Ejecutar el cálculo manualmente

Lance el cálculo desde los procesos disponibles en el planificador de activos:

![](../../docs_assets/images/39rKKzU9nvjLQVf1fJyIM9Xgz5HyqTELEg.png)

| Proceso | Qué solicita | Qué hace |
|---|---|---|
| **Calcular por fecha** | Una *fecha de cálculo*. | Ejecuta el cálculo con esa fecha. |
| **Calcular al Periodo** | Fecha de inicio y fecha de fin. | Ejecuta el cálculo para cada fecha del periodo, una tras otra en orden creciente. |

## Excluir días de la semana

Puede excluir días de la semana. Si la fecha de planificación de una revisión cae en un día excluido, se usa el siguiente día habilitado.

??? example "Ejemplo: excluir sábado y domingo"
    ![](../../docs_assets/images/lCVpCwNyTtL4oru74hwBNt9C-T-3-0mTUw.png)

## Fecha de cálculo

La fecha de cálculo es la que indica al ejecutar el proceso. Es la fecha a partir de la cual se obtiene la siguiente revisión de cada activo, para que nunca se planifiquen trabajos en el pasado.

- **Uso habitual**: calcular a fecha actual y de forma periódica.
- **Revisiones atrasadas**: si lleva tiempo sin calcular, las revisiones pendientes se generan a la fecha de cálculo, no en el pasado.
- **Disparadores**: la fecha de cálculo decide cuándo se activa el disparador de cada intervención del plan. Al activarse, se generan las revisiones en las fechas que marca la configuración del plan.

### Ejemplo con frecuencia semanal

En el diagrama, hoy es la fecha actual y el cálculo se ejecuta con fecha de cálculo del día siguiente. El proceso recorre los planes de mantenimiento y comprueba si esa fecha activa algún disparador.

![](../../docs_assets/images/E6jl5gnS6ctafj0tPbRicUV84c1zcSZqgw.png)

Para la revisión del diagrama, la lógica es:

1. La frecuencia es semanal y la revisión anterior (OT2) se realizó el viernes pasado.
2. La siguiente revisión, OT3, toca el viernes siguiente a OT2.
3. Hay que decidir si se genera OT3 ya o se espera.
4. Los *días antes de planificación* del disparador son 2. OT3 se genera cuando la fecha de cálculo sea, como mínimo, 2 días antes de su fecha.
5. Cuando la fecha de cálculo llega o supera el miércoles anterior al viernes previsto, OT3 se genera.

## Cálculo de revisiones tipo FECHA

El cálculo por fecha toma la última fecha de la intervención y le aplica la frecuencia definida. El resultado es la fecha del siguiente trabajo planificado o revisión.

![](../../docs_assets/images/qIeO5lZa_Brr-Aj0T5jy6wPO6fEIOJCIrw.png)

!!! warning "Fecha de puesta en marcha"
    Si una intervención aún no tiene revisiones registradas, el cálculo parte de la fecha de puesta en marcha del activo. Si no completa ese campo, nunca se iniciarán los cálculos de revisiones de ese activo.

## Cálculo de revisiones tipo CONTADOR

El cálculo por contador usa las lecturas registradas en los contadores del activo y el uso promedio definido en cada uno.

### Datos del contador

Los contadores asignados se ven al editar un Activo.

![](../../docs_assets/images/9KWDe5Czfpypc71P2LvHCDxkNYC7Kp_g3A.png)

| Campo | Descripción |
|---|---|
| **Contador** | El tipo de contador. En función del tipo se sabe si es acumulativo o no. |
| **Valor** | Ciclos indicados en la última lectura realizada del contador del activo. |
| **Fecha** | Fecha en que se registró la última lectura realizada del contador del activo. |
| **Valor de Partida** | Valor del contador desde el que se tiene en cuenta para el cálculo de revisiones. Por ejemplo, si define un disparador de revisión cada 10.000 Km y compra un vehículo con 50.000 Km, el valor de partida será 50.000, ya que las revisiones de 0 a 50.000 km no se quieren generar. |
| **Promedio Diario Estimado (Uso)** | N.º de horas que se configura como ciclos diarios estimados del contador. Si es 0, el cálculo siempre actúa sobre el Valor indicado en el contador. Si es mayor que 0, el proceso estima el valor del contador a la fecha de cálculo con la fórmula siguiente. |

Valor (Estimado) = Valor + ((Diferencia de días entre Fecha y Fecha Calculo) x Uso Promedio)

### Ejemplo de cálculo

Activo con contador de Kilómetros, 500 Km de uso diario estimado y última lectura de 47.000 Km el 1/Feb. Su plan de mantenimiento es el siguiente:

![](../../docs_assets/images/X_Smkc-2NKs9_3XVVMGiqjvQEyekcK5ZRA.png)

El diagrama muestra la lógica del cálculo:

![](../../docs_assets/images/gnKh_KiLCrS6iQKXeY_mfSQArQbyK9fEpQ.png)

1. Para generar una revisión, debe activarse su disparador. Para ello se comprueba que la última lectura está dentro del rango de activación o lo supera.
2. Si se activa, se calcula el día de planificación:
    - **Con uso promedio diario**: se proyecta desde la fecha de la última lectura hasta cumplir los kilómetros de la intervención del PM (aquí, 50.000).
    - **Sin uso diario estimado**: no hay rango previo de activación y se espera a una lectura de 50.000 o superior.
3. Se compara la fecha proyectada con la fecha de cálculo:
    - **Posterior a la fecha de cálculo**: la revisión se genera en la fecha proyectada.
    - **Anterior a la fecha de cálculo**: la revisión se genera el día siguiente a la fecha de cálculo, para planificar siempre a futuro.

![](../../docs_assets/images/AaSqNZI4hz25BOeBOLd27SUBvY7O7djEPA.png)

## Cálculo de revisiones tipo MEDIDOR

El proceso de cálculo no realiza ninguna acción con este tipo.

Las revisiones MEDIDOR se generan al introducir lecturas fuera de rango en los contadores no acumulativos de los activos. Si la lectura está fuera de rango y alguna intervención del activo tiene un disparador que monitoriza ese evento, se genera la revisión correspondiente.

## Cálculo de revisiones tipo EVENTOS

El sistema tiene un registro de Eventos que debe completarse para cualquier Evento que se dé de alta.

En cada ejecución, el proceso recorre el registro de Eventos de Planes de Mantenimiento y comprueba si las intervenciones de los activos correspondientes tienen disparadores vinculados a esos eventos. Si los hay, genera las revisiones correspondientes.

Todos los eventos se marcan como gestionados en cada ejecución, hayan generado o no revisiones.
