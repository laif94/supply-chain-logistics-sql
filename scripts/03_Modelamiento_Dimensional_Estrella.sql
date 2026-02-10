-- ==========================================================
-- SCRIPT 03: MODELAMIENTO DIMENSIONAL (ESQUEMA ESTRELLA)
-- Objetivo: Crear tablas físicas y visualizar resultados.
-- ==========================================================

-- 1. Dimensión de Clientes
DROP TABLE IF EXISTS Dim_Customer; -- Limpiamos antes de crear para evitar errores
CREATE TABLE Dim_Customer AS
SELECT DISTINCT 
    CAST("Customer Id" AS INTEGER) AS Customer_Id,
    "Customer Fname" || ' ' || "Customer Lname" AS Full_Name,
    "Customer Segment",
    "Customer City",
    "Customer Country"
FROM DataCoSupplyChainDataset;

-- Visualización de Clientes
SELECT * FROM Dim_Customer LIMIT 10;

-- 2. Dimensión de Productos
DROP TABLE IF EXISTS Dim_Product;
CREATE TABLE Dim_Product AS
SELECT DISTINCT 
    CAST("Product Card Id" AS INTEGER) AS Product_Id,
    "Product Name",
    "Category Name",
    CAST(REPLACE("Product Price", ',', '.') AS REAL) AS Base_Price
FROM DataCoSupplyChainDataset;

-- Visualización de Productos
SELECT * FROM Dim_Product LIMIT 10;