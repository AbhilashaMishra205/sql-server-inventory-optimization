# SQL Server Inventory Optimization & Architecture

A relational database architecture and T-SQL query optimization project built on **SQL Server 2019** using **VS Code (`mssql`)**.

## Schema & Architecture
* **Normalized Tables (`01_schema.sql`):** `CategoriesProject`, `SuppliersProject`, `ProductsProject`, and `InventoryTransactionsProject` with foreign key relationships and `CHECK` constraints.
* **Indexing & Materialized View (`02_indexes_and_views.sql`):**
  * Composite non-clustered covering index (`IX_Products_Supplier_Category_Active`) for supplier/category/active lookups.
  * `SCHEMABINDING` indexed view (`vw_SupplierInventorySummary`) materialized with a unique clustered index.
* **Stored Procedures (`04_stored_procedures.sql`):**
  * `sp_GetSupplierInventoryReport` — parameterized multi-table `JOIN` with `GROUP BY` and `HAVING`.
  * `sp_UpdateProductStock` — ACID-compliant stock update using `BEGIN TRAN` / `COMMIT` / `ROLLBACK`, `TRY...CATCH`, and audit logging.

## Project Structure
```text
sql/
├── 01_schema.sql
├── 02_indexes_and_views.sql
├── 03_seed_data.sql
├── 04_stored_procedures.sql
└── 05_test_and_benchmark.sql