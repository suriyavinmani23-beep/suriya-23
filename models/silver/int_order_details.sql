WITH orders AS (

    SELECT *
    FROM {{ ref('stg_orders') }}

),

customers AS (

    SELECT *
    FROM {{ ref('stg_customers') }}

),

order_items AS (

    SELECT *
    FROM {{ ref('stg_order_items') }}

),

products AS (

    SELECT *
    FROM {{ ref('stg_products') }}

),

payments AS (

    SELECT *
    FROM {{ ref('stg_payments') }}

),

joined_data AS (

    SELECT

        o.ORDER_ID,

        o.ORDER_DATE,

        o.ORDER_STATUS,

        o.CUSTOMER_ID,

        c.CUSTOMER_NAME,

        c.EMAIL,

        c.CITY,

        c.STATE,

        oi.ORDER_ITEM_ID,

        oi.PRODUCT_ID,

        p.PRODUCT_NAME,

        p.CATEGORY,

        oi.QUANTITY,

        oi.UNIT_PRICE,

        oi.CLEAN_DISCOUNT,

        oi.GROSS_AMOUNT,

        oi.NET_AMOUNT,

        pay.PAYMENT_ID,

        pay.PAYMENT_METHOD,

        pay.PAYMENT_STATUS,

        pay.PAYMENT_AMOUNT,

        o.CREATED_AT AS ORDER_CREATED_AT,

        o.UPDATED_AT AS ORDER_UPDATED_AT

    FROM orders o

    LEFT JOIN customers c
        ON o.CUSTOMER_ID = c.CUSTOMER_ID

    LEFT JOIN order_items oi
        ON o.ORDER_ID = oi.ORDER_ID

    LEFT JOIN products p
        ON oi.PRODUCT_ID = p.PRODUCT_ID

    LEFT JOIN payments pay
        ON o.ORDER_ID = pay.ORDER_ID

),

business_logic AS (

    SELECT

        *,

        CASE
            WHEN ORDER_STATUS = 'COMPLETED'
                THEN 'VALID_ORDER'

            WHEN ORDER_STATUS = 'PENDING'
                THEN 'ORDER_IN_PROGRESS'

            WHEN ORDER_STATUS = 'CANCELLED'
                THEN 'CANCELLED_ORDER'

            ELSE 'UNKNOWN_ORDER_STATUS'
        END AS ORDER_CATEGORY,

        CASE
            WHEN PAYMENT_STATUS = 'SUCCESS'
                THEN 'PAID'

            WHEN PAYMENT_STATUS = 'PENDING'
                THEN 'PAYMENT_IN_PROGRESS'

            WHEN PAYMENT_STATUS = 'FAILED'
                THEN 'PAYMENT_FAILED'

            ELSE 'UNKNOWN_PAYMENT_STATUS'
        END AS PAYMENT_CATEGORY,

        CASE
            WHEN CUSTOMER_ID IS NULL
                THEN 'MISSING_CUSTOMER'

            WHEN CUSTOMER_NAME IS NULL
                THEN 'MISSING_CUSTOMER_NAME'

            ELSE 'VALID_CUSTOMER'
        END AS CUSTOMER_VALIDATION_STATUS,

        CASE
            WHEN PRODUCT_ID IS NULL
                THEN 'MISSING_PRODUCT'

            WHEN PRODUCT_NAME IS NULL
                THEN 'INVALID_PRODUCT'

            ELSE 'VALID_PRODUCT'
        END AS PRODUCT_VALIDATION_STATUS

    FROM joined_data

)

SELECT *
FROM business_logic