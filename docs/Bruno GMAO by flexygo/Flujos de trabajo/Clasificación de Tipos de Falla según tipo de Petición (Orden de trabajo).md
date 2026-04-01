# Clasificación de Tipos de Falla según tipo de Petición (Orden de trabajo)

### 1\. Descripción general

La nueva funcionalidad de clasificación de tipos de falla permite categorizar las averías registradas en el sistema de mantenimiento Bruno GMAO según su naturaleza (por ejemplo: _eléctrica, mecánica, hidráulica_).  
Esta clasificación mejora la trazabilidad de las incidencias y permite que, mediante inteligencia artificial, el sistema pueda recomendar soluciones históricamente aplicadas a averías similares.

El objetivo principal es estructurar la información técnica de las averías , de modo que los datos acumulados se conviertan en conocimiento útil para resolver futuras incidencias.

 *

###  2\. Estructura funcional

La clasificación de las averías se basa en dos niveles:

  

<table><thead><tr><th style="width: 5.571%;">Nivel</th><th style="width: 22.9805%;">Entidad</th><th>Descripción</th><th style="width: 22.2181%;">Ejemplo</th></tr></thead><tbody><tr><td class="fr-highlighted" style="width: 5.571%;">1️⃣</td><td class="fr-highlighted" style="width: 22.9805%;"><strong dir="ltr">Fault Types</strong></td><td class="fr-highlighted" dir="ltr">Tipo de falla general (nivel más alto) y que en ocasiones permita poder realizar una clasificación temprana </td><td class="fr-highlighted" style="width: 22.2181%;">Eléctrica, Mecánica, Hidráulica</td></tr><tr><td class="fr-highlighted" style="width: 5.571%;">2️⃣</td><td class="fr-highlighted" style="width: 22.9805%;"><strong dir="ltr">Fault Categories</strong></td><td class="fr-highlighted" dir="ltr">Clasificación más especifica reservada para diagnosticar el tipo de avería</td><td class="fr-highlighted" style="width: 22.2181%;">Motor, Sensor, Cableado, Transmisión</td></tr></tbody></table>

 

  

Las opciones involucradas las tenemos en la pagina de mantenimiento:

  

![](../../docs_assets/images/RQIoxqMO92W6aV-Kw416aVIgCo4DjkYrig.png)

  

Esta información la podemos habilitar/deshabilitar por cada uno de los tipos de ordenes de trabajo. Para ello accedemos a mantenimiento de Tipos de Solicitud:![](../../docs_assets/images/l-YTt3qOEyaBIWf_Uh-FD0DMaqHipoQy7Q.png)  
  

  1. Indicamos que en este tipo de orden de trabajo habilitamos la clasificación de tipos y categorías de averías y la solución adoptada.
  2. Se visualiza si activamos la opción 1 y hace obligatorio definir la solución adoptada al resolver la orden desde la app de técnicos.

  

En la categorización de fallas podemos asignar la categoría a un tipo de de falla, esto hará que al seleccionar el tipo de fala en la orden de trabajo se filtraran aquellas categorías vinculadas como aquellas que no están vinculadas a ningún tipo de falla:

  

### ![](../../docs_assets/images/EtFvX1IfCSE5yVp_KDnv1CZBdz84rl8jUg.png)

  

###  3\. Integración con órdenes de trabajo

### Registro resultados de una avería desde la web

  

En el caso de que esté habilitada la opción de clasificar resultados en el tipo de orden de trabajo, en la pagina de edición de la orden de trabajo se habilita una sección para indicar esta información:

  

![](../../docs_assets/images/oPKEMpZ5Nw_fi9Haa4IPpEl89frbDIfLTA.png)

### Registro resultados de una avería desde la app de técnicos

  

Cuando el técnico resuelve una orden de trabajo (OT) y el tipo de orden tiene habilitada la opción de clasificar resultados, se añaden los siguientes campos:

<table><thead><tr><th style="width: 30.9353%;">Campo</th><th>Tipo</th><th style="width: 41.8705%;">Descripción</th></tr></thead><tbody><tr><td style="width: 30.9353%;"><strong>Tipo de falla (FaultType)</strong></td><td>Lista desplegable</td><td style="width: 41.8705%;">Clasificación general de la avería</td></tr><tr><td style="width: 30.9353%;"><strong>Categoría (FaultCategory)</strong></td><td>Lista desplegable</td><td style="width: 41.8705%;">Subtipo dentro del tipo general seleccionado</td></tr><tr><td style="width: 30.9353%;"><strong>Solución aplicada</strong></td><td>Texto libre</td><td style="width: 41.8705%;">Descripción de la acción correctiva realizada</td></tr></tbody></table>

 

> Ejemplo:  
> Tipo de falla: _Eléctrica_  
>  Categoría: __Sensor de temperatura_ _  
> Solución: _Sustitución del sensor dañado y recalibración del sistema._

###   

###  4. Búsqueda y análisis histórico

En la sección de Histórico de averías , el usuario podrá filtrar por:

  * Tipo de falla

  * Categoría

  * Tipo de activo o área

  *   

El sistema mostrará las soluciones aplicadas anteriormente en averías similares.  
En versiones futuras, este módulo se integrará con el componente de IA de recomendación , que propondrá automáticamente las soluciones más frecuentes o exitosas en casos equivalentes.

 *

###  5\. Relación con los activos

Para mantener la flexibilidad del sistema:

  * Los tipos de falla se definen a nivel global (válidos para todos los activos).

  * Opcionalmente, las categorías y subcategorías pueden asociarse a tipos de activo o áreas (por ejemplo, "Eléctrica → Motor" solo disponible para equipos del área de horno).

Esto permite una configuración adaptable:

  * Granularidad baja : solo se usa el tipo de falla principal (ideal para fases iniciales).

  * Granularidad alta : se habilitan categorías y subcategorías específicas por área o tipo de equipo.

 *

<table style="color: rgb(184, 49, 47);"><tbody><tr><td data-del-cell="true"></td><td data-del-cell="true"></td><td></td></tr></tbody></table>

 

 *

###  6. Beneficios funcionales

  * ? Análisis predictivo: facilita la detección de patrones de fallas recurrentes.

  * ? Aprendizaje organizativo: el sistema “recuerda” soluciones pasadas efectivas.

  * ? Indicadores de mantenimiento: permite agrupar estadísticas por tipo de falla.

  * ⚡ Agilidad en diagnóstico: el técnico puede consultar soluciones previas directamente desde la OT.

 *