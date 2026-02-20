WITH orders AS (
    SELECT * FROM {{ ref('stg_orders') }}
),

customers AS (
    SELECT * FROM {{ ref('dim_customers') }}
),

final AS (
    SELECT
        orders.order_id,
        orders.customer_id,
        customers.full_name AS customer_name,
        customers.customer_status,
        orders.order_date,
        orders.amount,
        orders.status,
        orders.order_status_group,
        EXTRACT(YEAR FROM orders.order_date) AS order_year,
        EXTRACT(MONTH FROM orders.order_date) AS order_month
    FROM orders
    LEFT JOIN customers ON orders.customer_id = customers.customer_id
)

SELECT * FROM final

