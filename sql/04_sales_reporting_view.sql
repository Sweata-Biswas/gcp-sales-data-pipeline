
CREATE OR REPLACE VIEW
`varaahi-sweata-v1.sales_views_ds.sales_reporting_view` AS

SELECT
  st.transaction_id,
  st.sale_date,
  st.customer_id,
  c.customer_name,
  st.product_id,
  p.product_name,
  p.category,
  st.store_id,
  s.store_name,
  s.location,
  st.quantity,
  st.sale_amount

FROM `varaahi-sweata-v1.sales_hist_ds.sales_transactions` AS st

INNER JOIN `varaahi-sweata-v1.sales_hist_ds.customers` AS c
  ON st.customer_id = c.customer_id

INNER JOIN `varaahi-sweata-v1.sales_hist_ds.products` AS p
  ON st.product_id = p.product_id

INNER JOIN `varaahi-sweata-v1.sales_hist_ds.stores` AS s
  ON st.store_id = s.store_id;