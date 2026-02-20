WITH customers AS (
    SELECT 
        1 AS customer_id,
        'John Doe' AS full_name,
        'john@example.com' AS email,
        CURRENT_DATE AS customer_since,
        CURRENT_TIMESTAMP AS updated_at
    UNION ALL
    SELECT 
        2 AS customer_id,
        'Jane Smith' AS full_name,
        'jane@example.com' AS email,
        CURRENT_DATE AS customer_since,
        CURRENT_TIMESTAMP AS updated_at
)
SELECT * FROM customers
