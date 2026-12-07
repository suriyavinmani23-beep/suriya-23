WITH sales_data AS (

    SELECT *

    FROM {{ ref('int_order_details') }}

    WHERE ORDER_STATUS = 'COMPLETED'

      AND PAYMENT_STATUS = 'SUCCESS'

),

aggregated_sales AS (

    SELECT

        ORDER_ID,

        CUSTOMER_ID,

        CUSTOMER_NAME,

        CITY,

        STATE,

        ORDER_DATE,

        PAYMENT_METHOD,

        PAYMENT_STATUS,

        COUNT(ORDER_ITEM_ID) AS TOTAL_ITEMS,

        SUM(QUANTITY) AS TOTAL_QUANTITY,

        SUM(GROSS_AMOUNT) AS TOTAL_GROSS_AMOUNT,

        SUM(CLEAN_DISCOUNT) AS TOTAL_DISCOUNT,

        SUM(NET_AMOUNT) AS TOTAL_NET_AMOUNT,

        SUM(PAYMENT_AMOUNT) AS TOTAL_PAYMENT_AMOUNT

    FROM sales_data

    GROUP BY

        ORDER_ID,

        CUSTOMER_ID,

        CUSTOMER_NAME,

        CITY,

        STATE,

        ORDER_DATE,

        PAYMENT_METHOD,

        PAYMENT_STATUS

)

SELECT

    ORDER_ID,

    CUSTOMER_ID,

    CUSTOMER_NAME,

    CITY,

    STATE,

    ORDER_DATE,

    PAYMENT_METHOD,

    PAYMENT_STATUS,

    TOTAL_ITEMS,

    TOTAL_QUANTITY,

    TOTAL_GROSS_AMOUNT,

    TOTAL_DISCOUNT,

    TOTAL_NET_AMOUNT,

    TOTAL_PAYMENT_AMOUNT,

    CURRENT_TIMESTAMP() AS DBT_CREATED_AT

FROM aggregated_sales