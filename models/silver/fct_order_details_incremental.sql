{{
    config(
        materialized='incremental',
        unique_key='ORDER_ITEM_ID',
        incremental_strategy='merge'
    )
}}

WITH source_data AS (

    SELECT *

    FROM {{ ref('int_order_details') }}

    {% if is_incremental() %}

        WHERE ORDER_UPDATED_AT >= (
            SELECT COALESCE(
                MAX(ORDER_UPDATED_AT),
                '1900-01-01'::TIMESTAMP_NTZ
            )
            FROM {{ this }}
        )

    {% endif %}

)

SELECT *

FROM source_data