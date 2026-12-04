# Catálogo de documentos

## Catálogo general de documentos

En el catálogo de documentos están disponibles todos los documentos relacionados con la funcionalidad de PRL, ya sean actuales o del histórico.

La información principal de un documento es el tipo de documento al que está vinculado, ya que la información de ese tipo indica cómo se comporta el documento, básicamente en tres aspectos:

- A qué objeto se vincula: Compañía o Empleado.
- Si requiere un archivo adjunto para ser un documento válido.
- Si tiene control de caducidad.

Además, es importante conocer los distintos estados en los que puede estar un documento:

- **Borrador**: es el estado inicial en el que se crea un documento. En este estado el documento se puede gestionar, pero no se puede enviar al receptor.
- **Aceptado**: en este estado el documento ya puede ser enviado al receptor que lo solicite. A este estado se accede desde un documento en estado borrador al que se aplica el proceso `Aceptar documento`. Además de modificar el estado, este proceso comprueba que se cumplen los requisitos que establece su tipo:
  - Tiene archivo adjunto, si lo requiere.
  - Tiene fecha de caducidad, si lo requiere.
  - Está vinculado a un objeto emisor (empleado o compañía).
- **Obsoleto**: documento cuya fecha de caducidad ha pasado.

Desde el menú principal, dentro del apartado `PRL`, se accede al catálogo de documentos:

![](../../docs_assets/images/HAqystyPPWn9nkIJwo2Miv5oFrAp92TTDg.png)

Desde la lista se puede acceder a cada uno de los documentos:

![](../../docs_assets/images/bO4Dngcxi4iJR6yCIlzVspSBgmbF9Yr9Hg.png)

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

Con el tiempo, documentos que han sido válidos dejan de serlo porque se reemplazan con versiones más recientes del mismo tipo de documento y emisor.

!!! example "Ejemplo"
    La revisión médica de la empleada Ana García puede tener una vigencia de 1 año. Cuando pasen 5 años, el catálogo tendrá 5 documentos de revisión médica de Ana García, pero al seleccionar los documentos a enviar se quiere que se envíe el de la última revisión médica. A esto se le llama enlace al documento actual. Dicho de otra forma, este enlace da el documento vigente de cada tipo de documento para cada uno de los emisores.

La lista de enlaces a documentación actual muestra la documentación que hay que contemplar para enviar a los receptores, es decir, la combinación de todos los tipos de documento y todos los emisores, exista o no el documento.

En la captura inferior se puede ver que, para el empleado Ana García, el documento DNI es NO VÁLIDO. Esto puede deberse a dos motivos:

1. Todavía no se ha generado el documento de ese tipo de documento (DNI) y ese emisor (Ana García).
2. El documento ya existe, pero no es válido para el envío. Normalmente será porque no tiene el archivo adjunto o es un documento vencido.

Para el caso 1, hay un botón en la cabecera que, una vez marcados los registros que no tienen el documento generado, los crea de forma masiva.

![](../../docs_assets/images/6YrwVWtDsOJ8cd_5JZ7ow15OyxBk0kAU0Q.png)

Al entrar en un enlace de documento actual se puede ver el documento actual y el resto de documentos del histórico de ese tipo de documento y ese emisor:

![](../../docs_assets/images/JOsz2lQr5XXlt-49Cao1w15o3b2Z64baUw.png)

Las tarjetas con la información de cada documento aparecen por orden de fecha descendente. La primera, con un borde resaltado, es el documento con vigencia actual y, por tanto, el que la aplicación propone para su envío al receptor.

Pulsando en cada tarjeta se accede al documento en cuestión.
