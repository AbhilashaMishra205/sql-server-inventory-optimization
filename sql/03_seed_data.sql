USE InventoryOptimizationDB;
GO

INSERT INTO dbo.CategoriesProject (CategoryName)
VALUES
    ('Networking Hardware'),
    ('Cloud Appliances'),
    ('Storage Devices'),
    ('Security Modules');

INSERT INTO dbo.SuppliersProject (CompanyName, ContactName, Country, Email)
VALUES
    ('Apex Silicon Corp', 'Rohan Mehta', 'USA', 'orders@apexsilicon.example'),
    ('Nordic Optics AB', 'Elena Lindqvist', 'Sweden', 'sales@nordicoptics.example'),
    ('Pacific Circuits Ltd', 'Kenji Sato', 'Japan', 'supply@pacificcircuits.example');

INSERT INTO dbo.ProductsProject (ProductName, SupplierID, CategoryID, UnitPrice, UnitsInStock, ReorderLevel)
VALUES
    ('Edge Router X200', 1, 1, 450.00, 120, 20),
    ('Core Switch S900', 1, 1, 1200.00, 40, 10),
    ('NVMe Array 8TB', 2, 3, 680.00, 75, 15),
    ('Fiber Transceiver 100G', 2, 1, 210.00, 250, 50),
    ('HSM Vault Module', 3, 4, 2400.00, 18, 5),
    ('Rack Server Node M4', 3, 2, 3100.00, 30, 8);
GO