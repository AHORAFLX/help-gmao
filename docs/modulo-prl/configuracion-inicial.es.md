# Configuración inicial PRL

## Activación de parámetros

Para activar la funcionalidad de gestión de documentación PRL hay que activar el parámetro `PRL_Activate` en `Configuración > Parámetros`.

![](../../docs_assets/images/U2uC4C59hijS7wBOLwO5327eNTpvbL6QNg.png)

Además, hay que asignar una configuración de email para que la aplicación pueda enviar a los solicitantes los emails de documentación del módulo de PRL:

![](../../docs_assets/images/FwtFeXH1dOxtqq4gmZD-lVW7whBfSlFpew.png)

El administrador puede crear la cuenta de correo desde la configuración de desarrollo:

![](../../docs_assets/images/xs8xnLAa2INd0CsbEnevjm5kGwmJ7rdIzg.png)

![](../../docs_assets/images/Cz8k-j4rNsAJr4z8ceQWf3tuJc7D1JQs4w.png)

Por otra parte, como en cualquier aplicación Flexygo, para configurar la cuenta de correo que la aplicación usa para enviar los avisos internos, ya sean del módulo de documentación o de cualquier otra funcionalidad de Bruno GMAO, hay que definir la cuenta de correo en el `webconfig`:

![](../../docs_assets/images/hyds_LXbipjsreGZ33Uu_IG1unsJDDwnXQ.png)

## Alta de tipos de documento

Hay que definir cada tipo de documento que pueda requerir un solicitante. En el tipo de documento se define cómo se comportan los documentos asignados a ese tipo:

![](../../docs_assets/images/t1ew39xP3m5PI5IKECwxDZ_e1lvy4plclg.png)

| Campo | Descripción |
|---|---|
| **Descripción** | Descripción del documento. |
| **Categoría** | Por el momento, únicamente está disponible la categoría documentación PRL. |
| **Adjunto requerido** | Indica que los documentos que se generen deben tener adjunto un archivo (PDF, Word, JPG, etc.) para considerarse válidos para el envío al solicitante. |
| **Deshabilitado** | Se activa para que un tipo de documento deje de aparecer para su uso. |
| **Comentario** | Observaciones informativas sobre el tipo de documento. |
| **Vencimiento** | Indica si el documento tiene un vencimiento que hay que controlar. Si se activa, aparecen nuevos campos (ver más abajo). |
| **Enlace a empleados** | Indica que el documento se enlaza únicamente a empleados. |
| **Enlace a empresas** | Indica que el documento se enlaza únicamente a empresas. |
| **Objeto múltiple** | Indica que el documento se puede enlazar a varias instancias del objeto al que tiene habilitado el enlace. Por ejemplo, si está enlazado a empleados, un mismo documento se puede vincular a varios empleados. |

Si se activa `Vencimiento`, aparecen estos campos:

| Campo | Descripción |
|---|---|
| **Frecuencia** | Cantidad de periodos que conforman el vencimiento. |
| **Periodo** | Tipo de frecuencia (diario, semanal, mensual, trimestral, anual). |
| **Días previos a notificar** | Cuántos días antes de que venza el documento se quiere que la aplicación avise de la próxima caducidad. |

Los tipos de documento se pueden crear manualmente o mediante una importación de Excel, disponible en el área de administrador en el menú `Importar`.

Desde el nodo del menú principal se accede a la lista de tipos de documento PRL:

![](../../docs_assets/images/vPby4ClvlrNHUIjFT5nbt1UwRE8EbxTLWQ.png)

## Activación de empresas internas (emisor de documentación)

Hay que indicar sobre qué empresas dependientes de organizaciones internas se quiere distribuir documentación.

Para ello se selecciona una organización interna, se selecciona la compañía que se quiere activar, se abre su ficha y se marca la opción `PRL`.

![](../../docs_assets/images/2DYmNDjbt_olfh0BODcWHbKD7-G2xYWo2Q.png)

En el botón `Acciones` hay un proceso `Generar documentación faltante`, que genera todos los documentos de la empresa que estén sin generar, de aquellos tipos de documento vinculados a empresas. En la parte inferior se muestra la lista de documentos generados:

![](../../docs_assets/images/YK9_Q4sWaa6nU5lUoIhBKMdPlCATJ2bX1A.png)

## Activación de empleados (emisor de documentación)

Del mismo modo que con las empresas, hay que indicar sobre qué empleados se quiere emitir documentación para los solicitantes.

![](../../docs_assets/images/1w6F4XJLGM4dNGAcHsPRkuLlzUJroy9Fsw.png)

Se accede al empleado en cuestión, se activa la opción `PRL` y se generan los documentos con el proceso `Generar documentación faltante` del botón `Acciones`.

## Activación de centros de trabajo externos (receptores de documentación)

Los solicitantes o receptores de documentación son los centros de trabajo vinculados a las organizaciones externas. Al acceder a un centro de trabajo externo hay que activar la opción `PRL`.

![](../../docs_assets/images/f9DplGU5svzZZq8zZyQoJ2xnkbMvmsggGw.png)

Una vez activada, aparece una opción para indicar el método de transferencia de documentación con el que trabaja ese centro de trabajo:

![](../../docs_assets/images/shg4v5Ajc4GyFalclLsINkQrPwMpJjmr8g.png)

Hay dos opciones disponibles, que difieren en la información a introducir.

### Tipo de transferencia Email

Solo se pide el email de destino al que se debe enviar la documentación.

![](../../docs_assets/images/wbYmut4eOhrQg4t2fzH8gvTJ66ZvE5uvqw.png)

### Tipo de transferencia Plataforma

![](../../docs_assets/images/YgNojYjdhO7RDek6_wWbQCGfl64QQHuhYQ.png)

- Se selecciona una plataforma de las dadas de alta, o se puede dar de alta en ese mismo momento desde la opción `+`.
- Como recordatorio, si se considera conveniente, se indican el usuario y la contraseña para acceder a la plataforma.
- Si se quiere fijar una recurrencia para que la aplicación avise de que hay que renovar documentación en la plataforma, se indican la frecuencia y las fechas de última y siguiente revisión.

### Habilitar emisores de documentación por centro de trabajo

A cada centro de trabajo externo que solicita documentación hay que indicarle sobre qué emisores se le puede emitir documentación; en nuestro caso, sobre qué empresas y empleados propios. Esto se hace desde la ficha del centro de trabajo, en los módulos correspondientes:

![](../../docs_assets/images/pGu6t_-1paANb6f4WBwqnIVYykPeuR78bQ.png)

De esta forma, al calcular la documentación faltante solo se hace sobre la compañía que le presta servicios y sobre los empleados de nuestra compañía que acceden a sus instalaciones, y no sobre el resto de empleados.
