# Kafka → Snowflake → dbt Analytics Project

This project shows how streaming data can be transformed into reporting tables using modern data tools.

We simulate an e‑commerce system.

---

## What This Project Does

Data flows like this:

Kafka → Snowflake (RAW JSON tables) → dbt → Clean tables → Reports

---

## Architecture (Simple)

1. Kafka produces event data  
2. Snowflake stores raw JSON data  
3. dbt cleans and transforms data  
4. Final tables are used for reporting  

---

##  Data Used

The project uses 5 types of data:

- Orders — customer purchases  
- Payments — payment details  
- Page Views — website visits  
- Cart Events — add/remove items  
- Customer Updates — customer profile changes  

---

## Snowflake RAW Tables

Kafka data is stored as JSON inside Snowflake tables.

Each RAW table contains:

- `RECORD_CONTENT` → actual data  
- `RECORD_METADATA` → Kafka info  

Example:
