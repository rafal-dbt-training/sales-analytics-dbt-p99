SELECT
    region,
    COUNT(*) AS order_count,
    CAST(SUM(order_amount) AS NUMBER(18,2)) AS total_revenue
FROM {{ ref('fct_order') }}
GROUP BY region
