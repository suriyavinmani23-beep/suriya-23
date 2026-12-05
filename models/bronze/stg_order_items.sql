SELECT

    ORDER_ITEM_ID,

    ORDER_ID,

    PRODUCT_ID,

    QUANTITY,

    UNIT_PRICE,

    DISCOUNT,

    COALESCE(DISCOUNT, 0) AS CLEAN_DISCOUNT,

    QUANTITY * UNIT_PRICE AS GROSS_AMOUNT,

    (QUANTITY * UNIT_PRICE)
        - COALESCE(DISCOUNT, 0) AS NET_AMOUNT,

    CREATED_AT

FROM {{ source('raw_sales', 'order_items') }}