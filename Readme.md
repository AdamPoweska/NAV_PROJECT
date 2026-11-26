SQL (PostgreSQL) project simulating financial data processing and quality controls finalized in NAV (Net Asset Value) calculation for Hedge Fund.
Build in 3NF - then denormalized in star schema.
Medalion schema (brozne>silver>gold) for data ingestion (trades, pricing, expenses, subs_reds csv files provided by business users).

The project demonstrates relational database design, data validation, reconciliation, analytical queries, window functions, CTEs and query optimization.

net-asset-value-calculation-sql/
|
|-- README.md
|-- schema/
|   └-- create_tables.sql 
|
|-- csv_files/
|   └-- trades/
|   └-- pricing/
|   └-- expenses/
|   └-- subs_reds/
|
|-- bronze_transformations/
|   └-- trades_data_bronze.sql
|   └-- pricing_data_bronze.sql
|   └-- expenses_data_bronze.sql
|   └-- subs_reds_data_bronze.sql
|
|-- silver_transformations/
|   └-- trades_data_silver.sql
|   └-- pricing_data_silver.sql
|   └-- expenses_data_silver.sql
|   └-- subs_reds_data_silver.sql
|
|-- data/
|   └-- trades.sql
|   └-- holding.sql
|   └-- expenses.sql
|   └-- investors.sql
|   └-- subs_reds.sql
|   └-- securities.sql
|   └-- pricing.sql
|   └-- historical_nav.sql
|
|-- nav_calculations/
|   └-- securities_update_from_pricing.sql # raczej nie bo będzie join secid do price
|   └-- holding_update_from_trades.sql
|   └-- pnl_calculations.sql
|   └-- nav_calculations.sql
|
|-- views/
       └-- nav_reporting_view.sql # jedna wielka tabela dla biznesu do csv / excela
       └-- nav_star_schema.sql # for analysts etc
       └-- nav_vizualization.sql # albo w czymś innym, jakaś grafika

