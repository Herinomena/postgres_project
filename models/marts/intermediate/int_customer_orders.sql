WITH orders AS (
    SELECT * FROM {{ ref('stg_orders') }}
),

customer_metrics AS (
    SELECT
        customer_id,
        COUNT(*) AS total_orders,
        SUM(amount) AS total_spent,
        AVG(amount) AS avg_order_value,
        MIN(order_date) AS first_order,
        MAX(order_date) AS last_order,
        COUNT(CASE WHEN order_status_group = 'closed' THEN 1 END) AS completed_orders
    FROM orders
    GROUP BY 1
)

SELECT * FROM customer_metrics
