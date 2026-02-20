WITH customers AS (
    SELECT * FROM {{ ref('stg_customers') }}
),

customer_orders AS (
    SELECT * FROM {{ ref('int_customer_orders') }}
),

final AS (
    SELECT
        -- Dimensions
        customers.customer_id,
        customers.full_name,
        customers.email,
        customers.customer_since,
        
        -- Faits calculés
        COALESCE(customer_orders.total_orders, 0) AS total_orders,
        COALESCE(customer_orders.total_spent, 0) AS lifetime_value,
        customer_orders.first_order,
        customer_orders.last_order,
        
        -- Indicateurs
        CASE 
            WHEN customer_orders.last_order >= CURRENT_DATE - INTERVAL '90 days' 
            THEN 'active'
            ELSE 'churned'
        END AS customer_status
    FROM customers
    LEFT JOIN customer_orders ON customers.customer_id = customer_orders.customer_id
)

SELECT * FROM final
