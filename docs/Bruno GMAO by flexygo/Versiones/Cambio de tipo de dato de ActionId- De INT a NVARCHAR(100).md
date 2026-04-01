# Cambio de tipo de dato de ActionId: De INT a NVARCHAR(100)

### Resumen 

Este documento detalla la migración del campo `ActionId` desde un tipo de dato `INT` autoincremental a `NVARCHAR(100)` basado en GUIDs. Esta actualización mejora significativamente la sincronización de datos en entornos offline y elimina conflictos de identificadores en aplicaciones móviles desconectadas.

 *

### Motivación del Cambio

### Problema Original

En el sistema GMAO, las aplicaciones móviles de técnicos funcionan en modo offline , permitiendo crear acciones (`Actions`) sin conexión a la base de datos central. El esquema anterior utilizaba:
    
    
    ActionId INT IDENTITY(1,1) PRIMARY KEY
    

Conflictos identificados:

  1. Colisiones de IDs : Múltiples técnicos trabajando offline generaban `ActionId` locales que colisionaban al sincronizar.
  2. Lógica de reasignación compleja : El stored procedure `pOfflineTecnicosReturnData` contenía un bucle `WHILE` que reasignaba IDs durante la sincronización, incrementando la complejidad y riesgo de errores.
  3. Problemas de integridad referencial : Las tablas relacionadas (`ActionsItems`, `ActionsLabor`, `ActionsTasks`, etc.) debían actualizarse en cascada durante la reasignación.
  4. Dificultad para debugging : Los IDs numéricos reasignados dificultaban el seguimiento de acciones específicas entre entornos local y servidor.

### Solución Adoptada

Cambiar `ActionId` a `NVARCHAR(100)` con GUIDs (Globally Unique Identifiers) :
    
    
    ActionId NVARCHAR(100) PRIMARY KEY
    

Ventajas:

✅ Unicidad global : Los GUIDs generados localmente son únicos sin coordinación con el servidor  
✅ Sincronización simplificada : No requiere reasignación de IDs  
✅ Integridad referencial automática : Las relaciones se mantienen con el mismo ID original  
✅ Escalabilidad : Múltiples dispositivos pueden generar acciones simultáneamente sin conflictos  
✅ Trazabilidad : Un ActionId específico es rastreable desde su creación hasta el servidor

 *

### Cambios Implementados

### 1\. Esquema de Base de Datos

Tablas modificadas (7):

  * `Actions` (tabla principal)
  * `ActionsItems`
  * `ActionsItems_Ubic`
  * `ActionsLabor`
  * `ActionsTasks`
  * `ActionsTasksInputs`
  * `Action_Tasks` (tabla de configuración)

Stored Procedures modificados (4+):

  * `pOfflineTecnicosReturnData` \- Cambio crítico : Eliminada toda la lógica de reasignación
  * `pOfflineTecnicosSendData`
  * `pInOffline_Requests_GetData`
  * Otros SPs con referencias a ActionId

Ejemplo de cambio en Actions:
    
    
     -- ANTES

```sql
ALTER TABLE Actions
    ALTER COLUMN ActionId INT NOT NULL;
     
    -- DESPUÉS
    ALTER TABLE Actions
    ALTER COLUMN ActionId NVARCHAR(100) NOT NULL;
    

### 2\. Código Backend (C#)

Archivos modificados (2):

  * `ERPIntegration.cs` \- Actualización de tipos de datos
  * `Task_Inputs.cs` \- Manejo de ActionId como string

Ejemplo:
    
    
     // ANTES
    int actionId = Convert.ToInt32(row["ActionId"]);
     
    // DESPUÉS
    string actionId = row["ActionId"].ToString();
    

### 3\. Código Frontend (JavaScript)

Archivos modificados (8+ en`GMAOFlex/offline/js/tecnicos/`):

  * `request.js` \- Generación de GUIDs con `flexygo.utils.GUID()`
  * `item.js` \- Actualización de consultas SQL
  * `stock.js` \- Corrección de WHERE clauses
  * `labor.js` \- Ajustes en filtros
  * Y otros archivos relacionados

Ejemplo de cambio crítico:
    
    
     // ANTES - ActionId generado por servidor
    let ActionId = await flexygo.sql.getValue('SELECT MAX(ActionId) + 1 FROM Actions');
     
    // DESPUÉS - ActionId generado localmente como GUID
    let ActionId = flexygo.utils.GUID(); sql.push(['INSERT INTO Actions(ActionId, ...) VALUES(?,...)'], [ActionId, ...]);
    

Corrección de consultas SQL:
    
    
     // ANTES (incorrecto con NVARCHAR)
    sql.push([`UPDATE Actions SET ... WHERE ActionId=${ActionId}`]);
     
    // DESPUÉS (correcto con comillas)
    sql.push([`UPDATE Actions SET ... WHERE ActionId='${ActionId}'`]);
    

###   

### Scripts de Migración
```

Se han desarrollado dos scripts SQL para ayudar a identificar las posibles personalizaciones afectadas. 
    
    
    Ambos artículos están adjuntos y se pueden encontrar al final de este artículo.

  

### Script 1: AnalyzeActionIdInAllTables.sql

  

Propósito: Análisis de integridad de referencias a `{{ActionId}}` en configuraciones JSON/SQL.

Funcionalidad:

  * Escanea 34 tablas de configuración del sistema Flexygo
  * Analiza ~120 columnas que pueden contener referencias a ActionId
  * Detecta usos incorrectos de `{{ActionId}}` sin comillas apropiadas

Patrones validados como correctos:

  1. `'{{ActionId}}'` \- Comillas simples en SQL
  2. `/'{{ActionId}}'/` \- Patrones regex
  3. `\'{{ActionId}}\'` \- Comillas escapadas en JavaScript
  4. `"{{ActionId}}"` \- Comillas dobles en HTML

Ejemplo de detección:

Si en la tabla `Objects_Properties_Dependencies` existe:
    
    
    -- SQLValue contiene (INCORRECTO):
    WHERE ActionId={{ActionId}}
     
    -- El script lo detecta porque falta:
    WHERE ActionId='{{ActionId}}'
    
    

  

Prioridades:

  * ALTA : Columnas SQL críticas (`SQLValue`, `SQLSentence`, etc.)
  * MEDIA : Columnas de presentación (`Body`, `Template`, etc.)

Columnas analizadas por tabla:

  * `Navigation_Nodes`: Params, ReportWhere, ObjectWhere, Defaults, SQLSentence, BadgeSQL, SQLEnabled
  * `Objects_Properties_Dependencies`: SQLValue, SQLComboSentence, SQLComboFilter
  * `Objects_Templates`: Body, Header, Footer, Empty, WhereSentence
  * `Processes`: Code, ReportWhere, ObjectWhere, Defaults
  * Y 30 tablas más...

Uso:
    
    
     # Ejecutar análisis
    sqlcmd -S SERVIDOR -d GMAO_HIDROWATER_IC -i AnalyzeActionIdInAllTables.sql 
    
    # O desde SQL Server Management Studio
    USE GMAO_HIDROWATER_IC; GO
    -- Abrir y ejecutar AnalyzeActionIdInAllTables.sql
    

 *

### Script 2: UpdateConfTablesActionId.sql

Propósito: Actualización automática del tipo de dato de `ActionId` en tablas de configuración personalizadas (`Conf_*`).

Funcionalidad:

El script busca y actualiza automáticamente todas las tablas de configuración personalizadas que tienen una columna `ActionId`:

  1. Identifica tablas relacionadas : Encuentra todas las tablas con Foreign Key a `Actions.ActionId`
  2. Busca tablas Conf_ : Para cada tabla relacionada, busca si existe una tabla `Conf_[NombreTabla]`
  3. Verifica columna ActionId : Comprueba si la tabla Conf_ tiene columna ActionId y su tipo actual
  4. Actualiza tipo de dato : Cambia `ActionId INT` a `ActionId NVARCHAR(100)`

Proceso de actualización:
    
    
     -- Para cada tabla Conf_* encontrada con ActionId:
    
    1. DROP de Foreign Keys que apuntan a ActionId
    
    2. ALTER COLUMN ActionId de INT a NVARCHAR(100)
    
    3. RECREATE de Foreign Keys con nuevo tipo de dato
    

Ejemplo de ejecución:

Si existe la tabla `Conf_ActionsItems` con:
    
    

```sql
CREATE TABLE Conf_ActionsItems (    ActionId INT NOT NULL,    LineId INT NOT NULL,    ItemId INT,    CONSTRAINT FK_Conf_ActionsItems_Actions         FOREIGN KEY (ActionId) REFERENCES Actions(ActionId) );
    

El script automáticamente:

  1. Detecta `Conf_ActionsItems` relacionada con `ActionsItems`
  2. Verifica que tiene columna `ActionId INT`
  3. Elimina `FK_Conf_ActionsItems_Actions`
  4. Convierte columna a `ActionId NVARCHAR(100)`
  5. Recrea `FK_Conf_ActionsItems_Actions` con el nuevo tipo

Tablas procesadas:

  * `Conf_Actions`
  * `Conf_ActionsItems`
  * `Conf_ActionsItems_Ubic`
  * `Conf_ActionsLabor`
  * `Conf_ActionsTasks`
  * `Conf_ActionsTasksInputs`
  * Y cualquier otra tabla `Conf_*` personalizada que tenga `ActionId`

Uso:
    
    
     # Ejecutar actualización en base de datos objetivo
    sqlcmd -S SERVIDOR -d GMAO_HIDROWATER_IC -i UpdateConfTablesActionId.sql -o resultado.txt 
    # Ver resultado
    cat resultado.txt
    

  

⚠️Notas importantes:

  * El script solo procesa tablas `Conf_*` que ya existen
  * Detecta automáticamente qué tablas necesitan actualización
  * Maneja correctamente las Foreign Keys (elimina y recrea)
  * Es seguro ejecutarlo múltiples veces (no modifica si ya está actualizado)

### Consideraciones Importantes

### Rendimiento

Impacto en índices:

  * Los índices sobre `ActionId NVARCHAR(100)` ocupan más espacio que `INT`
  * Recomendación: Monitorear rendimiento de JOINs en tablas grandes
  * Beneficio: Eliminación de bucle de reasignación compensa el overhead

Estimación de impacto:
    
    
     -- Tamaño por registro
    INT: 4 bytes NVARCHAR(100): ~76 bytes (38 caracteres GUID típico)
     
    -- Para 100,000 acciones:
    INT: ~400 KB NVARCHAR(100): ~7.6 MB
    

###
```