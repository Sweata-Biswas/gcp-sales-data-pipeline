
-- 1. History table record counts
SELECT 'customers' AS table_name, COUNT(*) AS total_rows
FROM `varaahi-sweata-v1.sales_hist_ds.customers`

UNION ALL

SELECT 'products', COUNT(*)
FROM `varaahi-sweata-v1.sales_hist_ds.products`

UNION ALL

SELECT 'stores', COUNT(*)
FROM `varaahi-sweata-v1.sales_hist_ds.stores`

UNION ALL

SELECT 'sales_transactions', COUNT(*)
FROM `varaahi-sweata-v1.sales_hist_ds.sales_transactions`;


-- 2. Check NULL customer IDs
SELECT COUNT(*) AS null_customer_ids
FROM `varaahi-sweata-v1.sales_hist_ds.customers`
WHERE customer_id IS NULL;


-- 3. Check masked customer view
SELECT *
FROM `varaahi-sweata-v1.sales_views_ds.masked_view_customer`
LIMIT 10;


-- 4. Check sales reporting view
SELECT *
FROM `varaahi-sweata-v1.sales_views_ds.sales_reporting_view`
LIMIT 10;


-- 5. Compare history and reporting view counts
SELECT
  (SELECT COUNT(*)
   FROM `varaahi-sweata-v1.sales_hist_ds.sales_transactions`)
   AS history_count,

  (SELECT COUNT(*)
   FROM `varaahi-sweata-v1.sales_views_ds.sales_reporting_view`)
   AS reporting_view_count;