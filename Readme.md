# Fund NAV Calculation Pipeline (Medallion Architecture in PostgreSQL)

## Project Overview
This Proof of Concept (POC) project implements an end-to-end **ELT data pipeline** in **PostgreSQL** designed to calculate **Net Asset Value (NAV)**, **Profit & Loss (PnL)**, and **Portfolio Holdings** for investment funds, along with proportional fee and capital allocations per investor.

The data warehouse follows the **Medallion Architecture** (`Bronze` -> `Silver` -> `Gold`) to ensure data traceability, strict schema enforcement, deduplication, and modular financial calculations.

---

## Architecture & Data Flow

```text
[ CSV Source Files ] 
        │  (\copy)
        ▼
[ BRONZE LAYER ]  ──► Raw ingestion (all columns stored as TEXT, no constraints)
        │  (Cleaning, Type Casting, Deduplication via DISTINCT ON)
        ▼
[ SILVER LAYER ]  ──► Normalized relational model (3NF, PK/FK constraints, NUMERIC/DATE types)
        │  (Aggregations, Window Functions, Valuation Joins)
        ▼
[  GOLD LAYER  ]  ──► Business-ready reporting tables:
                      • gold.holding (Portfolio positions as of valuation date)
                      • gold.pnl     (Security-level & fund-level PnL)
                      • gold.nav     (GAV, Admin/Mgmt fees, Expenses & Investor NAV allocation)
```

### Layer Breakdown
1. **Bronze (`bronze.*`)**: Landing zone mirroring raw CSV structures (`funds`, `securities`, `pricing`, `trades`, `expenses`, `investors`, `subs_reds`). Every field is ingested as `TEXT` to prevent load failures.
2. **Silver (`silver.*`)**: Cleansed and normalized layer:
   - Casts strings to exact financial types (`NUMERIC(28, 10)`, `DATE`, `INTEGER`).
   - Handles European/ISO date formats (`DD.MM.YYYY`) and empty strings (`NULLIF`).
   - Deduplicates dimension and fact records using PostgreSQL's `DISTINCT ON`.
   - Enforces referential integrity via `PRIMARY KEY` and `FOREIGN KEY` constraints.
3. **Gold (`gold.*`)**: Aggregated financial mart:
   - **`gold.holding`**: Aggregates trade quantities and calculates accrued interest per fund and security.
   - **`gold.pnl`**: Computes period-over-period unrealized/realized PnL between opening (`op_date`) and closing (`cl_date`) valuation dates.
   - **`gold.nav`**: Uses SQL Window Functions (`SUM() OVER (PARTITION BY fund_id)`) to determine investor ownership percentages and allocate `GAV`, `Expenses`, `Admin Fees (2%)`, `Management Fees (20%)`, and final `NAV`.

---

## 📂 Repository Structure

NAV_project/
├── 01_csv_files
│   ├── 01_funds
│   │   └── funds.csv
│   ├── 02_securities
│   │   └── securities.csv
│   ├── 03_pricing
│   │   └── pricing.csv
│   ├── 04_trades
│   │   └── trades.csv
│   ├── 05_expenses
│   │   └── expenses.csv
│   ├── 06_investors
│   │   └── investors.csv
│   └── 07_subs_reds
│       └── subs_reds.csv
├── 02_data_model_schema
│   └── data_model_schema.sql
├── 03_create_schemas
│   └── create_schemas.sql
├── 04_bronze_transformations
│   ├── 01_create_bronze_schema.sql
│   └── 02_import_data_bronze.sql
├── 05_silver_transformations
│   ├── 01_create_silver_schema.sql
│   ├── 02_data_ingestion_from_bronze.sql
│   └── silver_checks.sql
├── 06_gold_transformations
│   ├── 01_gold_schema.sql
│   ├── 02_holding.sql
│   ├── 03_PNL.sql
│   └── 04_NAV.sql
└── README.md

---

## How to Run

### Prerequisites
- PostgreSQL 14+
- `psql` CLI client
- Linux / macOS environment (or WSL on Windows)


---

## ⚠️ Known POC Assumptions & Future Improvements
- **Currency Handling**: Currently, cross-currency totals are aggregated nominally without FX rate conversion. Adding an `fx_rates` table in `silver` is planned for the next iteration.
- **Trade Direction**: All records in `trades` are currently treated as `BUY` positions.
- **Orchestration**: Can be migrated from Bash to **Apache Airflow** or **dbt** for production scheduling and automated data quality testing.

