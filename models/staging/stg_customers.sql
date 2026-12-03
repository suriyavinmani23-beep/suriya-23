SELECT *
FROM {{ source('sales', 'customers') }}