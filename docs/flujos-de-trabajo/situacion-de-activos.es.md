# Situación de Activos

La situación indica el estado operativo de un activo o máquina: disponible, parada o en mantenimiento. Esta página explica las situaciones disponibles, cómo gestionarlas y cómo automatizar su cambio según el avance de las órdenes de trabajo.

## Situaciones disponibles

Cada activo está en una de estas situaciones predefinidas. Cada una tiene un color propio para identificarla a simple vista.

| Situación | Descripción |
|---|---|
| <fh-copy>RUN</fh-copy> (En funcionamiento) | El activo está operativo y funciona correctamente. |
| <fh-copy>STOP</fh-copy> (Parada no planificada) | Avería o detención inesperada del activo. |
| <fh-copy>MAINT</fh-copy> (En mantenimiento) | El activo está bajo mantenimiento programado o correctivo. |
| <fh-copy>STANDBY</fh-copy> (Parada planificada) | Parada programada o prevista del activo. |

## Gestionar situaciones

Puede modificar o añadir situaciones desde `Configuración > Activos > Situaciones de Activos`.

!!! warning "Situación RUN"
    El tipo 0 (RUN) no se puede eliminar, porque el sistema lo usa en procesos internos.

### Ver la situación de un activo

La situación aparece en la lista de activos y en el view del objeto:

![](../../docs_assets/images/5_f0PsQwEkFks5bqzeY40sFLFPmR9854DA.png)

![](../../docs_assets/images/vNuQOcyqL5QgZKclChBr5YFDVwoStEPlCg.png)

### Cambiar la situación manualmente

Lance el proceso de cambio de situación desde el menú de procesos del activo:

![](../../docs_assets/images/eVRdoppBpl5PK7i8zGHzdkaVc3zxeRSBLA.png)

![](../../docs_assets/images/0LNoi-djr1L9mj4MTWP2YSRl8vJx7riivA.png)

### Consultar el histórico

Cada cambio de situación, manual o automático, queda registrado en el histórico de cambios de situación. Lo encontrará en el VIEW del objeto:

![](../../docs_assets/images/NfksQqV2vX4A5gu9pAPbS74aoPttQxnWQQ.png)

## Automatizar los cambios de situación

La situación de los activos se actualiza sola según el estado de las Órdenes de Trabajo, sin intervención manual.

Cuando una orden cambia de estado (por ejemplo, de Pendiente a En Proceso), el sistema:

1. Identifica las máquinas vinculadas a la orden.
2. Cambia su situación según las reglas configuradas:
    - **Mantenimientos planificados (preventivos)**: siguen las reglas de la intervención asociada.
    - **Averías o trabajos urgentes**: siguen las reglas del tipo de orden.
3. Registra el cambio en el historial del activo con la justificación.

??? example "Ejemplos de cambios habituales"
    - Al iniciar un mantenimiento: En Mantenimiento.
    - Al reportar una avería (que implica una parada de máquina): Parada no Planificada.
    - Al cerrar la orden: En Funcionamiento.

### Configurar las reglas

Las reglas se definen en dos niveles:

=== "Intervenciones"

    Indique en la intervención si quiere automatizar los cambios de situación según los estados por los que pasen las órdenes vinculadas a ella:

    ![](../../docs_assets/images/4HNQfJda-8GjCv3Wy7sWCOcuDVhq6PU0kQ.png)

=== "Tipos de Solicitud (Tipos de Orden)"

    Indique en el tipo de orden si quiere automatizar los cambios de situación según los estados por los que pasen las órdenes de ese tipo:

    ![](../../docs_assets/images/Xn_MJmUOGKqWDCWfeuyNRTBVX5D3BcvulA.png)

!!! warning "Importante"
    - Las reglas de Intervenciones tienen prioridad sobre las de Tipos de Orden si coinciden ambas en una orden de trabajo.
    - Si no hay configuración, no se aplican cambios automáticos.

### Cómo evoluciona la situación con los estados de la orden

La orden no tiene que pasar exactamente por el estado configurado para activar una situación.

- **Situación inicial**: se activa cuando la orden transita desde el estado configurado como inicial hasta el configurado como final.
- **Situación final**: se activa cuando la orden alcanza el estado definido como final o cualquier estado posterior, hasta el último posible, VALIDADA.

### Anulación de una orden

- Los activos asignados a la orden recuperan la situación que tenían antes de la asignación.
- Así el activo no queda bloqueado en una situación incorrecta (por ejemplo, Parada por avería) si finalmente no se hace ninguna intervención.
- El histórico conserva la asignación y la reversión posterior, con quién anuló la orden y cuándo.

### Desasignación de un activo de una orden

- Un activo desasignado de una orden en curso recupera automáticamente la situación que tenía antes de vincularse.
- Solo permanecen con situación modificada los activos que siguen asignados a la orden.
- El histórico registra la desasignación para mantener la trazabilidad.

## Uso diario

1. Actualice el estado de la orden, desde móvil o escritorio. Por ejemplo, de Aprobada a En Proceso.
2. El sistema detecta las máquinas vinculadas y cambia su situación.

??? example "Ejemplo: reparación urgente del compresor A"
    - **Orden**: Reparación urgente compresor A (Correctiva).
    - **Regla**:
        - Aprobada → Parada no Planificada
        - Cerrada → En funcionamiento
    - **Resultado**:
        - Al aprobar: el compresor muestra Parada no Planificada.
        - Al cerrar: vuelve a En funcionamiento.

## Problemas comunes

| Síntoma | Qué revisar |
|---|---|
| No cambia el estado | Que la orden tenga activos y reglas configuradas. |
| Estado incorrecto al cerrar | La configuración del *Estado final*. |
| Cambio doble | Que no existan reglas contradictorias. |

## Buenas prácticas

- Pruebe las reglas nuevas con órdenes de prueba.
- Revise las configuraciones cada mes.
- Use estados claros y diferenciados.
