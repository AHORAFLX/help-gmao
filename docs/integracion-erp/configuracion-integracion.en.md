# Integration setup

## Requirements

!!! warning "Required version"
    To use this feature you must be on version 1.5.0.4 or later. You can check the current version from the version control module.

![](../../docs_assets/images/RUTDM0FvhGpii-9cMluPaVy14xkgmNXVgg.png)

## Connection to the ERP

The first step is to add the ERP connection to the `webconfig`. To do this, edit the file and add the connection string:

![](../../docs_assets/images/771GU_XLSAEMkfk5e07VnN0M4w64A2OhWQ.png)

## Starting the setup

To configure the AHORA ERP integration, go to the Bruno configuration page, in the `Integraciones` section:

![](../../docs_assets/images/WaqEe3gtDihwYtrTEfxz8RlEt4JhhvqeHw.png)

There are two options to start configuring the integration:

1. Makes the changes required in the application so that the new features can be configured and viewed.
2. Runs option 1 and also attempts an initial data load. Use this option every time you want to load or refresh data from the ERP.

The first time you run option 2, if the integration data is not configured, the parameters screen opens so you can start filling in the required data:

![](../../docs_assets/images/v1xZFu36iPrH4Qs9h0kVw08EmSrM8taqOw.png)

![](../../docs_assets/images/bDEXmrgryiimEk4V-xiM-1DaToCZA5Wung.png)

## Integration parameters

In the integration setup section you can complete the following fields, depending on how you want to configure the integration:

| Field | Description |
|---|---|
| **Material families to synchronize** | The AHORA ERP families are listed and you can select the ones that correspond to materials/spare parts. When you select a family at a given level, the application synchronizes the ERP items at that family level and all its child families, and creates them as Items (Materials) in Bruno. |
| **Machine families (<fh-copy>Articulos_Maquina</fh-copy>) to synchronize** | The AHORA ERP families are listed and you can select the ones that correspond to machine items. When you select a family at a given level, the application synchronizes the ERP items at that family level and all its child families, and creates them as Assets in Bruno. |
| **Departments to synchronize** | The AHORA ERP departments are listed and you can select the ones you want to synchronize. All AHORA ERP employees linked to those departments are synchronized and created as employee-type Resources in Bruno. |
| **Synchronize organizations (Yes/No)** | Synchronizes AHORA ERP companies and branches and creates internal-type Organizations, as well as linked Companies and Work centers in Bruno. |
| **Synchronize customers (Yes/No)** | Synchronizes AHORA ERP customers and plants and creates external-type Organizations, as well as linked Companies and Work centers in Bruno. |
| **Customers to synchronize** | Lets you select the ERP customer types you want to synchronize. |
| **Synchronize suppliers (Yes/No)** | Synchronizes the AHORA ERP suppliers that match the filters specified in Suppliers to synchronize. |
| **Suppliers to synchronize** | Lets you select the ERP supply types. Suppliers with the selected supply types are synchronized. |
| **Synchronize materials (Yes/No)** | Enables or disables material synchronization. |
| **Synchronize machines (Yes/No)** | Enables or disables asset synchronization. |
| **Generate ERP work report when a request is validated (Yes/No)** | If enabled, validating a request generates a work report in the ERP containing the material consumption and work time data. |

## Linked server

If the ERP database is on a different instance from the Bruno databases, you must create a linked server in our instance that points to the server or instance where the ERP database resides.

![](../../docs_assets/images/cwi9HElIkBUpNo3b0hmK1KMdSNj0SuHt6A.png)

Go to `Configuración > Integraciones` and enter the linked server name in the corresponding section:

![](../../docs_assets/images/nB9Bn9_11jZ1LBedeBLPysG9s1E2yPmlZA.png)

The linked server must be defined both from the Main Data instance and from the ERP instance.

![](../../docs_assets/images/nYCcICjVKoTtlrfjmpFKhG-rymKkV0xeMA.png)
