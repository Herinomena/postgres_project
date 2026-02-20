WITH source AS (
    SELECT 
        1 AS customer_id,
        'Alice' AS first_name,
        'Martin' AS last_name,
        'alice@email.com' AS email
    UNION ALL
    SELECT 
        2 AS customer_id,
        'Bob' AS first_name,
        'Dubois' AS last_name,
        'bob@email.com' AS email
)
SELECT * FROM source
