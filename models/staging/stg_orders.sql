-- Staging layer: clean and standardize raw orders
WITH source AS (
    SELECT * FROM {{ ref('raw_orders') }}
)

SELECT
    order_id,
    customer_id,
    order_date::DATE AS order_date,
    order_amount::DECIMAL(10,2) AS order_amount,
    LOWER(status) AS status,
    CURRENT_TIMESTAMP AS loaded_at
FROM source
WHERE status = 'completed'  -- Filter out cancelled orders
