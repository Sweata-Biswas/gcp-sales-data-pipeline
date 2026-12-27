# GCP Sales Data Pipeline

## Project Overview
An end-to-end batch data pipeline built using Google Cloud Platform (GCP), Google Cloud Storage (GCS), BigQuery and SQL.

The project demonstrates raw data ingestion, staging, transformation, data masking and reporting.

## Architecture

Source CSV Files
↓
Google Cloud Storage
↓
BigQuery Staging Layer
↓
BigQuery History Layer
↓
BigQuery Reporting and Masking Views

## GCP Environment

- GCP Project: `varaahi-sweata-v1`
- GCS Bucket: `sales_sweata_v1`
- Staging Dataset: `sales_stg_ds`
- History Dataset: `sales_hist_ds`
- Views Dataset: `sales_views_ds`

## Source Tables

- Customers
- Products
- Stores
- Sales Transactions

## Technologies

- Google Cloud Storage
- BigQuery
- SQL
- Google Cloud SDK
- bq CLI

## Implementation

1. Inspected source CSV files and DIS mapping documents.
2. Created BigQuery datasets and tables.
3. Loaded source CSV files into staging tables.
4. Transformed staging data into typed history tables using SAFE_CAST and TRIM.
5. Created a customer masking standard view.
6. Created a sales reporting standard view using INNER JOINs.
7. Verified table record counts and inspected view outputs.

## Repository Structure

- `architecture/` – Pipeline architecture.
- `docs/` – Project documentation.
- `sql/` – BigQuery SQL scripts.
- `scripts/` – GCP CLI commands.
- `validation/` – Data validation queries.

## Important Design Decisions

- Staging columns were defined as STRING to preserve raw source values.
- SAFE_CAST was used during transformation to avoid query failures caused by invalid values.
- Customer phone numbers were retained as STRING because of inconsistent formatting.
- Standard views were used for masking and reporting.

## Project Status

The batch ingestion, staging, history transformations and two standard views were implemented in the practice environment. Additional production hardening, including automated orchestration, rejected-record handling, idempotency and IAM restrictions, remains future work.

## Disclaimer

This is a self-developed hands-on learning project and is not a production deployment or an official company project.