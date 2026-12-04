# Situación de Activos

## Situaciones disponibles

Este manual tiene como objetivo explicar la funcionalidad de gestión de situaciones de los activos o máquinas en el sistema Bruno GMAO. La correcta configuración y comprensión de las situaciones de las máquinas es esencial para un control eficiente del estado operativo de los activos, permitiendo un seguimiento claro de su disponibilidad, mantenimiento y posibles incidencias. En el sistema, las máquinas pueden encontrarse en una de las siguientes situaciones predefinidas:

| Situación | Descripción |
|---|---|
| <fh-copy>RUN</fh-copy> (En funcionamiento) | Indica que el activo está operativo y funcionando correctamente. |
| <fh-copy>STOP</fh-copy> (Parada no planificada) | Refleja una avería o detención inesperada del activo. |
| <fh-copy>MAINT</fh-copy> (En mantenimiento) | Señaliza que el activo está bajo mantenimiento programado o correctivo. |
| <fh-copy>STANDBY</fh-copy> (Parada planificada) | Representa una parada programada o prevista del activo. |

Cada situación está asociada a un color específico para facilitar su identificación visual en el sistema, optimizando la gestión y la toma de decisiones. Este manual detalla cómo utilizar y gestionar estas situaciones para garantizar un control efectivo de los activos.

## Gestión de situaciones

Podemos modificar o añadir nuevas situaciones desde `Configuración > Activos > Situaciones de Activos`.

!!! warning "Situación RUN"
    El tipo 0 (RUN) no se puede eliminar ya que es una situación utilizada por el sistema en procesos internos.

Podemos ver la situación de los activos en la lista y en el view del objeto:

![](../../docs_assets/images/5_f0PsQwEkFks5bqzeY40sFLFPmR9854DA.png)

![](../../docs_assets/images/vNuQOcyqL5QgZKclChBr5YFDVwoStEPlCg.png)

Desde el menú de procesos del activo podemos lanzar el proceso de cambio de situación manual del activo:

![](../../docs_assets/images/eVRdoppBpl5PK7i8zGHzdkaVc3zxeRSBLA.png)

![](../../docs_assets/images/0LNoi-djr1L9mj4MTWP2YSRl8vJx7riivA.png)

Cada cambio de situación del activo, ya sea manual o automático, queda reflejado en el histórico de cambios de situación del activo que podemos visualizar en el VIEW del objeto:

![](../../docs_assets/images/NfksQqV2vX4A5gu9pAPbS74aoPttQxnWQQ.png)

## Automatización de cambios de situación de los activos

Se trata de configurar el cambio de situación de los activos, según el avance de las Órdenes de Trabajo, manteniendo actualizada la situación real de los activos sin intervención manual.

### ¿Qué hace esta funcionalidad?

Cuando una Orden de Trabajo cambia de estado (por ejemplo, de Pendiente a En Proceso):

1. Identifica automáticamente las máquinas vinculadas a la orden.
2. Cambia su estado operativo según reglas preconfiguradas. Lo habitual será plantear una configuración de este tipo:
    - **Mantenimientos planificados (preventivos)**: sigue reglas de la intervención asociada.
    - **Averías o trabajos urgentes**: sigue reglas del tipo de orden.
3. Registra el cambio en el historial del activo con la justificación.

!!! example "Ejemplos"
    - Al iniciar un mantenimiento: En Mantenimiento.
    - Al reportar una avería (que implica una parada de máquina): Parada no Planificada.
    - Al cerrar la orden: En Funcionamiento.

**Flujo de estados**

No es necesario que la orden de trabajo pase exactamente por el estado configurado para activar una situación específica. La activación de la situación inicial se producirá cuando la orden transite desde el estado configurado como inicial hasta el estado configurado como final. Por su parte, la situación final se activará cuando la orden alcance el estado definido como final o cualquier estado posterior, hasta llegar al último estado posible de la orden, que es VALIDADA. Esta lógica asegura una gestión flexible y adaptada al flujo real de los estados de las órdenes en el sistema Bruno GMAO.

**Anulación de orden de trabajo**

- Cuando una orden de trabajo se anula, los activos asignados a dicha orden recuperan su situación anterior al momento de la asignación.
- Esto garantiza que el activo no quede bloqueado en una situación incorrecta (por ejemplo, Parada por avería) si finalmente no se va a realizar ninguna intervención.
- El histórico de situaciones conserva la traza de la asignación y de la posterior reversión, quedando registrado quién y cuándo efectuó la anulación.

**Desasignación de un activo en una orden de trabajo**

- Cuando un activo se desasigna de una orden en curso, este activo también recupera automáticamente la situación que tenía antes de ser vinculado a la orden.
- De este modo, solo permanecen con situación modificada los activos que continúan asignados a la orden.
- Al igual que en la anulación, en el histórico se registra la desasignación para asegurar la trazabilidad.

### ¿Cómo se configura?

**Reglas a nivel de Intervenciones**

Podemos indicar a nivel de intervención si queremos automatizar los cambios de situación en base a los estados por los que pasen las órdenes vinculadas a una intervención:

![](../../docs_assets/images/4HNQfJda-8GjCv3Wy7sWCOcuDVhq6PU0kQ.png)

**Reglas a nivel de Tipos de Solicitud (Tipos de Orden)**

Podemos indicar a nivel del tipo de orden si queremos automatizar los cambios de situación en base a los estados por los que pasen las órdenes vinculadas a ese tipo:

![](../../docs_assets/images/Xn_MJmUOGKqWDCWfeuyNRTBVX5D3BcvulA.png)

!!! warning "Importante"
    - Las reglas de Intervenciones tienen prioridad sobre las de Tipos de Orden en caso de que coincidan ambas configuraciones en una orden de trabajo.
    - Si no hay configuración, no se aplican cambios automáticos.

### Uso diario

Flujo de trabajo:

1. Actualizar el estado de la orden (móvil o escritorio). Por ejemplo, cambiar de Aprobada a En Proceso.
2. El sistema:
    - Detecta las máquinas vinculadas.
    - Cambia su estado operativo.

!!! example "Ejemplo"
    - Orden: Reparación urgente compresor A (Correctiva).
    - Regla:
        - Aprobada → Parada no Planificada
        - Cerrada → En funcionamiento
    - Resultado:
        - Al aprobar: el compresor muestra Parada no Planificada.
        - Al cerrar: vuelve a En funcionamiento.

## Problemas comunes

- **No cambia el estado**: verifique que la orden tiene activos y reglas configuradas.
- **Estado incorrecto al cerrar**: revise la configuración del *Estado final*.
- **Cambio doble**: compruebe que no existan reglas contradictorias.

## Mejores prácticas

- Probar nuevas reglas con órdenes de prueba.
- Revisar configuraciones cada mes.
- Usar estados claros y diferenciados.
