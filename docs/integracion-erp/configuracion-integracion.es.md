# Configuración integración

Esta página explica cómo conectar Bruno con AHORA ERP y qué datos sincronizar. Es el primer paso antes de usar la integración.

!!! warning "Versión requerida"
    Para disponer de esta funcionalidad hay que estar actualizado a la versión 1.5.0.4 o superior. Se puede consultar la versión actual desde el módulo de control de versiones.

![](../../docs_assets/images/RUTDM0FvhGpii-9cMluPaVy14xkgmNXVgg.png)

## Conectar con el ERP

Añade la conexión al ERP en el `webconfig`:

1. Edita el archivo `webconfig`.
2. Añade la cadena de conexión al ERP.

![](../../docs_assets/images/771GU_XLSAEMkfk5e07VnN0M4w64A2OhWQ.png)

## Iniciar la configuración

1. Abre la página de configuración de Bruno y entra en el apartado `Integraciones`.

    ![](../../docs_assets/images/WaqEe3gtDihwYtrTEfxz8RlEt4JhhvqeHw.png)

2. Elige una de las dos opciones de arranque:

    | Opción | Qué hace |
    |---|---|
    | 1 | Realiza los cambios necesarios en la aplicación para poder configurar y visualizar las nuevas funcionalidades. |
    | 2 | Ejecuta la opción 1 e intenta además una primera carga de datos. Usa esta opción cada vez que quieras cargar o refrescar los datos del ERP. |

La primera vez que ejecutas la opción 2 sin datos de integración configurados, se abre la pantalla de parámetros para rellenarlos:

![](../../docs_assets/images/v1xZFu36iPrH4Qs9h0kVw08EmSrM8taqOw.png)

![](../../docs_assets/images/bDEXmrgryiimEk4V-xiM-1DaToCZA5Wung.png)

## Parámetros de integración

Completa los campos que necesites según cómo quieras configurar la integración.

| Campo | Descripción |
|---|---|
| **Familias de materiales a sincronizar** | Aparecen las familias de AHORA ERP y se pueden seleccionar las que corresponden a materiales/recambios. Al seleccionar una familia de un nivel determinado, la aplicación sincroniza los artículos del ERP de ese nivel de familia y de todas sus hijas, y los da de alta como Items (Materiales) en Bruno. |
| **Familias de máquinas (<fh-copy>Articulos_Maquina</fh-copy>) a sincronizar** | Aparecen las familias de AHORA ERP y se pueden seleccionar las que corresponden a artículos máquina. Al seleccionar una familia de un nivel determinado, la aplicación sincroniza los artículos del ERP de ese nivel de familia y de todas sus hijas, y los da de alta como Activos en Bruno. |
| **Departamentos a sincronizar** | Aparecen los departamentos de AHORA ERP y se pueden seleccionar los que se quieren sincronizar. Se sincronizan todos los empleados de AHORA ERP vinculados a esos departamentos y se dan de alta como Recursos de tipo empleado en Bruno. |
| **Sincronizar organizaciones (Sí/No)** | Sincroniza las empresas y delegaciones de AHORA ERP y crea Organizaciones de tipo interno, así como Compañías y Centros de trabajo vinculados en Bruno. |
| **Sincronizar clientes (Sí/No)** | Sincroniza los clientes y plantas de AHORA ERP y crea Organizaciones de tipo externo, así como Compañías y Centros de trabajo vinculados en Bruno. |
| **Clientes a sincronizar** | Permite seleccionar los tipos de cliente del ERP que se quieren sincronizar. |
| **Sincronizar proveedores (Sí/No)** | Sincroniza los proveedores de AHORA ERP que coincidan con los filtros especificados en Proveedores a sincronizar. |
| **Proveedores a sincronizar** | Permite seleccionar los tipos de suministro del ERP. Se sincronizan los proveedores con los tipos de suministro seleccionados. |
| **Sincronizar materiales (Sí/No)** | Activa o desactiva la sincronización de materiales. |
| **Sincronizar máquinas (Sí/No)** | Activa o desactiva la sincronización de activos. |
| **Generar parte en ERP cuando una petición es validada (Sí/No)** | Si se activa, al validar una petición se genera un parte en el ERP donde se vuelcan los datos de consumos de material y tiempos de trabajo. |

## Configurar el servidor vinculado

Hazlo solo si la base de datos del ERP está en una instancia distinta a la de las bases de datos de Bruno. En ese caso, crea en tu instancia un servidor vinculado que apunte al servidor o instancia donde está la base de datos del ERP.

![](../../docs_assets/images/cwi9HElIkBUpNo3b0hmK1KMdSNj0SuHt6A.png)

1. Ve a `Configuración > Integraciones`.
2. Escribe el nombre del servidor vinculado en el apartado correspondiente.

    ![](../../docs_assets/images/nB9Bn9_11jZ1LBedeBLPysG9s1E2yPmlZA.png)

3. Comprueba que el servidor vinculado está definido tanto desde la instancia de Main Data como desde la instancia del ERP.

    ![](../../docs_assets/images/nYCcICjVKoTtlrfjmpFKhG-rymKkV0xeMA.png)
