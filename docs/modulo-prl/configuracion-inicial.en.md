# PRL initial setup

## Enabling parameters

To enable the PRL documentation management feature, enable the `PRL_Activate` parameter in `Configuración > Parámetros`.

![](../../docs_assets/images/U2uC4C59hijS7wBOLwO5327eNTpvbL6QNg.png)

In addition, you must assign an email configuration so that the application can send the PRL module documentation emails to requesters:

![](../../docs_assets/images/FwtFeXH1dOxtqq4gmZD-lVW7whBfSlFpew.png)

The administrator can create the email account from the development settings:

![](../../docs_assets/images/xs8xnLAa2INd0CsbEnevjm5kGwmJ7rdIzg.png)

![](../../docs_assets/images/Cz8k-j4rNsAJr4z8ceQWf3tuJc7D1JQs4w.png)

Also, as in any Flexygo application, to configure the email account the application uses to send internal notifications, whether from the documentation module or any other Bruno GMAO feature, you must define the email account in the `webconfig`:

![](../../docs_assets/images/hyds_LXbipjsreGZ33Uu_IG1unsJDDwnXQ.png)

## Creating document types

You must define each document type a requester may need. The document type defines how the documents assigned to that type behave:

![](../../docs_assets/images/t1ew39xP3m5PI5IKECwxDZ_e1lvy4plclg.png)

| Field | Description |
|---|---|
| **Description** | Description of the document. |
| **Category** | For now, only the PRL documentation category is available. |
| **Attachment required** | Indicates that the documents generated must have a file attached (PDF, Word, JPG, etc.) to be considered valid for sending to the requester. |
| **Disabled** | Enable it so that a document type no longer appears for use. |
| **Comment** | Informational notes about the document type. |
| **Expiration** | Indicates whether the document has an expiration that must be tracked. If enabled, additional fields appear (see below). |
| **Link to employees** | Indicates that the document is linked to employees only. |
| **Link to companies** | Indicates that the document is linked to companies only. |
| **Multiple object** | Indicates that the document can be linked to several instances of the object it has linking enabled for. For example, if it is linked to employees, a single document can be linked to several employees. |

If you enable `Vencimiento`, these fields appear:

| Field | Description |
|---|---|
| **Frequency** | Number of periods that make up the expiration. |
| **Period** | Type of frequency (daily, weekly, monthly, quarterly, yearly). |
| **Days in advance to notify** | How many days before the document expires you want the application to warn about the upcoming expiration. |

Document types can be created manually or through an Excel import, available in the administrator area under the `Importar` menu.

From the main menu node you access the list of PRL document types:

![](../../docs_assets/images/vPby4ClvlrNHUIjFT5nbt1UwRE8EbxTLWQ.png)

## Enabling internal companies (documentation issuers)

You must specify which companies belonging to internal organizations you want to distribute documentation for.

To do this, select an internal organization, select the company you want to enable, open its record, and check the `PRL` option.

![](../../docs_assets/images/2DYmNDjbt_olfh0BODcWHbKD7-G2xYWo2Q.png)

In the `Acciones` button there is a `Generar documentación faltante` process, which generates all the company's missing documents for the document types linked to companies. The list of generated documents is shown at the bottom:

![](../../docs_assets/images/YK9_Q4sWaa6nU5lUoIhBKMdPlCATJ2bX1A.png)

## Enabling employees (documentation issuers)

As with companies, you must specify which employees you want to issue documentation for to requesters.

![](../../docs_assets/images/1w6F4XJLGM4dNGAcHsPRkuLlzUJroy9Fsw.png)

Open the employee in question, enable the `PRL` option, and generate the documents with the `Generar documentación faltante` process of the `Acciones` button.

## Enabling external work centers (documentation recipients)

Requesters or documentation recipients are the work centers linked to external organizations. When you open an external work center, enable the `PRL` option.

![](../../docs_assets/images/f9DplGU5svzZZq8zZyQoJ2xnkbMvmsggGw.png)

Once enabled, an option appears to specify the documentation transfer method that work center uses:

![](../../docs_assets/images/shg4v5Ajc4GyFalclLsINkQrPwMpJjmr8g.png)

There are two options available, which differ in the information to enter.

### Email transfer type

Only the destination email address the documentation must be sent to is requested.

![](../../docs_assets/images/wbYmut4eOhrQg4t2fzH8gvTJ66ZvE5uvqw.png)

### Platform transfer type

![](../../docs_assets/images/YgNojYjdhO7RDek6_wWbQCGfl64QQHuhYQ.png)

- Select a platform from those already created, or create one on the spot with the `+` option.
- As a reminder, if you consider it useful, enter the username and password to access the platform.
- If you want to set a recurrence so that the application warns you that documentation must be renewed on the platform, enter the frequency and the last and next review dates.

### Enabling documentation issuers per work center

For each external work center that requests documentation, you must specify which issuers it can be issued documentation for; in our case, which of our own companies and employees. This is done from the work center record, in the corresponding modules:

![](../../docs_assets/images/pGu6t_-1paANb6f4WBwqnIVYykPeuR78bQ.png)

This way, when calculating missing documentation, it is only done for the company that provides services to it and for the employees of our company who access its facilities, and not for the rest of the employees.
