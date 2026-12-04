# Tipos de cierre

Los tipos de cierre permiten cerrar una orden de trabajo y lanzar acciones automáticas. Los necesitas cuando un cierre debe cambiar el estado de los activos, crear una orden de seguimiento o marcar el trabajo como facturable.

## Qué hace un tipo de cierre

Cerrar una solicitud de mantenimiento va más allá de marcarla como terminada. Según el tipo de cierre, se puede:

- Actualizar el estado de Activos.
- Crear nuevas solicitudes para seguimiento.
- Marcar la tarea como facturable.

Así se automatizan tareas para evitar errores, se garantiza que solo se cierre si se cumplen los requisitos y se facilita el seguimiento de trabajos pendientes.

## Crear un tipo de cierre

1. En el apartado de configuración, abre el menú `Tipos de cierre de Peticiones`.

    ![](../../docs_assets/images/C_v0Qi_p1VFBoxRr2nJL_i2cQZzYI1cZsw.png)

2. Pulsa Nuevo y rellena los campos necesarios:

    ![](../../docs_assets/images/HHeC-T3SUJGtDgEPVaFhzHToNa5H28g15g.png)

| Campo | Descripción |
|---|---|
| **Código**, **Descripción** y **Color** | Identifican el tipo de cierre. |
| **Estado de la OT en la que se activa el tipo de cierre** | La OT debe estar en ese estado para poder aplicar este tipo de cierre. |
| **Requerir Seguimiento** | Al marcarlo se muestra el combo Tipo de Solicitud Seguimiento. Al aplicar el cierre se crea una OT vinculada a la orden que se cierra, del tipo indicado en el combo. |
| **Establecer Situación del Activo en** | Al aplicar el cierre, los activos vinculados a la orden pasan a la situación seleccionada. |
| **Bloquear Activo** o **Dar de Baja Activo** | Cambia el estado de los activos vinculados a la orden a Bloqueado o Baja respectivamente. |

## Asignar tipos de cierre a tipos de solicitud

En cada tipo de solicitud, indica qué tipos de cierre se pueden aplicar a ese tipo de solicitud o de orden de trabajo.

![](../../docs_assets/images/DmzueRlHAJM7ayYii0DMm0yhY6-ShU43Gg.png)

## Aplicar un tipo de cierre a una orden

!!! warning "Requisito previo"
    La OT debe ser de un tipo que tenga tipos de cierre vinculados y estar en un estado en el que se puedan aplicar (según el campo Estado de la OT en la que se activa el tipo de cierre).

1. En el menú de procesos de la OT aparece una opción para aplicar el cierre:

    ![](../../docs_assets/images/rneC-NOfNHjVjsD88cQL3yMGW4f2FQAW9w.png)

2. Se abre un modal. Selecciona el tipo de cierre y, si quieres, añade comentarios:

    ![](../../docs_assets/images/fx3_i9V8jgGwR8ZTyM7WhP0R4_mK2B2Kyg.png)

3. Comprueba el resultado: se muestra el tipo de cierre aplicado a la orden (1) y, si está configurado para generar seguimiento, la nueva orden vinculada (2):

    ![](../../docs_assets/images/bhb2XImYpavGs_-LLhHhlyRgkwt6Vi50mw.png)

## Qué tener en cuenta

- **Impacto en los activos**: el cierre puede modificar la situación y el estado de los activos vinculados a la orden.
- **Generación de nuevas órdenes**: según la configuración, el cierre puede crear automáticamente órdenes de seguimiento relacionadas con la orden original.
- **Aplicación múltiple de cierres**: no es lo habitual, pero puedes aplicar más de un tipo de cierre a la misma orden. Cada cierre adicional puede producir cambios acumulativos sobre los activos y generar nuevas órdenes vinculadas.

!!! warning "Acción irreversible"
    La aplicación de un tipo de cierre no se puede deshacer. En caso de error, tendrás que gestionar manualmente los activos para devolverlos a su estado o situación correctos.
