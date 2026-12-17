# SMART IDUKA — Database and Reporting Evidence

**Name:** Kwizera Ngendahayo Josias  
**Student ID:** 26135

## Purpose

This folder documents the SMART IDUKA Oracle database implementation, validation, and live analytics work. The evidence includes logical database design, SQL Developer/DBA views, table and constraint verification, data-quality checks, views, and a live dashboard connected to `IDUKAPDB`.

## Problem statement

The retail and invoicing environment needs reliable, consistent, and auditable data for sales analysis. Source records can be duplicated or cancelled, relationships must be enforced, and reporting users need trustworthy summaries without writing complex database queries. The solution should centralize validation rules and expose secure, understandable dashboards.

## Solution and innovation

SMART IDUKA combines Oracle PDB tablespaces and constraints, SQL data-quality tests, reusable views, and an application dashboard. Innovations include:

- A normalized logical model with clearly defined invoice, customer, product, country, and line relationships.
- Constraint and index verification for referential integrity and query performance.
- Data-quality and cleanup checks for duplicates, zero or negative prices, cancellation values, and precision.
- SQL views that convert raw data into reporting-ready datasets.
- A live Oracle-connected analytics dashboard for revenue, country, product, and customer insights.

## Evidence

### 1. Logical ERD (3NF)

![Logical ERD](Phase-III-/Evidence/evidence-01.png)

The logical model shows COUNTRY, CUSTOMER, INVOICE, PRODUCT, and INVOICE_LINE and their cardinalities. It provides the conceptual structure used to create physical tables and keys.

### 2. PDB administration and SQL Developer identity

![PDB administration](Phase-III-/Evidence/evidence-02.png)

The SQL Developer DBA view identifies the `IDUKAPDB` PDB and `JOSIAS_ADMIN` as the administrative user used for verification.

### 3. Tablespace details

![Tablespace details](Phase-III-/Evidence/evidence-03.png)

The screenshot shows the `IDUKA_DATA` tablespace configuration in SQL Developer, including allocation and storage status.

### 4. Referential and delete-behavior tests

![Data tests](Phase-III-/Evidence/evidence-04.png)

The test procedure output demonstrates cascade and no-action behavior for invoice lines and referenced country, customer, and product records.

### 5. Validated constraints

![Constraint list](Phase-III-/Evidence/evidence-05.png)

The constraint catalog confirms primary, foreign, and unique constraints are enabled and validated for the core tables.

### 6. Staged source record count

![Staged records](Phase-III-/Evidence/evidence-06.png)

The staged online-retail dataset contains 108,262 records, establishing the source volume used for loading and analysis.

### 7. Cleaned-column metadata

![Cleaned columns](Phase-III-/Evidence/evidence-07.png)

This metadata view verifies column names, types, lengths, precision, and scale for the cleaned staging table.

### 8. Additional column precision metadata

![Precision metadata](Phase-III-/Evidence/evidence-08.png)

The result verifies the precision and scale of cleaned invoice, customer, and country fields used by reporting.

### 9. Index inventory

![Index inventory](Phase-III-/Evidence/evidence-09.png)

The SQL Developer object browser lists primary-key and supporting indexes for key lookup and join columns.

### 10. Test-table record counts

![Test counts](Phase-III-/Evidence/evidence-10.png)

Initial test records for COUNTRY, CUSTOMER, PRODUCT, and INVOICE are zero, indicating isolated test setup/cleanup.

### 11. User constraints

![User constraints](Phase-III-/Evidence/evidence-11.png)

The constraint query displays enabled and validated constraints across COUNTRY, CUSTOMER, INVOICE, and INVOICE_LINE.

### 12. Data precision and scale

![Data precision](Phase-III-/Evidence/evidence-12.png)

The precision/scale report identifies data types used for the data-quality result set and cleaned staging fields.

### 13. Cancellation, negative quantity, and duplicate review

![Data quality metrics](Phase-III-/Evidence/evidence-13.png)

The report summarizes 9,288 cancelled invoices, 10,624 negative quantities, 2,515 zero-price records, and 101,147 duplicate-review records.

### 14. Reporting views

![Reporting views](Phase-III-/Evidence/evidence-14.png)

SQL Developer shows four reusable reporting views covering country sales, customer invoices, invoice details, and product sales.

### 15. Live dashboard login and top-level analytics

![Live dashboard](Phase-III-/Evidence/evidence-15.png)

The application connects to `IDUKAPDB` as `JOSIAS_ADMIN` and presents monthly revenue and sales by country.

### 16. Live detailed analytics

![Detailed analytics](Phase-III-/Evidence/evidence-16.png)

The dashboard continues with top products and top customers, demonstrating live database-backed reporting.
