-- M3 canonical customer staging: normalize names and regions;
-- preserve the case of customer_name and every source customer.
SELECT
    CAST(customer_id AS NUMBER(38,0)) AS customer_id,
    TRIM(customer_name) AS customer_name,
    UPPER(TRIM(region)) AS region
FROM {{ source('sales_raw', 'raw_customers') }}
