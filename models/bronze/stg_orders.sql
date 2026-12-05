WITH source_data AS (

    SELECT *

    FROM {{ source('raw_sales', 'orders') }}

),

deduplicated AS (

    SELECT

        ORDER_ID,

        CUSTOMER_ID,

        ORDER_DATE,

        UPPER(TRIM(ORDER_STATUS)) AS ORDER_STATUS,

        ORDER_AMOUNT,

        CREATED_AT,

        UPDATED_AT,

        ROW_NUMBER() OVER (
            PARTITION BY ORDER_ID
            ORDER BY UPDATED_AT DESC
        ) AS ROW_NUM

    FROM source_data

)

SELECT

    ORDER_ID,

    CUSTOMER_ID,

    ORDER_DATE,

    ORDER_STATUS,

    ORDER_AMOUNT,

    CREATED_AT,

    UPDATED_AT

FROM deduplicated

WHERE ROW_NUM = 1