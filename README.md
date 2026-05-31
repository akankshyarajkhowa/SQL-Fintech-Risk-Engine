# Fintech Transaction Integrity & Risk Engine

An enterprise-scale SQL portfolio project simulating data operations and quality analysis in a high-volume fintech environment.

## Business Impact
This project demonstrates the capability to:
1.  **Ensure Data Integrity:** Automatically audit relational schemas for inconsistencies (orphaned accounts, invalid records).
2.  **Optimize Operations:** Identify merchant category trends to inform resource allocation.
3.  **Proactive Risk Management:** Utilize advanced SQL (Window Functions, CTEs) to detect fraud patterns and anomalies in real-time.

## System Architecture
- **Schema:** Normalized relational model (`Users`, `Accounts`, `Merchants`, `Transactions`).
- **Processing:** SQL-based analytics engine for data quality and behavioral analysis.

## Key Technical Skills
- **Data Engineering:** Designing normalized databases to handle transactional throughput.
- **Analytical SQL:** Mastery of CTEs, Window Functions (`LAG`, `OVER`), and complex JOINS.
- **Data Quality:** Proactive auditing techniques to prevent data corruption.
- **Risk Analysis:** Implementing velocity checks and rolling averages for anomaly detection.

## Understanding the SQL Logic
This project uses advanced SQL constructs to transform raw transactional data into business intelligence:

- **Modularization with CTEs:** I used Common Table Expressions (`WITH` clauses) to separate raw data preparation from final analysis. This makes the code modular, readable, and easier for engineering teams to maintain compared to nested subqueries.
- **Temporal Analysis with Window Functions:** By employing the `LAG()` function, I can access previous row data within a partition (e.g., a specific user's transaction history). This is essential for calculating time deltas between events, which allows for velocity-based fraud detection.
- **Dynamic Risk Stratification with CASE:** Rather than creating multiple filtered queries, I used `CASE` statements to dynamically segment transactions into risk categories. This demonstrates efficiency by enabling multi-tier analysis in a single pass.
- **Data Integrity with JOINS:** By utilizing `LEFT JOIN` combined with `IS NULL` filters, I demonstrate an understanding of referential integrity, quickly flagging "orphaned" records that violate database constraints.

## Step-by-Step Setup Guide

### 1. Prerequisites
- Install a SQL Client (e.g., **DBeaver**, **MySQL Workbench**, or **pgAdmin**).
- Access to a SQL database server (e.g., **MySQL**, **PostgreSQL**, or **SQLite**).

### 2. Database Initialization
1.  Open your SQL Client and connect to your database server.
2.  Create a new database: `CREATE DATABASE fintech_risk;`
3.  Execute the provided `sql/schema.sql` script to create the required tables (`Users`, `Accounts`, `Merchants`, `Transactions`).

### 3. Data Ingestion
Import the CSV files from the `/data` directory into their corresponding tables:
1.  Import `data/users.csv` into the **Users** table.
2.  Import `data/accounts.csv` into the **Accounts** table.
3.  Import `data/merchants.csv` into the **Merchants** table.
4.  Import `data/transactions.csv` into the **Transactions** table.
*Note: Ensure your SQL client maps the CSV headers to the table columns correctly.*

### 4. Running the Analytics
Execute the queries in `sql/analytics.sql` sequentially to generate the risk insights and data quality reports:
1.  Run the **Cohort Analysis** to review transaction volume.
2.  Run the **Data Quality Audit** to identify orphaned accounts.
3.  Run the **Risk & Anomaly Detection** queries to flag high-risk behavior.
