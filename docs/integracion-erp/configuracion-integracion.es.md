# Configuración integración

## Requisitos

!!! warning "Versión requerida"
    Para disponer de esta funcionalidad hay que estar actualizado a la versión 1.5.0.4 o superior. Se puede consultar la versión actual desde el módulo de control de versiones.

![](../../docs_assets/images/RUTDM0FvhGpii-9cMluPaVy14xkgmNXVgg.png)

## Conexión con el ERP

La primera acción a realizar es añadir la conexión correspondiente al ERP en el `webconfig`. Para ello se edita el archivo y se añade la cadena de conexión:

![](../../docs_assets/images/771GU_XLSAEMkfk5e07VnN0M4w64A2OhWQ.png)

## Inicio de la configuración

Para configurar la integración con AHORA ERP hay que ir a la página de configuración de Bruno, al apartado `Integraciones`:

![](../../docs_assets/images/WaqEe3gtDihwYtrTEfxz8RlEt4JhhvqeHw.png)

Hay dos opciones para comenzar a configurar la integración:

1. Realiza los cambios necesarios en la aplicación para poder configurar y visualizar las nuevas funcionalidades.
2. Ejecuta el punto 1 y además intenta realizar una primera carga de datos. Cada vez que se quieran cargar o refrescar los datos del ERP hay que usar esta opción.

La primera vez que se ejecuta el punto 2, si no están configurados los datos de integración, se abre la pantalla de parámetros para empezar a rellenar los datos necesarios:

![](../../docs_assets/images/v1xZFu36iPrH4Qs9h0kVw08EmSrM8taqOw.png)

![](../../docs_assets/images/bDEXmrgryiimEk4V-xiM-1DaToCZA5Wung.png)

## Parámetros de integración

En el apartado de configuración de la integración se pueden completar los siguientes datos, en función de cómo se quiera configurar la integración:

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

## Servidor vinculado

Si la base de datos del ERP está en una instancia distinta a la de las bases de datos de Bruno, hay que crear en nuestra instancia un servidor vinculado que haga referencia al servidor o instancia donde está la base de datos del ERP.

![](../../docs_assets/images/cwi9HElIkBUpNo3b0hmK1KMdSNj0SuHt6A.png)

Hay que ir a `Configuración > Integraciones` y añadir el nombre del servidor vinculado en el apartado correspondiente:

![](../../docs_assets/images/nB9Bn9_11jZ1LBedeBLPysG9s1E2yPmlZA.png)

El servidor vinculado debe indicarse tanto desde el punto de vista de la instancia de Main Data como desde la instancia del ERP.

![](../../docs_assets/images/nYCcICjVKoTtlrfjmpFKhG-rymKkV0xeMA.png)
