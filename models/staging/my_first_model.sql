-- Ceci est votre premier modèle dbt
WITH test_data AS (
    SELECT 
        1 AS id,
        'Hello dbt with PostgreSQL!' AS message,
        CURRENT_TIMESTAMP AS created_at
    UNION ALL
    SELECT 
        2 AS id,
        'It works!' AS message,
        CURRENT_TIMESTAMP AS created_at
)
SELECT * FROM test_data
