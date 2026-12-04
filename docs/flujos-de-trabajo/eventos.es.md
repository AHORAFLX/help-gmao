# Eventos

Los eventos automatizan acciones sobre activos (Assets) y peticiones (Requests) cuando se cumplen las condiciones que define el usuario. Esta página explica cómo se procesan, cómo configurar sus acciones y cómo ver sus resultados.

## Qué hace un evento

Cada evento puede ejecutar una o varias acciones:

- Enviar notificaciones (por email o aviso interno).
- Crear una nueva solicitud (Request).
- Registrar logs del evento en el historial.

Los eventos se guardan en la tabla `MainPlan_Events` y un cron de eventos los procesa automáticamente. Cada evento tiene un tipo definido en `EventsTypes`, que incluye su categoría (ASSET o REQUEST) y sus acciones en formato JSON (`ProcessingActions`).

## Gestionar los tipos de evento

Los tipos de evento están en la página de configuración. Desde su lista puede habilitar o deshabilitar la generación de cada tipo, o silenciar sus notificaciones.

![](../../docs_assets/images/nQxlpNAod5QCBHegXOzXkCQWPq6NEKpetg.png)

En la página de edición de cada tipo puede modificar sus acciones de procesamiento:

![](../../docs_assets/images/7Be2IN7SDiLQK-9_8BgZWaLMRxQohVYONw.png)

## Cómo se procesa un evento

1. Se registra el evento en `MainPlan_Events` con `AssetId` o `RequestId`, fecha de detección y tipo de evento.
2. El cron lee los eventos pendientes (`ProcessingStatus = 'PENDING'` y `Closed = 0`) y los procesa de forma secuencial.
3. Para cada evento, lee las acciones del JSON `ProcessingActions` de su tipo.
4. Evalúa la condición (opcional) de cada acción. Solo la ejecuta si devuelve *true*.
5. Ejecuta la acción: notificación, creación de request o log.
6. Registra un log en `MainPlan_EventLogs` y actualiza el estado del evento a PROCESSED o ERROR.

## Ver eventos

Si el tipo de evento está habilitado, el evento aparece en la vista del Activo o de la Petición, según la categoría del tipo.

**En Activos**

![](../../docs_assets/images/z_2j8oguNIkjIj6XrXpkoOnA2DwMpjeRXw.png)

**En Peticiones**

![](../../docs_assets/images/nZcPMpE9KCdE5gfSAXMyutlIJAsrikg7Zw.png)

En ambos casos se muestra la lista de eventos vinculados al activo o a la petición:

![](../../docs_assets/images/4JGg9zwqDnULswDn-hlKuXiizPqxPh1H-w.png)

El botón Log abre los datos del log de procesamiento del evento (para usuarios avanzados):

![](../../docs_assets/images/G4RT90AO3LG8AtFnM7k1pXAUZel1wDhH3g.png)

## Configurar ProcessingActions

Cada tipo de evento define sus acciones en JSON, en el campo `ProcessingActions`.

??? example "Estructura general del JSON"
    ```json
    {
      "Actions": [
        {
          "Action": "SEND_NOTIFICATION",
          "Condition": "CriticalityId > 2 AND AssetId IN (SELECT AssetId FROM Assets WHERE AreaId=5)",
          "Notification": {
            "TemplateId": "GMAO_EVENT_ASSET",
            "Channels": ["email", "notice"],
            "Recipients": [
              { "Type": "role", "RoleId": "admins" },
              { "Type": "user", "UserId": 101 },
              { "Type": "email", "Email": "external@example.com" }
            ],
            "Priority": "HIGH"
          }
        },
        {
          "Action": "CREATE_REQUEST",
          
          "Parameters": {
            "RequestType": "PRE",
            "Description": "Evento automático - revisión crítica de activo"
          }
        },
        {
          "Action": "LOG_EVENT",
          "Condition": null,
          "Parameters": {
            "Message": "Evento logueado automáticamente"
          }
        }
      ]
    }
    ```

### Campos de cada acción

| Campo | Tipo | Descripción |
|---|---|---|
| **Action** | string | Tipo de acción a ejecutar. Opciones: `SEND_NOTIFICATION`, `CREATE_REQUEST`, `LOG_EVENT`. |
| **Condition** | string | Condición SQL que debe cumplirse para ejecutar la acción. Opcional. |
| **Notification** | object | Configuración de la notificación (solo para `SEND_NOTIFICATION`). |
| **Parameters** | object | Parámetros adicionales según el tipo de acción. |

### Configuración de notificación

Campos del objeto `Notification`:

| Campo | Tipo | Descripción |
|---|---|---|
| **TemplateId** | string | Nombre del template de email / aviso interno. |
| **Channels** | array | Canales de notificación: `email`, `notice`. |
| **Recipients** | array | Lista de destinatarios. |
| **Priority** | string | Prioridad del evento/notificación. |

### Condiciones

El campo `Condition` se evalúa sobre la tabla que corresponde a la categoría del tipo de evento:

- **Categoría ASSET**: condiciones sobre `Assets`.

    ```sql
    CriticalityId > 2 AND AreaId = 5
    ```

- **Categoría REQUEST**: condiciones sobre `Requests`.

    ```sql
    StatusId = 'ON' AND Priority = 'HIGH'
    ```

- **Subconsultas soportadas**:

    ```sql
    AssetId IN (SELECT AssetId FROM Assets WHERE AreaId=5)
    ```

Si la condición devuelve 0 filas, la acción se omite y se registra como Skipped.

??? example "Ejemplo completo de JSON"
    ```json
    {
      "Actions": [
        {
          "Action": "SEND_NOTIFICATION",
          "Condition": "CriticalityId > 2",
          "Notification": {
            "TemplateId": "GMAO_EVENT_ASSET",
            "Channels": ["email", "notice"],
            "Recipients": [
              { "Type": "role", "RoleId": "Manager" },
              { "Type": "employee", "EmployeeId": 2001 },
              { "Type": "email", "Email": "ops@example.com" },
              { "Type": "request_assets_contacts" }
            ],
            "Priority": "HIGH"
          }
        },
        {
          "Action": "CREATE_REQUEST",
          "Condition": "StatusId='ON' AND Priority='HIGH'",
          "Parameters": {
            "RequestType": "CO",
            "Description": "Evento crítico detectado automáticamente"
          }
        },
        {
          "Action": "LOG_EVENT",
         
        }
      ]
    }
    ```

## Tipos de recipients

Los recipients determinan a quién se envía la notificación. Puede combinar varios en la misma acción, tanto estándar como específicos de GMAO.

### Recipients estándar

| Tipo | Descripción | Ejemplo |
|---|---|---|
| **user** | Un usuario específico del sistema Bruno GMAO, identificado por su `UserId`. | `{ "Type": "user", "UserId": 101 }` |
| **role** | Todos los usuarios que tengan asignado un rol determinado dentro del sistema. | `{ "Type": "role", "RoleId": "Manager" }` |
| **employee** | Un empleado concreto de la base de datos de empleados, identificado por `EmployeeId`. | `{ "Type": "employee", "EmployeeId": 2001 }` |
| **email** | Una dirección de correo externa, sin necesidad de que exista como usuario o empleado en el sistema. | `{ "Type": "email", "Email": "external@example.com" }` |

### Recipients específicos de GMAO

| Tipo | Descripción |
|---|---|
| `asset_contacts` | Todos los contactos definidos en el activo (`Asset`) del evento. |
| `asset_responsible` | El usuario o grupo configurado como responsable principal del activo. |
| `request_contacts` | Todos los contactos vinculados a la solicitud (`Request`). |
| `request_planning_resources` | Los recursos asignados en la planificación de la solicitud. |
| `request_labor_resources` | Los recursos de mano de obra que ya han imputado horas en la solicitud. |
| `request_assets_contacts` | Contactos de los activos vinculados a la solicitud. |

??? example "Ejemplos de combinaciones de recipients"
    **Roles, usuarios y correos externos**

    ```json
    {
      "Recipients": [
        { "Type": "role", "RoleId": "Manager" },
        { "Type": "user", "UserId": 101 },
        { "Type": "email", "Email": "supervisor@empresa.com" }
      ]
    }
    ```

    **Empleados y recursos de la request**

    ```json
    {
      "Recipients": [
        { "Type": "employee", "EmployeeId": 2001 },
        { "Type": "employee", "EmployeeId": 2002 },
        { "Type": "request_planning_resources" },
        { "Type": "request_labor_resources" }
      ]
    }
    ```

    **Contactos de activos**

    ```json
    {
      "Recipients": [
        { "Type": "asset_responsible" },
        { "Type": "asset_contacts" },
        { "Type": "request_assets_contacts" }
      ]
    }
    ```

## Ver las notificaciones

Las notificaciones del canal "notice" aparecen en la campanita de la pantalla principal. Las de email llegan directamente al correo del recipient.

**Notice**

![](../../docs_assets/images/hU-dwNiCPm42Utjqy83yyRRfecaZwW-aWw.png)

Al hacer clic en la notice se abre el Activo o la Petición, según el tipo de evento.

**Mail**

![](../../docs_assets/images/fypYYHSthRGq7mLflCWDNvc91-lVatxjGw.png)

## Reglas a tener en cuenta

!!! warning "Quién recibe notificaciones"
    Los proveedores y los contactos solo reciben notificaciones si tienen `EnabledNotifications = 1`.

- **Condiciones**: se evalúan sobre la tabla de la categoría (ASSET → Assets, REQUEST → Requests).
- **Subconsultas**: deben ser autocontenidas y devolver valores válidos.
- **`SEND_NOTIFICATION`**: requiere al menos un canal y un destinatario. Puede enviar por correo y aviso interno a la vez.
- **`CREATE_REQUEST`**: permite definir parámetros arbitrarios que se pasan al proceso de creación.
- **Registro**: todos los eventos procesados generan un registro en `MainPlan_EventLogs` con estado ejecutado, omitido o error.

## Crear un nuevo tipo de evento

1. Cree un tipo de evento en `EventsTypes`.
2. Asigne la categoría: ASSET o REQUEST.
3. Defina el JSON de `ProcessingActions` con las acciones deseadas.
4. Registre eventos en `MainPlan_Events` (manualmente o desde otros procesos).
5. Añada un trigger que genere el nuevo evento.

A partir de ahí, el cron procesa cada evento, evalúa las condiciones y ejecuta las acciones configuradas.
