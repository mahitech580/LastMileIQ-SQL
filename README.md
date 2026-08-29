# LastMileIQ-SQL 🚚

## Last-Mile Delivery Intelligence & Route Analytics

**Author:** Mahendra Kondaveeti
**Database:** PostgreSQL
**Language:** SQL
**License:** MIT

---

## About

LastMileIQ-SQL is a SQL-only analytics project that models and analyzes the complete last-mile delivery lifecycle — from customer order to courier assignment, pickup, routing, multiple stops, traffic, delivery attempts, successful delivery, failure, returns, cost, earnings, and performance.

The project focuses on solving realistic delivery and logistics problems using SQL rather than building a live application.

## Delivery Lifecycle

Customer → Order → Courier Assignment → Pickup → Route → Multiple Stops → Traffic / Distance → Delivery Attempt → Delivered / Failed / Returned → Cost + Earnings + Performance

## What This Project Analyzes

* Delivery speed and reliability
* Best and worst delivery time windows
* Courier performance and workload
* Courier earnings and efficiency
* Route distance and stop efficiency
* Traffic-related delivery delays
* Customer delivery behavior
* Failed and returned deliveries
* Delivery costs and profitability
* High-delay routes and locations
* Delivery risk and operational patterns

## SQL Skills Demonstrated

* Relational database design
* Primary and foreign keys
* Constraints and data integrity
* Complex JOINs
* Subqueries and correlated subqueries
* CTEs and recursive CTEs
* Window functions
* ROW_NUMBER(), RANK(), DENSE_RANK()
* LAG(), LEAD(), NTILE()
* Aggregation and conditional aggregation
* CASE expressions
* Time-series analysis
* Rolling averages and running totals
* Views
* Stored procedures
* Functions
* Triggers
* Transactions
* Indexing
* EXPLAIN and query optimization

## Project Modules

**Delivery Analytics** — Overall delivery performance

**WaitLess Analysis** — Identify faster and slower delivery time windows

**Courier360** — Analyze couriers, workload, earnings, and performance

**RouteIQ** — Analyze routes, distance, stops, traffic, and efficiency

**Customer Analytics** — Analyze customer ordering and delivery behavior

**Cost & Profit Analysis** — Analyze delivery economics and profitability

**Delay Analysis** — Identify patterns behind delivery delays

**Delivery Risk Analysis** — Identify potentially risky deliveries

**Advanced Business Queries** — Solve realistic logistics problems using advanced SQL

## Project Structure

```text
LastMileIQ-SQL/
│
├── README.md
├── LICENSE
├── .gitignore
│
├── 01_database_schema.sql
├── 02_tables.sql
├── 03_constraints.sql
├── 04_sample_data.sql
│
├── 05_basic_analysis.sql
├── 06_joins.sql
├── 07_subqueries.sql
├── 08_ctes.sql
├── 09_window_functions.sql
│
├── 10_delivery_analytics.sql
├── 11_waitless_time_analysis.sql
├── 12_courier360_analytics.sql
├── 13_routeiq_analytics.sql
├── 14_customer_analytics.sql
├── 15_cost_profit_analysis.sql
├── 16_delay_analysis.sql
├── 17_delivery_risk_analysis.sql
│
├── 18_advanced_business_queries.sql
├── 19_views.sql
├── 20_stored_procedures.sql
├── 21_functions.sql
├── 22_triggers.sql
├── 23_transactions.sql
├── 24_indexes.sql
└── 25_query_optimization.sql
```

## Technology

**Database:** PostgreSQL
**Language:** SQL
**Version Control:** Git / GitHub

This repository intentionally contains no Python, JavaScript, web application, API, or dashboard.

The purpose is to demonstrate practical SQL, analytical thinking, relational database design, and query optimization.

## Objective

The project transforms delivery operations data into actionable insights for:

* Courier performance
* Route efficiency
* Delivery speed
* Customer behavior
* Operational risk
* Delivery costs
* Profitability
* Business decision-making

## Analytical Flow

    text
Operational Data
       ↓
Relational Database
       ↓
SQL Analysis
       ↓
Performance Metrics
       ↓
Operational Insights
       ↓
Business Decisions
```

## Author

Mahendra Kondaveeti

B.Tech Computer Science & Engineering

GitHub: https://github.com/mahitech580

## License

This project is licensed under the MIT License.

See the `LICENSE` file for details.
