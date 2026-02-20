{% snapshot customer_snapshot %}

{{
    config(
        target_schema='snapshots',
        unique_key='customer_id',
        strategy='timestamp',
        updated_at='updated_at',
        invalidate_hard_deletes=True
    )
}}

-- Ici, vous devez référencer une table existante
-- Par exemple, si vous avez une table dim_customers
SELECT * FROM {{ ref('dim_customers') }}

{% endsnapshot %}
