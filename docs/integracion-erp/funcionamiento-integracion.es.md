# Funcionamiento integración

Esta página describe cómo se comparten los datos entre AHORA ERP y Bruno GMAO. Con la integración puedes ver el stock de los almacenes del ERP y enviar las Peticiones de Bruno al ERP como Partes de trabajo para continuar su gestión allí.

!!! warning "Requisito previo"
    Antes de comenzar hay que haber realizado la configuración de la integración descrita en el documento [Configuración de la Integración con AHORA ERP](configuracion-integracion.md).

## Qué debes saber antes de empezar

### Sincronización unidireccional

- Los datos van desde AHORA ERP a Bruno GMAO, salvo ciertos procesos específicos.
- Las modificaciones que se hagan en Bruno sobre los objetos vinculados no se traspasan al ERP.
- Los datos comunes a ambas aplicaciones aparecen bloqueados en Bruno.

### Limitaciones de configuración

1. El árbol de familias del ERP debe contener máquinas y materiales en nodos diferentes, ya que al configurar la integración se indica qué niveles del árbol de familias son máquinas y cuáles materiales.
2. Si se activa la sincronización de clientes del ERP, estos deben disponer de plantas, al menos una como centro de trabajo.
3. Si se activa la sincronización de empresas del ERP, estas deben disponer de delegaciones, al menos una como centro de trabajo.

### Limitaciones al enviar Peticiones a Partes del ERP

1. En Bruno se puede trabajar con los desgloses de stock existentes en el ERP, que son Lotes y Nº de serie a nivel de materiales. No se tienen en cuenta el resto de desgloses del ERP (Embalajes, Propiedades y Ubicaciones).
2. Las Peticiones de Bruno no pueden ser multiactivo, ya que el ERP no dispone de esta posibilidad en sus partes de trabajo.
3. La configuración de partes en el ERP debe ser para trabajar con Cliente y Planta.
4. Los artículos máquina del ERP deben estar vinculados a una planta. Si es una máquina interna, debe existir un cliente y una planta internos.

### Definiciones

- **Activos sincronizados**: Bruno solo selecciona los artículos máquina configurados como <fh-copy>Unico=1</fh-copy> y <fh-copy>Generico=0</fh-copy>.

## Objetos ERP vs objetos Bruno GMAO

La relación de objetos entre ambas aplicaciones es la siguiente:

![](../../docs_assets/images/p_kXmmDeR1vYQLLiiy_mX9lzIEAmZ9g_pw.png)

![](../../docs_assets/images/b4JXxbTsNC8_cXsOyhgtKZ8s9LlensedXQ.png)

![](../../docs_assets/images/MBy23UpnBAt34FcXmvP6V4Ket7Ju5Jj0NA.png)

Antes de empezar a trabajar, comprueba que los datos de estos objetos son correctos en el ERP para que se traspasen bien a Bruno.

Los datos compartidos aparecen bloqueados en Bruno. Para cambiarlos, modifícalos en el ERP: en la siguiente sincronización se actualizan en Bruno.

En la vista de edición de un activo, los campos en gris están bloqueados; el resto son únicamente de Bruno y pueden modificarse:

![](../../docs_assets/images/1fjGhtSylnxlMIuIRfHHOOlE7c-S8HBiXA.png)

## Activos vs artículos máquina

Al sincronizar las máquinas, el proceso consulta el campo <fh-copy>Ajena</fh-copy> de <fh-copy>Articulos_Maquina</fh-copy> del ERP para saber si el activo es interno o externo.

=== "Activo interno (Ajena=0)"

    En empresa y centro del activo se indican la empresa y la delegación vinculadas al artículo máquina. Ambos campos se identifican a partir de <fh-copy>IdDelegacion</fh-copy> de <fh-copy>Articulos_Maquina</fh-copy>.

=== "Activo externo (Ajena=1)"

    En empresa y centro del activo se indican el cliente y la planta vinculados al artículo máquina. Ambos campos se identifican a partir de <fh-copy>IdCliente</fh-copy> de <fh-copy>Articulos_Maquina</fh-copy>.

En ambos casos, el campo `Generar parte a` contiene la planta vinculada al artículo máquina.

!!! warning "Campo obligatorio en el ERP"
    El campo <fh-copy>IdCliente</fh-copy> de <fh-copy>Articulos_Maquina</fh-copy> debe estar informado en el ERP si se quieren generar partes de trabajo sobre el activo.

## Visualización de stocks

Desde Bruno puedes ver el stock de materiales y recambios de los almacenes del ERP:

![](../../docs_assets/images/qV-VJDQ3mlgtplt-MDRW7j1eenOP4Spoyw.png)

Se muestran el stock, el stock pedido y el stock reservado del ERP. Bruno añade dos columnas propias que no existen en el ERP:

- **Stock reservado en OTs de Bruno**.
- **Stock disponible**: el stock del material en el almacén teniendo en cuenta esas reservas.

Los materiales con Nº de serie o Lotes se muestran etiquetados al final de la fila.

![](../../docs_assets/images/cWAfSDsClkMq_xJJnMLVmZpN4r2U8XwGRg.png)

## Talleres

El objeto Taller identifica cada unidad de gestión de mantenimiento. Por ejemplo, se puede distinguir entre un taller en Valencia y otro en Madrid.

Cada taller define los almacenes por defecto que se usan al trabajar con los partes del ERP. Los Talleres están sincronizados con el ERP.

![](../../docs_assets/images/3fzOWueWosLshFAbpa1fvuQyy3AP3ivH_Q.png)

En la ficha del Activo, indica qué taller realiza por defecto las intervenciones sobre ese Activo:

![](../../docs_assets/images/pUN2TNAHrSqwF_qxUv4CQQd3hhtfPhD8Xw.png)

En las Peticiones, indica qué Taller gestiona la orden de trabajo. Este dato es obligatorio si vas a enviar la Petición a un Parte del ERP, porque el ERP necesita el taller para saber qué almacenes intervienen en los movimientos de stock del Parte.

## Reservas de material

Los movimientos y reservas de stock se hacen en los almacenes del ERP a través del parte de trabajo. Ese Parte se genera en el ERP al finalizar la Petición, así que Bruno necesita su propio sistema de reservas al iniciar el proceso de mantenimiento.

### Reservar material en una Petición

Las Peticiones tienen un módulo donde se indica el stock de materiales reservado para cada una.

![](../../docs_assets/images/lK9etTVW2iLvhi9sFCCVlrid3qQHFyWXEQ.png)

Puedes automatizar la introducción de reservas en las OTs mediante tareas:

![](../../docs_assets/images/xRZBiWXOubbv8l5MD3hY8qJ91MB8YMztGA.png)

!!! note "Nota"
    Para conocer en detalle el funcionamiento de las tareas, consultar el documento [Intervenciones y Tareas](../flujos-de-trabajo/intervenciones-y-tareas.md).

Al asignar la tarea a la Petición, si está activado el parámetro `Reserva de materiales y repuestos al aprobar la solicitud`, los materiales de la Tarea pasan a las Reservas de Material de la Petición cuando esta cambia de estado Generado a Aprobado. Para que se calcule bien el almacén de las líneas de reserva, la Petición debe tener informado el Taller: el almacén se toma del almacén operativo del taller.

??? note "Qué pasa con las reservas al generar el parte"
    Las reservas de material de las OTs son temporales: tienen efecto durante la vida de la OT.

    Una vez validada la OT y generado el Parte de trabajo en el ERP, las reservas se eliminan. El consumo de material se realiza sobre el consumo real indicado en las acciones de la Petición.

    Es decir, las reservas no se traspasan al parte del ERP; lo que se traspasa es el material imputado en las acciones de la Petición.

### Generar un albarán de envío

Las reservas de material de la petición se pueden convertir en un Albarán de Envío del ERP. Así puedes mover el material del almacén de materiales al almacén de taller antes de ejecutar la OT (según el circuito de logística del cliente).

1. Añade líneas de reserva de material a la OT. Se activa la opción `Generar albarán de envío` en el menú de la OT.

    ![](../../docs_assets/images/IIYFMzgvvW_MoiscCfHjBkqNxBWjrMhDuQ.png)

2. Ejecuta `Generar albarán de envío`. Se genera en el ERP un Albarán de Envío en estado Generado, que se muestra asignado a la OT.

    ![](../../docs_assets/images/s7Xr3VEyn1FWCzP_gAhO4q5oXFGE6EWfMQ.png)

3. Actualiza el albarán desde el ERP cuando se haga el traspaso al almacén de taller, que suele ocurrir cuando los técnicos recogen el material. En este paso se indican en el albarán los posibles desgloses del material por lotes o Nº de serie.

## Generar parte ERP

!!! warning "Requisitos para generar partes"
    - La generación de partes solo admite OTs de un activo. No es posible hacerlo con una OT multiactivo.
    - Los artículos máquina deben tener stock (<fh-copy>stock=1</fh-copy>) en el ERP para poder generar partes sobre ellos.

Al validar la Petición aparece un botón para generar el parte en el ERP.

![](../../docs_assets/images/AD6o5mFqm7ILZnm_DTcBRazZes-8fDHu3w.png)

Una vez generado el parte, el botón permite volver a generarlo o eliminar la OT de Bruno.

??? example "Qué se traspasa al generar el parte"
    - El parte se genera sobre la planta que se visualiza en el campo `Generar parte a`.
    - Se indica el taller del ERP vinculado al taller de Bruno que gestiona la OT.
    - Se indica el artículo máquina del ERP vinculado al Activo de la Petición de Bruno.
    - Se traspasan las líneas de material indicadas en las acciones a las líneas de material del parte del ERP y se eliminan las reservas de material de la OT. Estos consumos se generan sobre el almacén que indique el Taller asignado a la OT.
    - Se traspasan las líneas de mano de obra de recursos de tipo empleado de las acciones a las líneas de mano de obra del parte del ERP.
    - Se traspasan las líneas de mano de obra de recursos de tipo subcontrata de las acciones a las líneas de trabajos externos del parte del ERP, siempre y cuando el recurso de tipo subcontrata tenga asignado un proveedor sincronizado con los proveedores del ERP.
    - Se traspasan los gastos asignados a la petición, siempre y cuando tengan un proveedor asignado que sea un proveedor vinculado al ERP, que en la relación gasto-petición se haya indicado que se traspase al ERP y que el % de traspaso sea mayor que 0.

Una vez generado el Parte, el circuito continúa en el ERP. Hay que cerrar los partes de trabajo desde el ERP para completar el circuito de consumos de stock en almacenes.

Para que el parte se cierre automáticamente al generarlo desde Bruno GMAO, activa el parámetro `Cerrar parte al generarlo`.

## Circuito de stocks ERP vs Bruno

Los diagramas muestran los procesos básicos de stock relacionados con la gestión de mantenimiento; no incluyen todos los procesos del ERP que actúan sobre stocks. En azul se muestran los procesos del ERP y en morado los de Bruno GMAO.

### Circuito sin albaranes de envío

![](../../docs_assets/images/WUGlAAvAPoawJw4Hqe8uM6V54Zxy2OSZkA.png)

### Circuito con albaranes de envío

![](../../docs_assets/images/cVeNI1RNL2GeMKSCpzDHU0iU-qClPCZtrA.png)
