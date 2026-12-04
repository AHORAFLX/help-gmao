# Document catalog

The catalog contains all PRL documents, current and historical. Use it to look up a document, check its status, and find out which one is valid to send to each recipient.

## General document catalog

### Document type and statuses

The key piece of information about a document is its type, because the type determines how the document behaves in three respects:

- **Linked object**: Company or Employee.
- **Attachment**: whether it requires an attached file to be valid.
- **Expiration**: whether it has expiration control.

A document can have one of these statuses:

| Status | Description |
|---|---|
| **Draft** | Initial status when a document is created. It can be managed, but it cannot be sent to the recipient. |
| **Accepted** | The document can be sent to the recipient who requests it. You reach this status from a draft by applying the `Aceptar documento` process. |
| **Obsolete** | A document whose expiration date has passed. |

In addition to changing the status, the `Aceptar documento` process checks that the requirements set by the type are met:

- It has an attached file, if required.
- It has an expiration date, if required.
- It is linked to an issuer object (employee or company).

### Open the catalog and a document

1. In the main menu, go to the `PRL` section and open the document catalog.

    ![](../../docs_assets/images/HAqystyPPWn9nkIJwo2Miv5oFrAp92TTDg.png)

2. In the list, open the document you want to view.

    ![](../../docs_assets/images/bO4Dngcxi4iJR6yCIlzVspSBgmbF9Yr9Hg.png)

### Document fields

| Field | Description |
|---|---|
| **Document type** | Classifies the document and sets the behavior derived from the type. |
| **Status** | Indicates the document's status, with the implications described above. |
| **Description** | Name under which the document is displayed. |
| **Document date** | Date the document was created or came into effect. |
| **Expiration date** | If the document type manages expiration, this field appears with the date calculated by applying the validity period to the document date. |
| **Full text** | Descriptive details of the document. Normally for internal use; not passed on to the recipient. |
| **Document manager module** | This is where you add the files that will be sent to the recipient. Normally all types require an attachment, so you must include a file in this module in order to accept the document. |
| **Employees module or Companies module** (depending on document type) | This is where you link the issuer objects associated with the document. If the document type's multi-object field is disabled, only one can be added. |

## Links to current documentation

Over time, a valid document stops being valid because a more recent version of the same document type and issuer replaces it. The link to current documentation gives the valid document of each document type for each issuer.

??? example "Example"
    The medical checkup of employee Ana García may be valid for 1 year. After 5 years, the catalog will have 5 medical checkup documents for Ana García, but when selecting the documents to send you want the latest medical checkup to be sent. That is the link to the current document.

### List of links

The list shows the documentation that must be considered for sending to recipients: the combination of all document types and all issuers, whether or not the document exists.

In the screenshot below, for employee Ana García, the DNI document is INVALID. This can be due to two reasons:

1. The document for that document type (DNI) and that issuer (Ana García) has not been generated yet.
2. The document exists, but it is not valid for sending. This is usually because it has no attached file or it has expired.

For case 1, select the records that do not have the document generated and click the button in the header to create them in bulk.

![](../../docs_assets/images/6YrwVWtDsOJ8cd_5JZ7ow15OyxBk0kAU0Q.png)

### History of a document

When you open a current document link, you see the current document and the rest of the documents in the history for that document type and issuer:

![](../../docs_assets/images/JOsz2lQr5XXlt-49Cao1w15o3b2Z64baUw.png)

The cards appear in descending date order. The first one, with a highlighted border, is the currently valid document and therefore the one the application proposes to send to the recipient.

Click a card to open the document.
