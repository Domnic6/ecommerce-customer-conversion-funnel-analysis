--Ecommerce Customer Conversion Funnel Analysis
--Dataset: thelook_ecommerce
--Platform: Google BigQuery

--1. FACT TABLE : ALL ORDER ITEMS
--Purpose : Cleaned transaction - level base table used for downstream analysis

CREATE OR REPLACE TABLE analytics.fact_order_items_all AS
SELECT
 oi.user_id,
 oi.product_id,
 oi.order_id,
 DATE(oi.created_at) AS order_date,
 oi.sale_price AS revenue,
 oi.status
FROM
`bigquery-public-data.thelook_ecommerce.order_items` oi;

--2. FACT TABLE : COMPLETED/ SUCCESSFUL ORDER ITEMS
--Purpose : Revenue - related analysis using valid purchase statuses
--NOTE: This table includes commercially valid revenue statuses
--(Processing, Shipped, Complete), not only fully completed orders

CREATE OR REPLACE TABLE analytics.fact_order_items_completed AS
SELECT *
FROM 
analytics.fact_order_items_all
WHERE status IN ('Processing', 'Shipped', 'Complete');

--3.FUNNEL METRICS TABLE
--Purpose : Monthly view -> cart -> purchase funnel metrics and conversion  rates

CREATE OR REPLACE TABLE analytics.agg_funnel_metrics AS
WITH product_views AS(
  SELECT
  DATE_TRUNC(DATE(created_at), MONTH) AS month,
  COUNT(DISTINCT session_id) AS product_view_sessions
  FROM
  `bigquery-public-data.thelook_ecommerce.events`
  WHERE event_type = 'product'
  GROUP BY month
),

add_to_cart AS(
  SELECT
  DATE_TRUNC(DATE(created_at),MONTH)AS month,
  COUNT(DISTINCT session_id)AS add_to_cart_sessions
  FROM
  `bigquery-public-data.thelook_ecommerce.events`
  WHERE event_type = 'cart'
  GROUP BY month
),

purchases AS(
  SELECT
  DATE_TRUNC(order_date, MONTH)AS month,
  COUNT(DISTINCT user_id) AS purchasing_users
  FROM analytics.fact_order_items_completed
  GROUP BY month
)

SELECT
pv.month,
pv.product_view_sessions,
ac.add_to_cart_sessions,
pu.purchasing_users,

SAFE_DIVIDE(ac.add_to_cart_sessions,
pv.product_view_sessions) AS view_to_cart_rate,

SAFE_DIVIDE(pu.purchasing_users,
ac.add_to_cart_sessions) AS cart_to_purchase_rate,

SAFE_DIVIDE(pu.purchasing_users,
pv.product_view_sessions)AS view_to_purchase_rate

FROM product_views pv
LEFT JOIN add_to_cart ac
ON pv.month = ac.month
LEFT JOIN purchases pu
ON pv.month = pu.month
ORDER BY pv.month;

