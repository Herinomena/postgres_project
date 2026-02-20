-- Nettoyage et standardisation des données clients
WITH source AS (
    SELECT * FROM {{ source('raw_data', 'customers') }}
),

renamed AS (
    SELECT
        customer_id,
        first_name,
        last_name,
        CONCAT(first_name, ' ', last_name) AS full_name,
        LOWER(email) AS email,
        created_at::DATE AS customer_since,
        created_at
    FROM source
    WHERE customer_id IS NOT NULL      -- Filtrage des nulls
)

SELECT * FROM renamed
