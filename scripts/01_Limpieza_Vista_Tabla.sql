-- 1. Eliminamos la vista previa para actualizar la estructura
DROP VIEW IF EXISTS A_supply_chain_clean;

-- 2. Creamos la vista con los mapeos de nombres reales
CREATE VIEW A_supply_chain_clean AS
SELECT 
    -- IDs y Claves (Convertidos a INTEGER para el Modelo Estrella)
    CAST("Order Id" AS INTEGER) AS Order_Id,
    CAST("Customer Id" AS INTEGER) AS Customer_Id,
    CAST("Product Card Id" AS INTEGER) AS Product_Id,
    CAST("Category Id" AS INTEGER) AS Category_Id,
    
    -- Atributos de Dimensión (Texto)
    "Product Name",
    "Category Name",
    "Customer Segment",
    "Customer City",
    "Order Region",
    "Order City",
    "Order Country",
    "Delivery Status",
    "Shipping Mode",
    "Order Status",
    "order date (DateOrders)" AS Order_Date,
    
    -- Métricas Financieras (Sanitizadas de Texto a REAL)
    CAST(REPLACE("Sales", ',', '.') AS REAL) AS Sales,
    CAST(REPLACE("Product Price", ',', '.') AS REAL) AS Product_Price,
    CAST(REPLACE("Benefit per order", ',', '.') AS REAL) AS Profit,
    CAST(REPLACE("Order Item Profit Ratio", ',', '.') AS REAL) AS Profit_Ratio,
    CAST(REPLACE("Order Item Discount", ',', '.') AS REAL) AS Discount_Amount,
    CAST(REPLACE("Sales per customer", ',', '.') AS REAL) AS Sales_Per_Customer,
    
    -- Métricas Logísticas (Conversión a INTEGER)
    CAST("Days for shipping (real)" AS INTEGER) AS Days_Shipping_Real,
    CAST("Days for shipment (scheduled)" AS INTEGER) AS Days_Shipping_Scheduled,
    CAST("Late_delivery_risk" AS INTEGER) AS Late_Delivery_Risk,
    
    -- KPI de Ingeniería: Desviación de entrega
    (CAST("Days for shipping (real)" AS INTEGER) - CAST("Days for shipment (scheduled)" AS INTEGER)) AS Days_Delay

FROM DataCoSupplyChainDataset;


SELECT
	"Order Country",
	COUNT(*) AS COUNTRIES
FROM 
	A_supply_chain_clean
GROUP BY "Order Country";