# Events

## Overview

The Events feature in Bruno GMAO lets you automate actions on assets (Assets) and requests (Requests) based on user-defined conditions. Each event can run one or more actions, such as:

- Sending notifications (by email or internal notice).
- Creating a new request (Request) in the system.
- Recording event logs in the history.

Events are managed in the `MainPlan_Events` table and are processed automatically by an events cron job. Each event has a type defined in `EventsTypes`, which includes its category (ASSET or REQUEST) and the actions to run in JSON format (`ProcessingActions`).

You can access the event types from the configuration page. From the event type list, you can enable or disable the generation of each event type or mute its notifications.

![](../../docs_assets/images/nQxlpNAod5QCBHegXOzXkCQWPq6NEKpetg.png)

On the edit page of each event type, you can modify the processing actions of the event type:

![](../../docs_assets/images/7Be2IN7SDiLQK-9_8BgZWaLMRxQohVYONw.png)

## How it works

1. Events are registered in the `MainPlan_Events` table with basic information: `AssetId` or `RequestId`, detection date, and event type.
2. The events cron job reads the pending events (`ProcessingStatus = 'PENDING'` and `Closed = 0`) and processes them sequentially.
3. For each event, the actions defined in the `ProcessingActions` JSON of the event type are read.
4. Each action is evaluated against its (optional) condition. It runs only if the condition returns *true*.
5. The action is executed: Notification, Request creation, or Log.
6. After execution, a log entry is recorded in `MainPlan_EventLogs` and the event status is updated to PROCESSED or ERROR as appropriate.

## Viewing events

If the event type is enabled, when an event occurs it is displayed in the Asset view or in the Request view, depending on the category of the event type.

**In Assets**

![](../../docs_assets/images/z_2j8oguNIkjIj6XrXpkoOnA2DwMpjeRXw.png)

**In Requests**

![](../../docs_assets/images/nZcPMpE9KCdE5gfSAXMyutlIJAsrikg7Zw.png)

In both cases, the list of events linked to the asset or request is displayed:

![](../../docs_assets/images/4JGg9zwqDnULswDn-hlKuXiizPqxPh1H-w.png)

From the Log button you can access the event's processing log data (advanced users):

![](../../docs_assets/images/G4RT90AO3LG8AtFnM7k1pXAUZel1wDhH3g.png)

## Configuring ProcessingActions

Each event type can have several actions defined in JSON under the `ProcessingActions` field.

### General structure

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
| **Notification** | object | Notification configuration object (only for `SEND_NOTIFICATION`). |
| **Parameters** | object | Additional parameters depending on the action type. |

### Notification configuration

Fields of the `Notification` object:

| Field | Type | Description |
|---|---|---|
| **TemplateId** | string | Name of the email / internal notice template. |
| **Channels** | array | Notification channels: `email`, `notice`. |
| **Recipients** | array | List of recipients. |
| **Priority** | string | Priority of the event/notification. |

## Available recipient types

Recipients determine which users or contacts the notification is sent to. You can combine several in the same action. The system supports both standard recipients and GMAO-specific ones.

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

!!! example "Notification to roles, users, and external emails"
    ```json
    {
      "Recipients": [
        { "Type": "role", "RoleId": "Manager" },
        { "Type": "user", "UserId": 101 },
        { "Type": "email", "Email": "supervisor@empresa.com" }
      ]
    }
    ```

!!! example "Notification to employees and request resources"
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

!!! example "Notification to asset contacts"
    ```json
    {
      "Recipients": [
        { "Type": "asset_responsible" },
        { "Type": "asset_contacts" },
        { "Type": "request_assets_contacts" }
      ]
    }
    ```

## Conditions

`Condition` field:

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

!!! example "Complete JSON example"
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

## Viewing notifications

If the processing of your events includes notifications, they appear in the bell icon on the main screen (for the "notice" channel) or directly in the email inbox of the corresponding recipient.

**Notice**

![](../../docs_assets/images/hU-dwNiCPm42Utjqy83yyRRfecaZwW-aWw.png)

If you click the notice, it takes you to the Asset or the Request, depending on the event type.

**Mail**

![](../../docs_assets/images/fypYYHSthRGq7mLflCWDNvc91-lVatxjGw.png)

## Important considerations

- The condition is evaluated against the corresponding table according to the category (ASSET → Assets, REQUEST → Requests).
- Subqueries must be self-contained and return valid values.
- `SEND_NOTIFICATION` requires at least one channel and one recipient.
- `CREATE_REQUEST` lets you define arbitrary parameters that are then passed to the creation process.
- All processed events generate a record in `MainPlan_EventLogs` with a status of executed, skipped, or error.
- Notifications can be sent by email and internal notice simultaneously.
- Suppliers only receive notifications if they have `EnabledNotifications = 1`.
- Contacts only receive notifications if they have `EnabledNotifications = 1`.

## Benefits of the events feature

- Automation of repetitive processes.
- Improved internal and external communication.
- Shorter reaction times.
- Flexible and extensible configuration.

## Summary of the configuration flow for new events

1. Create an event type in `EventsTypes`.
2. Assign a category: ASSET or REQUEST.
3. Define the `ProcessingActions` JSON with the desired actions.
4. Register events in `MainPlan_Events` (manually or from other processes).
5. Add a new trigger to generate the new event.
6. The events cron job automatically processes each event, evaluating conditions and running the configured actions.
