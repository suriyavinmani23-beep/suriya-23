{% snapshot customer_snapshot %}

{{
    config(
        target_schema='DBT_SILVER',
        unique_key='CUSTOMER_ID',
        strategy='timestamp',
        updated_at='UPDATED_AT'
    )
}}

SELECT *

FROM {{ ref('stg_customers') }}

{% endsnapshot %}