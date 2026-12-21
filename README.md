# Multi-Site Inventory & Master Data Reconciliation (T-SQL + Power Query)

## Overview
An automated data-cleaning and inventory reconciliation pipeline built in **T-SQL** and **Excel Power Query (M)** that standardizes inconsistent facility naming across regional depots, removes duplicate scan logs, and flags unit shrinkage or unrecorded overages.

## Business Problem
When multiple distribution hubs submit inventory counts using inconsistent location labels (e.g., `"Orlando Hub "` vs. `"ORL-01"`) and duplicate scan timestamps, manual VLOOKUP/XLOOKUP matching breaks—hiding asset shrinkage and delaying operational audits.

## Solution Architecture
1. **Master Data Normalization (`01_schema.sql` & `03_reconciliation_queries.sql`):** Maps free-text facility labels across ERP snapshots and depot scan logs into standardized master keys (`ORL-01`, `TPA-02`, `ATL-03`, `DAL-04`).
2. **Window-Function Deduplication:** Uses `ROW_NUMBER() OVER (PARTITION BY ... ORDER BY ScanTimestamp DESC)` in T-SQL (and `Table.Distinct` in Power Query) to isolate the latest valid physical count per depot and SKU.
3. **Automated Exception Reporting:** Computes exact unit variances (`Physical_ScanQty - ERP_BookQty`) and categorizes each SKU as `BALANCED`, `SHORTAGE - AUDIT REQUIRED`, or `OVERAGE - UNRECORDED RECEIPT`.
4. **Power Query Companion Script (`power_query_cleanup.m`):** Provides an Excel-native M script for front-line analysts to clean and deduplicate raw CSV exports in one click.

## Tools Used
* **T-SQL / Azure SQL Database** (Common Table Expressions, `ROW_NUMBER()` window functions, conditional normalization)
* **Excel Power Query (M Language)** (Automated text cleaning, conditional column mapping, deduplication)
<img width="1334" height="229" alt="image" src="https://github.com/user-attachments/assets/0a572e34-c447-47c5-894f-d6bb9e63fd5a" />
