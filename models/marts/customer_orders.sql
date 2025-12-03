-- Business layer: aggregate customer orders
{{ config(materialized='table') }}

WITH customers AS (
    SELECT * FROM {{ ref('stg_customers') }}
),

orders AS (
    SELECT * FROM {{ ref('stg_orders') }}
),

customer_summary AS (
    SELECT
        customer_id,
        COUNT(*) AS total_orders,
        SUM(order_amount) AS total_spent,
        AVG(order_amount) AS avg_order_value,
        MIN(order_date) AS first_order_date,
        MAX(order_date) AS last_order_date
    FROM orders
    GROUP BY customer_id
)

SELECT
    c.customer_id,
    c.customer_name,
    c.country,
    c.signup_date,
    COALESCE(cs.total_orders, 0) AS total_orders,
    COALESCE(cs.total_spent, 0) AS total_spent,
    COALESCE(cs.avg_order_value, 0) AS avg_order_value,
    cs.first_order_date,
    cs.last_order_date,
    CURRENT_DATE - cs.last_order_date AS days_since_last_order
FROM customers c
LEFT JOIN customer_summary cs ON c.customer_id = cs.customer_id
ORDER BY c.signup_date ASC 
