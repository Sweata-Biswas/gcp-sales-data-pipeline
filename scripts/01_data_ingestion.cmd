@echo off
REM GCP Project: varaahi-sweata-v1
REM GCS Bucket: sales_sweata_v1

bq load --source_format=CSV --skip_leading_rows=1 varaahi-sweata-v1:sales_stg_ds.customers gs://sales_sweata_v1/Sales_new_usecase/dataset/customers.csv

bq load --source_format=CSV --skip_leading_rows=1 varaahi-sweata-v1:sales_stg_ds.products gs://sales_sweata_v1/Sales_new_usecase/dataset/products.csv

bq load --source_format=CSV --skip_leading_rows=1 varaahi-sweata-v1:sales_stg_ds.stores gs://sales_sweata_v1/Sales_new_usecase/dataset/stores.csv

bq load --source_format=CSV --skip_leading_rows=1 varaahi-sweata-v1:sales_stg_ds.sales_transactions gs://sales_sweata_v1/Sales_new_usecase/dataset/sales_transactions.csv