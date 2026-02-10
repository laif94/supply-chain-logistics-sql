-- ==========================================================
-- SCRIPT 04: CREACIÓN DE TABLA DE HECHOS (FACT TABLE)
-- Objetivo: Consolidar métricas y llaves para análisis rápido.
-- ==========================================================
DROP TABLE IF EXISTS Fact_Logistics;

CREATE TABLE Fact_Logistics AS
SELECT 
    Order_Id,
    Customer_Id,
    Product_Id,
    Order_Date,
    Sales,
    Profit,
    Days_Shipping_Real,
    Days_Delay,
    Late_Delivery_Risk
FROM A_supply_chain_clean;

-- Validación de la Fact Table
SELECT * FROM Fact_Logistics LIMIT 5;