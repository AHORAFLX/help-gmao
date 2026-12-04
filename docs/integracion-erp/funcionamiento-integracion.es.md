# Funcionamiento integración

Con la integración de AHORA ERP en Bruno GMAO se puede visualizar el stock según los almacenes existentes en el ERP.

Además, se pueden enviar al ERP las Peticiones de Bruno en forma de Partes de trabajo para proseguir su gestión dentro del propio ERP.

!!! warning "Requisito previo"
    Antes de comenzar hay que haber realizado la configuración de la integración descrita en el documento [Configuración de la Integración con AHORA ERP](configuracion-integracion.md).

## Consideraciones previas

**Sincronización unidireccional**

La sincronización de datos entre AHORA ERP y Bruno es generalmente unidireccional. Salvo ciertos procesos específicos, los datos siempre van desde AHORA ERP a Bruno GMAO y las modificaciones que se hagan en Bruno sobre los objetos vinculados no se traspasan al ERP. Además, los datos comunes a ambas aplicaciones aparecen bloqueados en Bruno.

**Limitaciones de configuración**

1. El árbol de familias del ERP debe contener máquinas y materiales en nodos diferentes, ya que al configurar la integración se indica qué niveles del árbol de familias son máquinas y cuáles materiales.
2. Si se activa la sincronización de clientes del ERP, estos deben disponer de plantas, al menos una como centro de trabajo.
3. Si se activa la sincronización de empresas del ERP, estas deben disponer de delegaciones, al menos una como centro de trabajo.

**Limitaciones al enviar Peticiones a Partes del ERP**

1. En Bruno se puede trabajar con los desgloses de stock existentes en el ERP, que son Lotes y Nº de serie a nivel de materiales. No se tienen en cuenta el resto de desgloses del ERP (Embalajes, Propiedades y Ubicaciones).
2. Las Peticiones de Bruno no pueden ser multiactivo, ya que el ERP no dispone de esta posibilidad en sus partes de trabajo.
3. La configuración de partes en el ERP debe ser para trabajar con Cliente y Planta.
4. Los artículos máquina del ERP deben estar vinculados a una planta. Si es una máquina interna, debe existir un cliente y una planta internos.

**Definiciones**

- Al sincronizar Activos, Bruno solo selecciona los artículos máquina configurados como <fh-copy>Unico=1</fh-copy> y <fh-copy>Generico=0</fh-copy>.

## Objetos ERP vs objetos Bruno GMAO

La relación de objetos entre ambas aplicaciones es la siguiente:

![](../../docs_assets/images/p_kXmmDeR1vYQLLiiy_mX9lzIEAmZ9g_pw.png)

![](../../docs_assets/images/b4JXxbTsNC8_cXsOyhgtKZ8s9LlensedXQ.png)

![](../../docs_assets/images/MBy23UpnBAt34FcXmvP6V4Ket7Ju5Jj0NA.png)

Antes de empezar a trabajar hay que comprobar que los datos de estos objetos son correctos en el ERP, para que puedan traspasarse a Bruno de forma correcta.

Los datos compartidos entre ambas aplicaciones aparecen bloqueados en Bruno para que no puedan modificarse. Si hay que cambiarlos, la modificación se realiza desde el ERP y en la siguiente sincronización se actualiza el dato en Bruno.

A continuación se muestra un ejemplo de campos bloqueados en la vista de edición de un activo. Los campos en gris están bloqueados; el resto son únicamente de Bruno y pueden modificarse:

![](../../docs_assets/images/1fjGhtSylnxlMIuIRfHHOOlE7c-S8HBiXA.png)

## Activos vs artículos máquina

Cuando el proceso de integración sincroniza las máquinas, tiene en cuenta el campo <fh-copy>Ajena</fh-copy> de <fh-copy>Articulos_Maquina</fh-copy> del ERP para identificar si el activo es interno o externo.

- Si <fh-copy>Ajena=0</fh-copy> (activo interno), en empresa y centro del activo se indican la empresa y la delegación vinculadas al artículo máquina. Ambos campos se identifican a partir de <fh-copy>IdDelegacion</fh-copy> de <fh-copy>Articulos_Maquina</fh-copy>.
- Si <fh-copy>Ajena=1</fh-copy> (activo externo), en empresa y centro del activo se indican el cliente y la planta vinculados al artículo máquina. Ambos campos se identifican a partir de <fh-copy>IdCliente</fh-copy> de <fh-copy>Articulos_Maquina</fh-copy>.

En cualquiera de los dos casos, en el campo `Generar parte a` se indica la planta vinculada al artículo máquina.

!!! warning "Campo obligatorio en el ERP"
    El campo <fh-copy>IdCliente</fh-copy> de <fh-copy>Articulos_Maquina</fh-copy> debe estar informado en el ERP si se quieren generar partes de trabajo sobre el activo.

## Visualización de stocks

Desde Bruno se puede visualizar el stock de materiales y recambios de los almacenes del ERP:

![](../../docs_assets/images/qV-VJDQ3mlgtplt-MDRW7j1eenOP4Spoyw.png)

Se muestran el stock, el stock pedido y el stock reservado del ERP. Además, se añaden dos columnas propias de Bruno: el stock reservado en OTs de Bruno y el stock disponible del material en el almacén teniendo en cuenta estas reservas. Este dato no está disponible en el ERP.

Si hay materiales con Nº de serie o Lotes, se muestran etiquetados al final de la fila.

![](../../docs_assets/images/cWAfSDsClkMq_xJJnMLVmZpN4r2U8XwGRg.png)

## Talleres

El objeto Taller identifica cada una de las unidades de gestión de mantenimiento. Por ejemplo, se puede distinguir entre un taller en Valencia y otro en Madrid.

En cada taller se identifican los almacenes por defecto que se van a utilizar al trabajar con los partes del ERP. Los Talleres están sincronizados con el ERP.

![](../../docs_assets/images/3fzOWueWosLshFAbpa1fvuQyy3AP3ivH_Q.png)

En la ficha del Activo hay que indicar qué taller realiza por defecto las intervenciones sobre dicho Activo:

![](../../docs_assets/images/pUN2TNAHrSqwF_qxUv4CQQd3hhtfPhD8Xw.png)

En las Peticiones se puede especificar qué Taller gestiona esa orden de trabajo. Este dato es obligatorio si se van a enviar Peticiones a Partes del ERP, ya que el ERP necesita el taller en el Parte para saber qué almacenes intervienen en los movimientos de stock del Parte.

## Reservas de material

Los movimientos y reservas de stock se realizan en los almacenes del ERP a través del parte de trabajo. Este Parte de trabajo se genera en el ERP al finalizar la Petición, por lo que Bruno necesita un sistema de reservas de material que las realice al iniciar el proceso de mantenimiento.

Para ello, las Peticiones disponen de un módulo donde se indica el stock de materiales reservado para cada Petición.

![](../../docs_assets/images/lK9etTVW2iLvhi9sFCCVlrid3qQHFyWXEQ.png)

La introducción de reservas de material en las OTs se puede automatizar a través de las tareas:

![](../../docs_assets/images/xRZBiWXOubbv8l5MD3hY8qJ91MB8YMztGA.png)

!!! note "Nota"
    Para conocer en detalle el funcionamiento de las tareas, consultar el documento [Intervenciones y Tareas](../flujos-de-trabajo/intervenciones-y-tareas.md).

Al asignar la tarea a la Petición, si está activado el parámetro `Reserva de materiales y repuestos al aprobar la solicitud`, cuando la Petición pase de estado Generado a Aprobado se trasladan los materiales de la Tarea a las Reservas de Material de la Petición. En este punto es importante tener informado el Taller en la Petición, ya que así se calcula el almacén en las líneas de reservas en función del almacén operativo del taller.

Las reservas de material de las OTs son temporales: tienen efecto durante la vida de la OT. Una vez validada la OT y generado el Parte de trabajo en el ERP, estas reservas se eliminan y el consumo de material se realiza sobre el consumo real indicado en las acciones de la Petición. Dicho de otra forma, las reservas de material no se traspasan al parte del ERP; lo que se traspasa es el material imputado en las acciones de la Petición.

Las reservas de material de la petición se pueden convertir en un Albarán de Envío del ERP. De esta forma se puede realizar el movimiento desde el almacén de materiales al almacén de taller antes de ejecutar la OT (esto depende del circuito de logística del cliente).

Al añadir líneas de reserva de material se activa la opción `Generar albarán de envío` en el menú de la OT:

![](../../docs_assets/images/IIYFMzgvvW_MoiscCfHjBkqNxBWjrMhDuQ.png)

Esto genera un Albarán de Envío en el ERP en estado Generado, que se muestra asignado a la OT:

![](../../docs_assets/images/s7Xr3VEyn1FWCzP_gAhO4q5oXFGE6EWfMQ.png)

Después, el albarán de envío se actualiza desde el ERP en el momento en que se realiza el traspaso al almacén de taller, que suele ocurrir cuando los técnicos van a recoger el material necesario para la orden. En este paso se indican en el albarán de envío los posibles desgloses del material en cuanto a lotes o Nº de serie.

## Generar parte ERP

!!! warning "Requisitos para generar partes"
    - La generación de partes solo admite OTs de un activo. No es posible hacerlo con una OT multiactivo.
    - Los artículos máquina deben tener stock (<fh-copy>stock=1</fh-copy>) en el ERP para poder generar partes sobre ellos.

Al validar la Petición se visualiza un botón para generar el parte en el ERP.

![](../../docs_assets/images/AD6o5mFqm7ILZnm_DTcBRazZes-8fDHu3w.png)

Una vez generado el parte, el botón permite volver a generarlo o eliminar la OT de Bruno.

Al generar el parte:

- El parte se genera sobre la planta que se visualiza en el campo `Generar parte a`.
- Se indica el taller del ERP vinculado al taller de Bruno que gestiona la OT.
- Se indica el artículo máquina del ERP vinculado al Activo de la Petición de Bruno.
- Se traspasan las líneas de material indicadas en las acciones a las líneas de material del parte del ERP y se eliminan las reservas de material de la OT. Estos consumos se generan sobre el almacén que indique el Taller asignado a la OT.
- Se traspasan las líneas de mano de obra de recursos de tipo empleado de las acciones a las líneas de mano de obra del parte del ERP.
- Se traspasan las líneas de mano de obra de recursos de tipo subcontrata de las acciones a las líneas de trabajos externos del parte del ERP, siempre y cuando el recurso de tipo subcontrata tenga asignado un proveedor sincronizado con los proveedores del ERP.
- Se traspasan los gastos asignados a la petición, siempre y cuando tengan un proveedor asignado que sea un proveedor vinculado al ERP, que en la relación gasto-petición se haya indicado que se traspase al ERP y que el % de traspaso sea mayor que 0.

Una vez generado el Parte del ERP, el circuito continúa en el ERP. Es necesario cerrar los partes de trabajo desde el ERP para completar el circuito de consumos de stock en almacenes.

Si se quiere que el parte se cierre de forma automática al generarlo desde Bruno GMAO, hay que activar el parámetro `Cerrar parte al generarlo`.

## Circuito de stocks ERP vs Bruno

A continuación se muestra el diagrama básico de procesos de stock relacionados con la gestión de mantenimiento. No se incluyen todos los procesos del ERP que actúan sobre stocks. En azul se muestran los procesos del ERP y en morado los de Bruno GMAO.

### Circuito sin albaranes de envío

![](../../docs_assets/images/WUGlAAvAPoawJw4Hqe8uM6V54Zxy2OSZkA.png)

### Circuito con albaranes de envío

![](../../docs_assets/images/cVeNI1RNL2GeMKSCpzDHU0iU-qClPCZtrA.png)
