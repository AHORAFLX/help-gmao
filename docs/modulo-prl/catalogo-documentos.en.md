# Document catalog

## General document catalog

The document catalog contains all documents related to the PRL feature, whether current or historical.

The key piece of information about a document is the document type it is linked to, because that type determines how the document behaves, basically in three respects:

- Which object it is linked to: Company or Employee.
- Whether it requires an attached file to be a valid document.
- Whether it has expiration control.

It is also important to know the different statuses a document can have:

- **Draft**: the initial status in which a document is created. In this status the document can be managed, but it cannot be sent to the recipient.
- **Accepted**: in this status the document can be sent to the recipient who requests it. You reach this status from a draft document by applying the `Aceptar documento` process. In addition to changing the status, this process checks that the requirements set by its type are met:
  - It has an attached file, if required.
  - It has an expiration date, if required.
  - It is linked to an issuer object (employee or company).
- **Obsolete**: a document whose expiration date has passed.

From the main menu, in the `PRL` section, you access the document catalog:

![](../../docs_assets/images/HAqystyPPWn9nkIJwo2Miv5oFrAp92TTDg.png)

From the list you can open each of the documents:

![](../../docs_assets/images/bO4Dngcxi4iJR6yCIlzVspSBgmbF9Yr9Hg.png)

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

Over time, documents that were once valid stop being valid because they are replaced by more recent versions of the same document type and issuer.

!!! example "Example"
    The medical checkup of employee Ana García may be valid for 1 year. After 5 years, the catalog will have 5 medical checkup documents for Ana García, but when selecting the documents to send you want the latest medical checkup to be sent. This is called a link to the current document. In other words, this link gives the valid document of each document type for each issuer.

The list of links to current documentation shows the documentation that must be considered for sending to recipients, that is, the combination of all document types and all issuers, whether or not the document exists.

In the screenshot below you can see that, for employee Ana García, the DNI document is INVALID. This can be due to two reasons:

1. The document for that document type (DNI) and that issuer (Ana García) has not been generated yet.
2. The document already exists, but it is not valid for sending. This is usually because it has no attached file or it is an expired document.

For case 1, there is a button in the header that, once you have selected the records that do not have the document generated, creates them in bulk.

![](../../docs_assets/images/6YrwVWtDsOJ8cd_5JZ7ow15OyxBk0kAU0Q.png)

When you open a current document link, you can see the current document and the rest of the documents in the history for that document type and issuer:

![](../../docs_assets/images/JOsz2lQr5XXlt-49Cao1w15o3b2Z64baUw.png)

The cards with each document's information appear in descending date order. The first one, with a highlighted border, is the currently valid document and therefore the one the application proposes to send to the recipient.

Click each card to open the document in question.
