WITH source AS (
    SELECT * FROM {{ source('raw_data', 'orders') }}
),

cleaned AS (
    SELECT
        order_id,
        customer_id,
        order_date,
        status,
        amount::DECIMAL(10,2) AS amount,
        CASE 
            WHEN status IN ('completed', 'shipped') THEN 'closed'
            WHEN status IN ('pending', 'processing') THEN 'open'
            ELSE 'cancelled'
        END AS order_status_group
    FROM source
)

SELECT * FROM cleaned
