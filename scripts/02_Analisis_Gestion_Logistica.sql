-- ==========================================================
-- INDICADOR 1: CUMPLIMIENTO DE PROMESA (OTIF %)
-- Objetivo: Medir el porcentaje de pedidos entregados a tiempo o antes.
-- ==========================================================
SELECT 
    "Order Region",
    COUNT(*) AS Total_Pedidos,
    ROUND(100.0 * SUM(CASE WHEN Days_Delay <= 0 THEN 1 ELSE 0 END) / COUNT(*), 2) AS Porcentaje_OTIF
FROM A_supply_chain_clean
GROUP BY 1
ORDER BY Porcentaje_OTIF ASC;

-- ==========================================================
-- INDICADOR 2: EXPOSICIÓN AL RIESGO DE ATRASO
-- Objetivo: Determinar la probabilidad de retraso por categoría de producto.
-- ==========================================================
SELECT 
    "Category Name",
    COUNT(*) AS Total_Pedidos,
    ROUND(AVG("Late_Delivery_Risk") * 100, 2) AS Probabilidad_Atraso_Pct,
    ROUND(AVG("Days_Delay"), 1) AS Promedio_Dias_Desviacion
FROM A_supply_chain_clean
GROUP BY "Category Name"
HAVING COUNT(*) > 50 
ORDER BY Probabilidad_Atraso_Pct DESC;

-- ==========================================================
-- INDICADOR 3: VALOR CRÍTICO EN TRÁNSITO
-- Objetivo: Cuantificar las ventas comprometidas en pedidos actualmente atrasados.
-- ==========================================================
SELECT 
    "Shipping Mode",
    COUNT(*) AS Pedidos_Atrasados,
    ROUND(SUM(Sales), 2) AS Ventas_en_Riesgo_USD,
    ROUND(AVG(Profit_Ratio) * 100, 2) AS Margen_Promedio_Afectado
FROM A_supply_chain_clean
WHERE Days_Delay > 0
GROUP BY 1
ORDER BY Ventas_en_Riesgo_USD DESC;

-- ==========================================================
-- INDICADOR 4: LEAD TIME PROMEDIO POR PAÍS
-- Objetivo: Evaluar la velocidad de entrega real vs. la capacidad logística instalada.
-- ==========================================================
SELECT
    "Order Country",
    ROUND(AVG(Days_Shipping_Real), 2) AS Dias_Promedio_Entrega,
    MAX(Days_Shipping_Real) AS Lead_Time_Maximo
FROM A_supply_chain_clean
GROUP BY 1
ORDER BY Dias_Promedio_Entrega DESC
LIMIT 10;