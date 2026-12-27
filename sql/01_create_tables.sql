
-- =====================================================
-- PROJECT: GCP SALES DATA PIPELINE
-- DATASET: sales_stg_ds
-- PURPOSE: Raw staging tables
-- All source columns are STRING to preserve raw values.
-- =====================================================

CREATE TABLE IF NOT EXISTS
`varaahi-sweata-v1.sales_stg_ds.customers`
(
    customer_id STRING,
    customer_name STRING,
    email STRING,
    phone STRING,
    address STRING,
    join_date STRING
);

CREATE TABLE IF NOT EXISTS
`varaahi-sweata-v1.sales_stg_ds.products`
(
    product_id STRING,
    product_name STRING,
    category STRING,
    price STRING
);

CREATE TABLE IF NOT EXISTS
`varaahi-sweata-v1.sales_stg_ds.stores`
(
    store_id STRING,
    store_name STRING,
    location STRING,
    store_type STRING
);

CREATE TABLE IF NOT EXISTS
`varaahi-sweata-v1.sales_stg_ds.sales_transactions`
(
    transaction_id STRING,
    product_id STRING,
    store_id STRING,
    customer_id STRING,
    quantity STRING,
    sale_date STRING,
    sale_amount STRING
);


-- =====================================================
-- DATASET: sales_hist_ds
-- PURPOSE: Cleaned and typed historical tables
-- =====================================================

CREATE TABLE IF NOT EXISTS
`varaahi-sweata-v1.sales_hist_ds.customers`
(
    customer_id INT64,
    customer_name STRING,
    email STRING,
    phone STRING,
    address STRING,
    join_date DATE,
    load_TS TIMESTAMP,
    Team_id INT64
);

CREATE TABLE IF NOT EXISTS
`varaahi-sweata-v1.sales_hist_ds.products`
(
    product_id INT64,
    product_name STRING,
    category STRING,
    price FLOAT64,
    load_TS TIMESTAMP,
    Team_id INT64
);

CREATE TABLE IF NOT EXISTS
`varaahi-sweata-v1.sales_hist_ds.stores`
(
    store_id INT64,
    store_name STRING,
    location STRING,
    store_type STRING
);

CREATE TABLE IF NOT EXISTS
`varaahi-sweata-v1.sales_hist_ds.sales_transactions`
(
    transaction_id INT64,
    product_id INT64,
    store_id INT64,
    customer_id INT64,
    quantity INT64,
    sale_date DATE,
    sale_amount FLOAT64
);
