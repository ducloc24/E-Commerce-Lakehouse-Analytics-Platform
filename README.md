# E-Commerce Lakehouse Analytics Platform

## Overview

This project demonstrates an end-to-end modern data lakehouse architecture for e-commerce analytics.

The platform ingests raw CSV data into MinIO, transforms and stores data in Apache Iceberg tables using Apache Spark, performs data modeling with dbt, orchestrates workflows using Apache Airflow, and delivers business insights through Oracle Data Warehouse and Power BI dashboards.

The project follows a medallion-style architecture:

Raw Layer → Staging Layer → Dimension / Fact Layer → Mart Layer

---

## Architecture

```text
CSV Files
    │
    ▼
MinIO (Landing Zone)
    │
    ▼
Apache Spark
    │
    ▼
Iceberg Raw Tables
    │
    ▼
dbt Transformations
    │
    ├── Staging Layer
    │
    ├── Dimension Layer
    │
    ├── Fact Layer
    │
    ▼
Business Mart Layer
    │
    ▼
Oracle Data Warehouse
    │
    ▼
Power BI Dashboard
```

Workflow orchestration is managed by Apache Airflow.

---

## Technology Stack

### Storage

* MinIO
* Apache Iceberg

### Data Processing

* Apache Spark 3.3
* dbt

### Query Engine

* Trino

### Metadata

* Hive Metastore
* MariaDB

### Orchestration

* Apache Airflow

### Data Warehouse

* Oracle Database XE

### Visualization

* Power BI

### Infrastructure

* Docker
* Docker Compose

---

## Dataset

The project uses an E-Commerce Sales dataset containing:

### Customers

```text
customer_id
first_name
last_name
address
email
phone_number
```

### Orders

```text
order_id
order_date
customer_id
total_price
```

### Products

```text
product_id
product_name
category
price
supplier_id
```

### Order Items

```text
order_item_id
order_id
product_id
quantity
price_at_purchase
```

### Suppliers

```text
supplier_id
supplier_name
contact_name
address
phone_number
email
```

### Payments

```text
payment_id
order_id
payment_method
amount
transaction_status
```

### Reviews

```text
review_id
product_id
customer_id
rating
review_text
review_date
```

### Shipments

```text
shipment_id
order_id
shipment_date
carrier
tracking_number
delivery_date
shipment_status
```

---

## Data Lakehouse Layers

### Raw Layer

Raw data loaded directly from CSV files.

Examples:

```text
raw.customers
raw.orders
raw.products
raw.order_items
raw.payments
raw.reviews
raw.shipments
raw.suppliers
```

---

### Staging Layer

Basic data standardization.

Examples:

```text
stg_customers
stg_orders
stg_products
stg_order_items
stg_payments
stg_reviews
stg_shipments
stg_suppliers
```

---

### Dimension Layer

Business dimensions.

#### dim_customer

```text
customer_id
full_name
email
phone_number
```

#### dim_product

```text
product_id
product_name
category
price
```

#### dim_supplier

```text
supplier_id
supplier_name
contact_name
```

---

### Fact Layer

#### fact_sales

```text
order_id
customer_id
product_id
quantity
revenue
order_date
```

#### fact_payment

```text
payment_id
order_id
payment_method
amount
transaction_status
```

---

### Mart Layer

#### mart_sales_daily

Daily sales aggregation.

```text
order_date
total_orders
total_quantity
total_revenue
```

#### mart_product_performance

Product performance metrics.

```text
product_id
product_name
category
total_quantity
total_revenue
```

#### mart_customer_value

Customer lifetime value analysis.

```text
customer_id
full_name
total_orders
lifetime_value
```

---

## Airflow DAGs

### oracle_to_iceberg

Loads source data into Iceberg Raw tables.

```text
CSV
↓
Spark
↓
Iceberg Raw
```
### iceberg_to_oracle

Exports business mart tables from Iceberg into Oracle.

```text
Iceberg Mart
↓
Spark
↓
Oracle DTM
```

---

## Power BI Dashboard

The dashboard provides:

### Executive KPIs

* Total Revenue
* Total Orders
* Total Customers
* Average Order Value

### Sales Analysis

* Revenue Trend
* Revenue by Category
* Top Products by Revenue
* Top Customers by Lifetime Value

### Interactive Filters

* Date
* Category
* Product

---

## Example Dashboard

### Executive Dashboard

<img width="1446" height="809" alt="Screenshot 2026-06-16 103209" src="https://github.com/user-attachments/assets/1232912d-f7cb-42f0-9a6b-dc4720e0e445" />

### Airflow Pipeline

<img width="1904" height="940" alt="Screenshot 2026-06-16 135641" src="https://github.com/user-attachments/assets/01573a52-a2b2-4465-8bfd-4651e1ffe3de" />


### Trino Query
<img width="1915" height="1005" alt="image" src="https://github.com/user-attachments/assets/710a89ae-d74d-4d28-a0ba-d133df4d3301" />



---

## Running The Project

### Start Infrastructure

```bash
docker compose up -d
```

### Verify Services

```bash
Airflow      : http://localhost:8080
MinIO        : http://localhost:9001
Trino        : http://localhost:8088
Oracle XE    : localhost:1521
```

### Run dbt

```bash
dbt run
```

### Trigger Airflow DAG

```text
oracle_to_iceberg

iceberg_to_oracle
```

---

## Key Features

* Modern Data Lakehouse Architecture
* Apache Iceberg Table Format
* Hive Metastore Integration
* Trino SQL Analytics
* dbt Data Modeling
* Airflow Workflow Orchestration
* Oracle Data Warehouse Integration
* Power BI Business Dashboard
* Dockerized Deployment

---

## Future Improvements

* Kafka Real-time Streaming
* CDC from Oracle
* Data Quality Validation with Great Expectations
* Incremental dbt Models
* SCD Type 2 Dimensions
* Real-time Analytics Dashboard

---

## Author

Data Engineering Portfolio Project

Built with:

Apache Airflow • Apache Spark • Apache Iceberg • Trino • dbt • Oracle • Power BI • Docker
