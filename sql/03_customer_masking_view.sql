CREATE OR REPLACE VIEW
`varaahi-sweata-v1.sales_views_ds.masked_view_customer` AS

WITH customer_data AS (
  SELECT
    customer_id,
    customer_name,
    email,
    phone,
    address,
    join_date,
    SPLIT(email, "@")[SAFE_OFFSET(0)] AS email_username,
    SPLIT(email, "@")[SAFE_OFFSET(1)] AS email_domain
  FROM `varaahi-sweata-v1.sales_hist_ds.customers`
)

SELECT
  customer_id,
  RPAD(SUBSTR(customer_name, 1, 2), LENGTH(customer_name), '*')
    AS masked_customer_name,
  CONCAT(
    RPAD(SUBSTR(email_username, 1, 2), LENGTH(email_username), '*'),
    '@',
    email_domain
  ) AS masked_email,
  CONCAT(
    SUBSTR(phone, 1, 2),
    REPEAT('*', GREATEST(LENGTH(phone) - 4, 0)),
    SUBSTR(phone, -2)
  ) AS masked_phone_number,
  join_date
FROM customer_data;