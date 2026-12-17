CREATE DATABASE InventoryOptimizationDB;
GO

USE InventoryOptimizationDB;
GO

-- 1. Categories Lookup Table
CREATE TABLE dbo.CategoriesProject (
    CategoryID INT IDENTITY(1,1) PRIMARY KEY,
    CategoryName NVARCHAR(100) NOT NULL UNIQUE
);

-- 2. Suppliers Table
CREATE TABLE dbo.SuppliersProject (
    SupplierID INT IDENTITY(1,1) PRIMARY KEY,
    CompanyName NVARCHAR(150) NOT NULL,
    ContactName NVARCHAR(100) NULL,
    Country NVARCHAR(60) NOT NULL,
    Email NVARCHAR(150) NULL UNIQUE,
    CreatedAt DATETIME2 NOT NULL DEFAULT SYSDATETIME()
);

-- 3. Products Table (normalized with FKs + CHECK constraints)
CREATE TABLE dbo.ProductsProject (
    ProductID INT IDENTITY(1,1) PRIMARY KEY,
    ProductName NVARCHAR(150) NOT NULL,
    SupplierID INT NOT NULL,
    CategoryID INT NOT NULL,
    UnitPrice DECIMAL(10, 2) NOT NULL CHECK (UnitPrice >= 0),
    UnitsInStock INT NOT NULL DEFAULT 0 CHECK (UnitsInStock >= 0),
    ReorderLevel INT NOT NULL DEFAULT 10 CHECK (ReorderLevel >= 0),
    IsActive BIT NOT NULL DEFAULT 1,
    CONSTRAINT FK_Products_Suppliers FOREIGN KEY (SupplierID)
        REFERENCES dbo.SuppliersProject(SupplierID),
    CONSTRAINT FK_Products_Categories FOREIGN KEY (CategoryID)
        REFERENCES dbo.CategoriesProject(CategoryID)
);

-- 4. Inventory Transactions Audit Table (for transactional consistency)
CREATE TABLE dbo.InventoryTransactionsProject (
    TransactionID INT IDENTITY(1,1) PRIMARY KEY,
    ProductID INT NOT NULL,
    ChangeQty INT NOT NULL,
    TransactionType NVARCHAR(20) NOT NULL CHECK (TransactionType IN ('RESTOCK', 'SALE', 'ADJUSTMENT')),
    TransactionDate DATETIME2 NOT NULL DEFAULT SYSDATETIME(),
    CONSTRAINT FK_Transactions_Products FOREIGN KEY (ProductID)
        REFERENCES dbo.ProductsProject(ProductID)
);
GO