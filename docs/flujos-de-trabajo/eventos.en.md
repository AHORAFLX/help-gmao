# Events

Events automate actions on assets (Assets) and requests (Requests) when user-defined conditions are met. This page explains how they are processed, how to configure their actions, and how to see their results.

## What an event does

Each event can run one or more actions:

- Send notifications (by email or internal notice).
- Create a new request (Request).
- Record event logs in the history.

Events are stored in the `MainPlan_Events` table and an events cron job processes them automatically. Each event has a type defined in `EventsTypes`, which includes its category (ASSET or REQUEST) and its actions in JSON format (`ProcessingActions`).

## Manage event types

Event types are available on the configuration page. From their list you can enable or disable the generation of each type, or mute its notifications.

![](../../docs_assets/images/nQxlpNAod5QCBHegXOzXkCQWPq6NEKpetg.png)

On the edit page of each type you can modify its processing actions:

![](../../docs_assets/images/7Be2IN7SDiLQK-9_8BgZWaLMRxQohVYONw.png)

## How an event is processed

1. The event is registered in `MainPlan_Events` with `AssetId` or `RequestId`, detection date, and event type.
2. The cron job reads the pending events (`ProcessingStatus = 'PENDING'` and `Closed = 0`) and processes them sequentially.
3. For each event, it reads the actions in the `ProcessingActions` JSON of its type.
4. It evaluates the (optional) condition of each action. The action runs only if it returns *true*.
5. It runs the action: notification, request creation, or log.
6. It records a log entry in `MainPlan_EventLogs` and updates the event status to PROCESSED or ERROR.

## View events

If the event type is enabled, the event is displayed in the Asset view or the Request view, depending on the category of the type.

**In Assets**

![](../../docs_assets/images/z_2j8oguNIkjIj6XrXpkoOnA2DwMpjeRXw.png)

**In Requests**

![](../../docs_assets/images/nZcPMpE9KCdE5gfSAXMyutlIJAsrikg7Zw.png)

In both cases, the list of events linked to the asset or request is displayed:

![](../../docs_assets/images/4JGg9zwqDnULswDn-hlKuXiizPqxPh1H-w.png)

The Log button opens the event's processing log data (for advanced users):

![](../../docs_assets/images/G4RT90AO3LG8AtFnM7k1pXAUZel1wDhH3g.png)

## Configure ProcessingActions

Each event type defines its actions in JSON, in the `ProcessingActions` field.

??? example "General JSON structure"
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

### Action fields

| Field | Type | Description |
|---|---|---|
| **Action** | string | Type of action to run. Options: `SEND_NOTIFICATION`, `CREATE_REQUEST`, `LOG_EVENT`. |
| **Condition** | string | SQL condition that must be met for the action to run. Optional. |
| **Notification** | object | Notification configuration (only for `SEND_NOTIFICATION`). |
| **Parameters** | object | Additional parameters depending on the action type. |

### Notification configuration

Fields of the `Notification` object:

| Field | Type | Description |
|---|---|---|
| **TemplateId** | string | Name of the email / internal notice template. |
| **Channels** | array | Notification channels: `email`, `notice`. |
| **Recipients** | array | List of recipients. |
| **Priority** | string | Priority of the event/notification. |

### Conditions

The `Condition` field is evaluated against the table that matches the category of the event type:

- **ASSET category**: conditions on `Assets`.

    ```sql
    CriticalityId > 2 AND AreaId = 5
    ```

- **REQUEST category**: conditions on `Requests`.

    ```sql
    StatusId = 'ON' AND Priority = 'HIGH'
    ```

- **Supported subqueries**:

    ```sql
    AssetId IN (SELECT AssetId FROM Assets WHERE AreaId=5)
    ```

If the condition returns 0 rows, the action is skipped and logged as Skipped.

??? example "Complete JSON example"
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

## Recipient types

Recipients determine who receives the notification. You can combine several in the same action, both standard and GMAO-specific.

### Standard recipients

| Type | Description | Example |
|---|---|---|
| **user** | A specific Bruno GMAO system user, identified by their `UserId`. | `{ "Type": "user", "UserId": 101 }` |
| **role** | All users who have a given role assigned in the system. | `{ "Type": "role", "RoleId": "Manager" }` |
| **employee** | A specific employee from the employee database, identified by `EmployeeId`. | `{ "Type": "employee", "EmployeeId": 2001 }` |
| **email** | An external email address, with no need for it to exist as a user or employee in the system. | `{ "Type": "email", "Email": "external@example.com" }` |

### GMAO-specific recipients

| Type | Description |
|---|---|
| `asset_contacts` | All contacts defined on the event's asset (`Asset`). |
| `asset_responsible` | The user or group configured as the main person responsible for the asset. |
| `request_contacts` | All contacts linked to the request (`Request`). |
| `request_planning_resources` | The resources assigned in the request's planning. |
| `request_labor_resources` | The labor resources that have already logged hours on the request. |
| `request_assets_contacts` | Contacts of the assets linked to the request. |

??? example "Recipient combination examples"
    **Roles, users, and external emails**

    ```json
    {
      "Recipients": [
        { "Type": "role", "RoleId": "Manager" },
        { "Type": "user", "UserId": 101 },
        { "Type": "email", "Email": "supervisor@empresa.com" }
      ]
    }
    ```

    **Employees and request resources**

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

    **Asset contacts**

    ```json
    {
      "Recipients": [
        { "Type": "asset_responsible" },
        { "Type": "asset_contacts" },
        { "Type": "request_assets_contacts" }
      ]
    }
    ```

## View notifications

Notifications on the "notice" channel appear in the bell icon on the main screen. Email notifications go directly to the recipient's inbox.

**Notice**

![](../../docs_assets/images/hU-dwNiCPm42Utjqy83yyRRfecaZwW-aWw.png)

Clicking the notice opens the Asset or the Request, depending on the event type.

**Mail**

![](../../docs_assets/images/fypYYHSthRGq7mLflCWDNvc91-lVatxjGw.png)

## Rules to keep in mind

!!! warning "Who receives notifications"
    Suppliers and contacts only receive notifications if they have `EnabledNotifications = 1`.

- **Conditions**: evaluated against the table of the category (ASSET → Assets, REQUEST → Requests).
- **Subqueries**: must be self-contained and return valid values.
- **`SEND_NOTIFICATION`**: requires at least one channel and one recipient. It can send by email and internal notice at the same time.
- **`CREATE_REQUEST`**: lets you define arbitrary parameters that are passed to the creation process.
- **Logging**: all processed events generate a record in `MainPlan_EventLogs` with a status of executed, skipped, or error.

## Create a new event type

1. Create an event type in `EventsTypes`.
2. Assign a category: ASSET or REQUEST.
3. Define the `ProcessingActions` JSON with the desired actions.
4. Register events in `MainPlan_Events` (manually or from other processes).
5. Add a trigger that generates the new event.

From then on, the cron job processes each event, evaluates the conditions, and runs the configured actions.
