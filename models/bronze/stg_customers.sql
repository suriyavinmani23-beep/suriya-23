WITH source_data AS(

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
        UPDATED_AT

        FROM {{ source ('raw_sales','customers')}}

),

cleaned_data AS (

    SELECT
        CUSTOMER_ID,
        TRIM(CUSTOMER_NAME) AS CUSTOMER_NAME,
        LOWER(TRIM(EMAIL)) AS EMAIL,
        TRIM(PHONE) AS PHONE,
        COALESCE(TRIM(CITY),'UNKNOWN') AS CITY,
        TRIM(STATE) AS STATE,
        TRIM(COUNTRY) AS COUNTRY,
        UPPER(TRIM(CUSTOMER_STATUS)) AS CUSTOMER_STATUS,
        CREATED_AT,
        UPDATED_AT,

        ROW_NUMBER() OVER (
            PARTITION BY CUSTOMER_ID
            ORDER BY UPDATED_AT DESC
        ) AS ROW_NUM

    FROM source_data

)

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
        UPDATED_AT
        
    FROM cleaned_data
    WHERE ROW_NUM = 1