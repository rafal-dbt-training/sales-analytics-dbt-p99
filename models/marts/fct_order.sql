WITH orders AS (
    SELECT
        order_id,
        customer_id,
        order_date,
        order_status,
        order_amount
    FROM {{ ref('stg_orders') }}
),

customers AS (
    SELECT
        customer_id,
        region
    FROM {{ ref('dim_customer') }}
)

SELECT
    o.order_id,
    o.customer_id,
    o.order_date,
    c.region,
    o.order_amount
FROM orders AS o
INNER JOIN customers AS c
    ON o.customer_id = c.customer_id
WHERE o.order_status = 'COMPLETE'
  AND o.order_amount >= 0
