USE InventoryOptimizationDB;
GO

-- Composite Non-Clustered Index for fast filtering by Supplier + Category + active products
CREATE NONCLUSTERED INDEX IX_Products_Supplier_Category_Active
ON dbo.ProductsProject (SupplierID, CategoryID, IsActive)
INCLUDE (ProductName, UnitPrice, UnitsInStock);
GO

-- Indexed View (requires SCHEMABINDING + COUNT_BIG(*) in SQL Server)
CREATE VIEW dbo.vw_SupplierInventorySummary
WITH SCHEMABINDING
AS
SELECT
    s.SupplierID,
    s.CompanyName,
    COUNT_BIG(*) AS ProductCount,
    SUM(p.UnitsInStock) AS TotalUnitsInStock,
    SUM(CAST(p.UnitsInStock AS DECIMAL(18, 2)) * p.UnitPrice) AS TotalInventoryValue
FROM dbo.SuppliersProject AS s
INNER JOIN dbo.ProductsProject AS p
    ON s.SupplierID = p.SupplierID
GROUP BY s.SupplierID, s.CompanyName;
GO

-- Materialize the Indexed View with a Unique Clustered Index
CREATE UNIQUE CLUSTERED INDEX IX_vw_SupplierInventorySummary_SupplierID
ON dbo.vw_SupplierInventorySummary (SupplierID);
GO