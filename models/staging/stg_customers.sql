-- Staging layer: clean and standardize raw data
WITH source AS (
    SELECT * FROM {{ ref('raw_customers') }}
)

SELECT
    customer_id,
    TRIM(customer_name) AS customer_name,
    signup_date::DATE AS signup_date,
    UPPER(country) AS country,
    CURRENT_TIMESTAMP AS loaded_at
FROM source
