# Tipos de cierre

Este documento te guiará en el uso de la funcionalidad para aplicar tipos de cierre a las órdenes de trabajo.

## Introducción a la gestión de cierres

Cerrar una solicitud de mantenimiento va más allá de marcarla como terminada. Puedes elegir entre diferentes tipos de cierre que activan acciones automáticas, como:

- Actualizar el estado de Activos.
- Crear nuevas solicitudes para seguimiento.
- Marcar la tarea como facturable.

Beneficios clave:

- Automatiza tareas para evitar errores.
- Garantiza cierres solo si cumplen requisitos.
- Facilita el seguimiento de trabajos pendientes.

## Alta de tipos de cierre

En el apartado de configuración vamos al menú `Tipos de cierre de Peticiones`.

![](../../docs_assets/images/C_v0Qi_p1VFBoxRr2nJL_i2cQZzYI1cZsw.png)

Para dar de alta damos a Nuevo y rellenamos los campos necesarios:

![](../../docs_assets/images/HHeC-T3SUJGtDgEPVaFhzHToNa5H28g15g.png)

| Campo | Descripción |
|---|---|
| **Código**, **Descripción** y **Color** | Identifican el tipo de cierre. |
| **Estado de la OT en la que se activa el tipo de cierre** | La OT debe estar en ese estado para que se pueda aplicar este tipo de cierre. |
| **Requerir Seguimiento** | Al marcarlo se visualiza el combo de Tipo de Solicitud Seguimiento. Cuando se aplique este tipo de cierre se creará una OT vinculada a la orden que estamos cerrando, y el tipo de OT será el indicado en este combo. |
| **Establecer Situación del Activo en** | Si indicamos aquí una situación de activo, al aplicar el tipo de cierre se pondrán los activos vinculados a esa orden en la situación seleccionada. |
| **Bloquear Activo** o **Dar de Baja Activo** | Cambia el estado de los activos vinculados a la orden a Bloqueado o Baja respectivamente. |

## Asignar tipos de cierre a tipos de solicitud

En los tipos de solicitud debemos asignar qué tipos de cierre se pueden aplicar a ese tipo de solicitud o orden de trabajo.

![](../../docs_assets/images/DmzueRlHAJM7ayYii0DMm0yhY6-ShU43Gg.png)

## Cómo aplicar un tipo de cierre a una solicitud

!!! warning "Requisito previo"
    La OT debe ser de un tipo que tenga tipos de cierre vinculados y estar en un estado en el que se puedan aplicar (según el campo Estado de la OT en la que se activa el tipo de cierre).

Pasos para aplicar un tipo de cierre a una OT:

Se habilitará una opción en el menú en los procesos de la OT:

![](../../docs_assets/images/rneC-NOfNHjVjsD88cQL3yMGW4f2FQAW9w.png)

Se nos abrirá un modal para seleccionar el tipo de cierre y unos comentarios opcionales:

![](../../docs_assets/images/fx3_i9V8jgGwR8ZTyM7WhP0R4_mK2B2Kyg.png)

Visualizaremos el tipo de cierre que se ha aplicado a la orden (1) y, si el tipo de cierre está configurado para generar una orden de seguimiento, la nueva orden vinculada (2):

![](../../docs_assets/images/bhb2XImYpavGs_-LLhHhlyRgkwt6Vi50mw.png)

## A tener en cuenta

Al aplicar un tipo de cierre debes considerar los siguientes aspectos:

- **Impacto en los activos**: el cierre puede modificar la situación y el estado de los activos vinculados a la orden.
- **Generación de nuevas órdenes**: dependiendo de la configuración, el cierre puede crear automáticamente órdenes de seguimiento relacionadas con la orden original.
- **Aplicación múltiple de cierres**: aunque no es lo habitual, es posible aplicar más de un tipo de cierre a la misma orden. Cada cierre adicional puede producir cambios acumulativos sobre los activos y generar nuevas órdenes vinculadas.

!!! warning "Acción irreversible"
    La aplicación de un tipo de cierre no se puede deshacer. En caso de error, será necesario gestionar manualmente los activos para devolverlos a su estado o situación correctos.
