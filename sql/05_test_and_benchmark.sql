USE InventoryOptimizationDB;
GO

-- Test 1: Parameterized reporting procedure (GROUP BY + HAVING)
EXEC dbo.sp_GetSupplierInventoryReport @MinTotalInventoryValue = 50000;

-- Test 2: Indexed view lookup (uses Unique Clustered Index)
SELECT * FROM dbo.vw_SupplierInventorySummary WITH (NOEXPAND);

-- Test 3: Transactional stock update (SALE of 5 units on ProductID 1)
EXEC dbo.sp_UpdateProductStock @ProductID = 1, @ChangeQty = -5, @TransactionType = 'SALE';

-- Verify the stock decreased and the audit transaction was logged
SELECT ProductID, ProductName, UnitsInStock FROM dbo.ProductsProject WHERE ProductID = 1;
SELECT * FROM dbo.InventoryTransactionsProject;
GO