USE InventoryOptimizationDB;
GO

-- 1. Parameterized Reporting Procedure (Multi-table JOIN + GROUP BY + HAVING)
CREATE PROCEDURE dbo.sp_GetSupplierInventoryReport
    @MinTotalInventoryValue DECIMAL(18, 2) = 0,
    @Country NVARCHAR(60) = NULL
AS
BEGIN
    SET NOCOUNT ON;

    SELECT
        s.SupplierID,
        s.CompanyName,
        s.Country,
        COUNT(p.ProductID) AS TotalProducts,
        SUM(p.UnitsInStock) AS TotalUnits,
        AVG(p.UnitPrice) AS AvgUnitPrice,
        SUM(CAST(p.UnitsInStock AS DECIMAL(18, 2)) * p.UnitPrice) AS TotalInventoryValue
    FROM dbo.SuppliersProject AS s
    INNER JOIN dbo.ProductsProject AS p
        ON s.SupplierID = p.SupplierID
    INNER JOIN dbo.CategoriesProject AS c
        ON p.CategoryID = c.CategoryID
    WHERE p.IsActive = 1
      AND (@Country IS NULL OR s.Country = @Country)
    GROUP BY s.SupplierID, s.CompanyName, s.Country
    HAVING SUM(CAST(p.UnitsInStock AS DECIMAL(18, 2)) * p.UnitPrice) >= @MinTotalInventoryValue
    ORDER BY TotalInventoryValue DESC;
END;
GO

-- 2. Transactional Inventory Update Procedure (BEGIN TRAN / COMMIT / ROLLBACK)
CREATE PROCEDURE dbo.sp_UpdateProductStock
    @ProductID INT,
    @ChangeQty INT,
    @TransactionType NVARCHAR(20)
AS
BEGIN
    SET NOCOUNT ON;
    BEGIN TRY
        BEGIN TRANSACTION;

        UPDATE dbo.ProductsProject
        SET UnitsInStock = UnitsInStock + @ChangeQty
        WHERE ProductID = @ProductID
          AND (UnitsInStock + @ChangeQty) >= 0;

        IF @@ROWCOUNT = 0
        BEGIN
            THROW 50001, 'Invalid ProductID or insufficient stock for this update.', 1;
        END

        INSERT INTO dbo.InventoryTransactionsProject (ProductID, ChangeQty, TransactionType)
        VALUES (@ProductID, @ChangeQty, @TransactionType);

        COMMIT TRANSACTION;
    END TRY
    BEGIN CATCH
        IF @@TRANCOUNT > 0
            ROLLBACK TRANSACTION;
        THROW;
    END CATCH
END;
GO