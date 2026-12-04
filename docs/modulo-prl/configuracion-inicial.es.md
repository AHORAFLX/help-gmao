# Configuración inicial PRL

Esta página explica cómo preparar Bruno para gestionar la documentación de PRL. Síguela una vez, antes de crear o enviar documentos.

## Activar los parámetros

1. Ve a `Configuración > Parámetros` y activa el parámetro `PRL_Activate`.

    ![](../../docs_assets/images/U2uC4C59hijS7wBOLwO5327eNTpvbL6QNg.png)

2. Asigna una configuración de email para que la aplicación pueda enviar a los solicitantes los emails de documentación del módulo de PRL.

    ![](../../docs_assets/images/FwtFeXH1dOxtqq4gmZD-lVW7whBfSlFpew.png)

El administrador puede crear la cuenta de correo desde la configuración de desarrollo:

![](../../docs_assets/images/xs8xnLAa2INd0CsbEnevjm5kGwmJ7rdIzg.png)

![](../../docs_assets/images/Cz8k-j4rNsAJr4z8ceQWf3tuJc7D1JQs4w.png)

Como en cualquier aplicación Flexygo, la cuenta de correo que usa la aplicación para los avisos internos se define en el `webconfig`. Esto aplica tanto al módulo de documentación como a cualquier otra funcionalidad de Bruno GMAO:

![](../../docs_assets/images/hyds_LXbipjsreGZ33Uu_IG1unsJDDwnXQ.png)

## Dar de alta los tipos de documento

Define cada tipo de documento que pueda requerir un solicitante. El tipo establece cómo se comportan los documentos asignados a él.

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

Si activas `Vencimiento`, aparecen estos campos:

| Campo | Descripción |
|---|---|
| **Frecuencia** | Cantidad de periodos que conforman el vencimiento. |
| **Periodo** | Tipo de frecuencia (diario, semanal, mensual, trimestral, anual). |
| **Días previos a notificar** | Cuántos días antes de que venza el documento se quiere que la aplicación avise de la próxima caducidad. |

Los tipos de documento se pueden crear manualmente o mediante una importación de Excel, disponible en el área de administrador en el menú `Importar`.

Desde el nodo del menú principal accedes a la lista de tipos de documento PRL:

![](../../docs_assets/images/vPby4ClvlrNHUIjFT5nbt1UwRE8EbxTLWQ.png)

## Activar empresas internas (emisor de documentación)

Indica sobre qué empresas dependientes de organizaciones internas quieres distribuir documentación.

1. Selecciona una organización interna.
2. Selecciona la compañía que quieres activar y abre su ficha.
3. Marca la opción `PRL`.

    ![](../../docs_assets/images/2DYmNDjbt_olfh0BODcWHbKD7-G2xYWo2Q.png)

4. En el botón `Acciones`, ejecuta el proceso `Generar documentación faltante`. Genera todos los documentos de la empresa que falten, de los tipos de documento vinculados a empresas.

En la parte inferior se muestra la lista de documentos generados:

![](../../docs_assets/images/YK9_Q4sWaa6nU5lUoIhBKMdPlCATJ2bX1A.png)

## Activar empleados (emisor de documentación)

Igual que con las empresas, indica sobre qué empleados quieres emitir documentación para los solicitantes.

![](../../docs_assets/images/1w6F4XJLGM4dNGAcHsPRkuLlzUJroy9Fsw.png)

1. Abre el empleado.
2. Activa la opción `PRL`.
3. Ejecuta el proceso `Generar documentación faltante` desde el botón `Acciones`.

## Activar centros de trabajo externos (receptores de documentación)

Los solicitantes o receptores de documentación son los centros de trabajo vinculados a las organizaciones externas.

1. Abre el centro de trabajo externo.
2. Activa la opción `PRL`.

    ![](../../docs_assets/images/f9DplGU5svzZZq8zZyQoJ2xnkbMvmsggGw.png)

3. Indica el método de transferencia de documentación con el que trabaja ese centro. La opción aparece al activar `PRL`.

    ![](../../docs_assets/images/shg4v5Ajc4GyFalclLsINkQrPwMpJjmr8g.png)

Los dos métodos difieren en la información que hay que introducir.

=== "Email"

    Solo se pide el email de destino al que se debe enviar la documentación.

    ![](../../docs_assets/images/wbYmut4eOhrQg4t2fzH8gvTJ66ZvE5uvqw.png)

=== "Plataforma"

    ![](../../docs_assets/images/YgNojYjdhO7RDek6_wWbQCGfl64QQHuhYQ.png)

    - **Plataforma**: selecciona una de las dadas de alta, o crea una en ese momento con la opción `+`.
    - **Usuario y contraseña**: opcionales, como recordatorio de acceso a la plataforma.
    - **Recurrencia**: si quieres que la aplicación avise de que hay que renovar documentación en la plataforma, indica la frecuencia y las fechas de última y siguiente revisión.

## Habilitar emisores de documentación por centro de trabajo

A cada centro de trabajo externo que solicita documentación hay que indicarle sobre qué emisores se le puede emitir documentación; en nuestro caso, sobre qué empresas y empleados propios. Se hace desde la ficha del centro de trabajo, en los módulos correspondientes:

![](../../docs_assets/images/pGu6t_-1paANb6f4WBwqnIVYykPeuR78bQ.png)

Así, al calcular la documentación faltante solo se tienen en cuenta la compañía que le presta servicios y los empleados de nuestra compañía que acceden a sus instalaciones, y no el resto de empleados.
