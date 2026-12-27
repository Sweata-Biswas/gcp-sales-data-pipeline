# GCP Sales Data Pipeline Architecture

## Pipeline Flow

Source CSV Files
        |
        v
Google Cloud Storage
        |
        v
BigQuery Staging Layer
        |
        v
BigQuery History Layer
        |
        v
BigQuery Views Layer
        |
        +----------------------+
        |                      |
        v                      v
Customer Masking View    Sales Reporting View

## GCP Resources

- Project: varaahi-sweata-v1
- GCS Bucket: sales_sweata_v1
- Staging Dataset: sales_stg_ds
- History Dataset: sales_hist_ds
- Views Dataset: sales_views_ds

## Source Entities

- Customers
- Products
- Stores
- Sales Transactions

## Processing

1. Source CSV files are stored in GCS.
2. Data is loaded into BigQuery staging tables.
3. Staging columns use STRING data types to preserve source values.
4. SQL transformations use TRIM and SAFE_CAST.
5. Cleaned data is inserted into history tables.
6. Standard views provide masked customer information and joined sales reporting data.

## Current Limitations

- Pipeline execution is manual.
- INSERT-based transformations can create duplicates when rerun.
- Rejected-record handling is not implemented.
- IAM restrictions for protecting underlying customer data need configuration.
- Automated orchestration is not implemented.
- Foreign-key validation should be completed.