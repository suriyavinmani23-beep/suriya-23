SELECT

    CUSTOMER_ID,

    CUSTOMER_NAME,

    EMAIL,

    PHONE,

    CITY,

    STATE,

    COUNTRY,

    CUSTOMER_STATUS,

    CREATED_AT,

    UPDATED_AT,

    CURRENT_TIMESTAMP() AS DBT_CREATED_AT

FROM {{ ref('stg_customers') }}