# Diccionario de Datos: Supply Chain & Logistics Analysis

Este documento define la estructura, los tipos de datos y la relevancia operativa de las principales métricas y entidades generadas en el proyecto.

## 1. Métricas Logísticas y KPIs de Ingeniería
Estas variables son el resultado de la lógica de negocio aplicada en la Capa Silver y los scripts de análisis:

* **`Days_Delay` (Días de Desviación)**: 
    * **Tipo**: `INTEGER`.
    * **Cálculo**: `Days_Shipping_Real` - `Days_Shipping_Scheduled`.
    * **Definición**: Mide la brecha temporal entre la entrega real y la promesa comercial. Valores > 0 indican un retraso operativo.
* **`OTIF%` (On-Time In-Full)**: 
    * **Tipo**: `REAL` (Porcentual).
    * **Definición**: Indicador de nivel de servicio que representa el porcentaje de pedidos entregados a tiempo o antes de la fecha programada.
* **`Late_Delivery_Risk`**: 
    * **Tipo**: `INTEGER` (Binario 0/1).
    * **Definición**: Atributo que identifica órdenes con una probabilidad crítica de incumplimiento según el comportamiento histórico de la ruta o categoría.
* **`Lead_Time_Maximo`**: 
    * **Tipo**: `INTEGER`.
    * **Definición**: El tiempo máximo de tránsito registrado para un país, utilizado para identificar cuellos de botella en la red de distribución.

## 2. Variables Financieras Sanitizadas
Datos transformados para asegurar la integridad de los cálculos de rentabilidad:

* **`Sales`**: Ingresos brutos por orden, convertidos a formato numérico real tras la limpieza de caracteres especiales.
* **`Profit`**: Utilidad neta generada por la transacción.
* **`Profit_Ratio`**: Margen de utilidad por ítem, utilizado para evaluar la viabilidad económica de las rutas logísticas más lentas.

## 3. Entidades del Modelo Estrella
Dimensiones y tablas de hechos que estructuran el repositorio:

* **`Dim_Customer`**: Tabla maestra que contiene el ID único, nombre completo, segmento y ubicación geográfica de los clientes.
* **`Dim_Product`**: Tabla maestra con la descripción del producto, categoría y precio base sanitizado.
* **`Fact_Logistics`**: Tabla de hechos central que vincula las dimensiones con las métricas de ventas y tiempos de envío para reportabilidad de alto desempeño.

---
**Nota sobre la Calidad de Datos**: Todos los campos de texto fueron procesados con encoding **ISO-8859-1** para garantizar la correcta visualización de caracteres regionales.