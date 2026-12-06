SELECT
    CAST(order_id AS NUMBER(38,0)) AS order_id,
    CAST(customer_id AS NUMBER(38,0)) AS customer_id,
    CAST(order_date AS DATE) AS order_date,
    UPPER(TRIM(status)) AS order_status,
    CAST(order_amount AS NUMBER(18,2)) AS order_amount
FROM {{ source('sales_raw', 'raw_orders') }}
