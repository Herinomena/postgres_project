{% macro drop_pr_schemas(pr_number) %}
    {% set sql %}
        DO $$
        DECLARE
            schema_name text;
        BEGIN
            FOR schema_name IN 
                SELECT nspname 
                FROM pg_namespace 
                WHERE nspname LIKE 'public\_pr\_{{ pr_number }}\_%'
            LOOP
                EXECUTE 'DROP SCHEMA IF EXISTS ' || schema_name || ' CASCADE';
                RAISE NOTICE 'Dropped schema: %', schema_name;
            END LOOP;
        END $$;
    {% endset %}
    
    {% do run_query(sql) %}
    {{ log("Cleaned up schemas for PR #" ~ pr_number, info=True) }}
{% endmacro %}
