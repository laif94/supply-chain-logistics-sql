# Supply Chain Analytics: Optimización Logística y Control de Gestión con SQL

## 1. Introducción
Este proyecto desarrolla una solución integral de **Business Intelligence** aplicada a una cadena de suministro global. El objetivo principal es transformar datos transaccionales crudos en un **Modelo Estrella (Star Schema)** optimizado para la medición de KPIs estratégicos, permitiendo una toma de decisiones basada en datos para mejorar la eficiencia operativa.

## 2. El Desafío del Negocio
En operaciones logísticas de alta complejidad, como la gestión de **primera milla**, la falta de visibilidad sobre los retrasos impacta directamente en la satisfacción del cliente y el flujo de caja. Este proyecto resuelve:
* **Inconsistencias de Datos**: Limpieza de formatos de moneda, fechas y corrección de errores de codificación (*encoding*).
* **Visibilidad de Riesgos**: Identificación de pedidos en tránsito con alta probabilidad de retraso.
* **Impacto Financiero**: Cuantificación de las ventas comprometidas en órdenes con demora confirmada.

## 3. Arquitectura de la Solución (Pipeline ETL)
La implementación se estructura en cuatro etapas lógicas para asegurar la integridad y escalabilidad del análisis:

1.  **Limpieza y Sanitización (`01_limpieza.sql`)**: Creación de una **Capa Silver** (Vista) que normaliza tipos de datos (Strings a REAL/INTEGER) y calcula la desviación de entrega (`Days_Delay`).
2.  **Análisis de KPIs Estratégicos (`02_indicadores.sql`)**: Desarrollo de métricas de gestión:
    * **OTIF% (On-Time In-Full)**: Porcentaje de cumplimiento de promesa por región.
    * **Riesgo de Atraso**: Probabilidad estadística de falla por categoría de producto.
    * **Ventas en Riesgo**: Volumen financiero afectado por retrasos logísticos.
3.  **Modelamiento Dimensional (`03_dimensiones.sql`)**: Creación de tablas maestras físicas para **Clientes** y **Productos** para optimizar el rendimiento de las consultas.
4.  **Tabla de Hechos (`04_tabla_hechos.sql`)**: Consolidación de llaves y métricas en una **Fact Table** central, facilitando la conexión con herramientas de visualización como Power BI.

## 4. Stack Tecnológico
* **Motor de Base de Datos**: SQLite.
* **Gestor de Consultas**: DBeaver.
* **Metodología**: Modelamiento Dimensional de Datos (Kimball).

## 5. Instrucciones de Uso
Para replicar este análisis en su entorno local:
1.  Descargue el dataset original de Kaggle: [DataCo Smart Supply Chain](https://www.kaggle.com/datasets/datasetengineer/logistics-and-supply-chain-dataset).
2.  Importe el archivo CSV en DBeaver asegurándose de seleccionar el encoding **ISO-8859-1** para preservar caracteres especiales (tildes/ñ).
3.  Ejecute los scripts de la carpeta `/scripts` en orden correlativo (01 al 04).

## 6. Documentación Adicional
* El **Diccionario de Datos** detallado con las definiciones de cada métrica se encuentra en: [`docs/diccionario_datos.md`](./docs/diccionario_datos.md).

---

**Desarrollado por:** Leopoldo Ibarra - Ingeniero Civil Industrial - Especialista en Análisis de Datos y Control de Gestión.
