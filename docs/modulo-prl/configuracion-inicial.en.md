# PRL initial setup

This page explains how to prepare Bruno to manage PRL documentation. Follow it once, before you create or send documents.

## Enable parameters

1. Go to `Configuración > Parámetros` and enable the `PRL_Activate` parameter.

    ![](../../docs_assets/images/U2uC4C59hijS7wBOLwO5327eNTpvbL6QNg.png)

2. Assign an email configuration so that the application can send the PRL module documentation emails to requesters.

    ![](../../docs_assets/images/FwtFeXH1dOxtqq4gmZD-lVW7whBfSlFpew.png)

The administrator can create the email account from the development settings:

![](../../docs_assets/images/xs8xnLAa2INd0CsbEnevjm5kGwmJ7rdIzg.png)

![](../../docs_assets/images/Cz8k-j4rNsAJr4z8ceQWf3tuJc7D1JQs4w.png)

As in any Flexygo application, the email account the application uses for internal notifications is defined in the `webconfig`. This applies to the documentation module and to any other Bruno GMAO feature:

![](../../docs_assets/images/hyds_LXbipjsreGZ33Uu_IG1unsJDDwnXQ.png)

## Create document types

Define each document type a requester may need. The type sets how the documents assigned to it behave.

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

## Enable internal companies (documentation issuers)

Specify which companies belonging to internal organizations you want to distribute documentation for.

1. Select an internal organization.
2. Select the company you want to enable and open its record.
3. Check the `PRL` option.

    ![](../../docs_assets/images/2DYmNDjbt_olfh0BODcWHbKD7-G2xYWo2Q.png)

4. In the `Acciones` button, run the `Generar documentación faltante` process. It generates all the company's missing documents for the document types linked to companies.

The list of generated documents is shown at the bottom:

![](../../docs_assets/images/YK9_Q4sWaa6nU5lUoIhBKMdPlCATJ2bX1A.png)

## Enable employees (documentation issuers)

As with companies, specify which employees you want to issue documentation for to requesters.

![](../../docs_assets/images/1w6F4XJLGM4dNGAcHsPRkuLlzUJroy9Fsw.png)

1. Open the employee.
2. Enable the `PRL` option.
3. Run the `Generar documentación faltante` process from the `Acciones` button.

## Enable external work centers (documentation recipients)

Requesters or documentation recipients are the work centers linked to external organizations.

1. Open the external work center.
2. Enable the `PRL` option.

    ![](../../docs_assets/images/f9DplGU5svzZZq8zZyQoJ2xnkbMvmsggGw.png)

3. Specify the documentation transfer method that work center uses. The option appears once `PRL` is enabled.

    ![](../../docs_assets/images/shg4v5Ajc4GyFalclLsINkQrPwMpJjmr8g.png)

The two methods differ in the information you must enter.

=== "Email"

    Only the destination email address the documentation must be sent to is requested.

    ![](../../docs_assets/images/wbYmut4eOhrQg4t2fzH8gvTJ66ZvE5uvqw.png)

=== "Platform"

    ![](../../docs_assets/images/YgNojYjdhO7RDek6_wWbQCGfl64QQHuhYQ.png)

    - **Platform**: select one of those already created, or create one on the spot with the `+` option.
    - **Username and password**: optional, as a reminder for accessing the platform.
    - **Recurrence**: if you want the application to warn you that documentation must be renewed on the platform, enter the frequency and the last and next review dates.

## Enable documentation issuers per work center

For each external work center that requests documentation, specify which issuers it can be issued documentation for; in our case, which of our own companies and employees. Do this from the work center record, in the corresponding modules:

![](../../docs_assets/images/pGu6t_-1paANb6f4WBwqnIVYykPeuR78bQ.png)

This way, when calculating missing documentation, only the company that provides services to the work center and the employees of our company who access its facilities are considered, not the rest of the employees.
