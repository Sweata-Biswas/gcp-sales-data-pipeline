
-- 1. Customers
INSERT INTO `varaahi-sweata-v1.sales_hist_ds.customers`
SELECT
  SAFE_CAST(TRIM(customer_id) AS INT64),
  TRIM(customer_name),
  TRIM(email),
  TRIM(phone),
  TRIM(address),
  SAFE_CAST(TRIM(join_date) AS DATE),
  CURRENT_TIMESTAMP(),
  1
FROM `varaahi-sweata-v1.sales_stg_ds.customers`;

-- 2. Products
INSERT INTO `varaahi-sweata-v1.sales_hist_ds.products`
SELECT
  SAFE_CAST(TRIM(product_id) AS INT64),
  TRIM(product_name),
  TRIM(category),
  SAFE_CAST(TRIM(price) AS FLOAT64),
  CURRENT_TIMESTAMP(),
  1
FROM `varaahi-sweata-v1.sales_stg_ds.products`;

-- 3. Stores
INSERT INTO `varaahi-sweata-v1.sales_hist_ds.stores`
SELECT
  SAFE_CAST(TRIM(store_id) AS INT64),
  TRIM(store_name),
  TRIM(location),
  TRIM(store_type)
FROM `varaahi-sweata-v1.sales_stg_ds.stores`;

-- 4. Sales Transactions
INSERT INTO `varaahi-sweata-v1.sales_hist_ds.sales_transactions`
SELECT
  SAFE_CAST(TRIM(transaction_id) AS INT64),
  SAFE_CAST(TRIM(product_id) AS INT64),
  SAFE_CAST(TRIM(store_id) AS INT64),
  SAFE_CAST(TRIM(customer_id) AS INT64),
  SAFE_CAST(TRIM(quantity) AS INT64),
  SAFE_CAST(TRIM(sale_date) AS DATE),
  SAFE_CAST(TRIM(sale_amount) AS FLOAT64)
FROM `varaahi-sweata-v1.sales_stg_ds.sales_transactions`;
