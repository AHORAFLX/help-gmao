# Catálogo de documentos

El catálogo reúne todos los documentos de PRL, actuales e históricos. Úsalo para consultar un documento, revisar su estado y saber cuál es el vigente para enviar a cada receptor.

## Catálogo general de documentos

### Tipo de documento y estados

La información principal de un documento es su tipo, porque el tipo define cómo se comporta el documento en tres aspectos:

- **Objeto vinculado**: Compañía o Empleado.
- **Adjunto**: si requiere un archivo adjunto para ser válido.
- **Caducidad**: si tiene control de caducidad.

Un documento puede estar en uno de estos estados:

| Estado | Descripción |
|---|---|
| **Borrador** | Estado inicial al crear un documento. Se puede gestionar, pero no se puede enviar al receptor. |
| **Aceptado** | El documento ya puede enviarse al receptor que lo solicite. Se llega a este estado desde un borrador aplicando el proceso `Aceptar documento`. |
| **Obsoleto** | Documento cuya fecha de caducidad ha pasado. |

Además de cambiar el estado, el proceso `Aceptar documento` comprueba que se cumplen los requisitos del tipo:

- Tiene archivo adjunto, si lo requiere.
- Tiene fecha de caducidad, si lo requiere.
- Está vinculado a un objeto emisor (empleado o compañía).

### Abrir el catálogo y un documento

1. En el menú principal, entra en el apartado `PRL` y abre el catálogo de documentos.

    ![](../../docs_assets/images/HAqystyPPWn9nkIJwo2Miv5oFrAp92TTDg.png)

2. En la lista, abre el documento que quieras consultar.

    ![](../../docs_assets/images/bO4Dngcxi4iJR6yCIlzVspSBgmbF9Yr9Hg.png)

### Campos del documento

| Campo | Descripción |
|---|---|
| **Tipo de documento** | Clasifica el documento y establece el comportamiento derivado del tipo. |
| **Estado** | Indica el estado del documento, con las repercusiones descritas anteriormente. |
| **Descripción** | Nombre con el que se visualiza el documento. |
| **Fecha del documento** | Fecha de alta del documento o de entrada en vigor. |
| **Fecha de caducidad** | Si el tipo de documento gestiona caducidad, aparece este campo con la fecha calculada aplicando el periodo de vigencia sobre la fecha del documento. |
| **Texto completo** | Detalles descriptivos del documento. Normalmente de uso interno, no se traslada al receptor. |
| **Módulo de Administrador de documentos** | Aquí se añaden los archivos que se van a enviar al receptor. Normalmente todos los tipos requieren un adjunto, por lo que es necesario incluir algún archivo en este módulo para poder aceptar el documento. |
| **Módulo Empleados o Módulo Compañías** (según tipo de documento) | Aquí se enlazan los objetos emisores vinculados al documento. Si el campo multiobjeto del tipo de documento está desactivado, solo se puede añadir uno. |

## Enlaces a documentación actual

Con el tiempo, un documento válido deja de serlo porque lo reemplaza una versión más reciente del mismo tipo de documento y emisor. El enlace a documentación actual da el documento vigente de cada tipo de documento para cada emisor.

??? example "Ejemplo"
    La revisión médica de la empleada Ana García puede tener una vigencia de 1 año. Cuando pasen 5 años, el catálogo tendrá 5 documentos de revisión médica de Ana García, pero al seleccionar los documentos a enviar se quiere que se envíe el de la última revisión médica. Ese es el enlace al documento actual.

### Lista de enlaces

La lista muestra la documentación que hay que contemplar para enviar a los receptores: la combinación de todos los tipos de documento y todos los emisores, exista o no el documento.

En la captura inferior, para el empleado Ana García, el documento DNI es NO VÁLIDO. Puede deberse a dos motivos:

1. Todavía no se ha generado el documento de ese tipo (DNI) y ese emisor (Ana García).
2. El documento existe, pero no es válido para el envío. Normalmente porque no tiene archivo adjunto o está vencido.

Para el caso 1, marca los registros que no tienen el documento generado y pulsa el botón de la cabecera para crearlos de forma masiva.

![](../../docs_assets/images/6YrwVWtDsOJ8cd_5JZ7ow15OyxBk0kAU0Q.png)

### Histórico de un documento

Al entrar en un enlace de documento actual se ve el documento actual y el resto de documentos del histórico de ese tipo de documento y ese emisor:

![](../../docs_assets/images/JOsz2lQr5XXlt-49Cao1w15o3b2Z64baUw.png)

Las tarjetas aparecen por orden de fecha descendente. La primera, con borde resaltado, es el documento con vigencia actual y, por tanto, el que la aplicación propone enviar al receptor.

Pulsa una tarjeta para abrir el documento.
