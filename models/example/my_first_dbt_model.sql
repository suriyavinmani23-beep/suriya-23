
-- customers.sql
-- Sample dbt model

SELECT
    1 AS CUSTOMER_ID,
    'Suriya' AS CUSTOMER_NAME,
    'Chennai' AS CITY,
    'Tamil Nadu' AS STATE,
    'India' AS COUNTRY

UNION ALL

SELECT
    2,
    'Arun',
    'Bangalore',
    'Karnataka',
    'India'

UNION ALL

SELECT
    3,
    'Kumar',
    'Hyderabad',
    'Telangana',
    'India'

UNION ALL

SELECT
    4,
    'Priya',
    'Mumbai',
    'Maharashtra',
    'India'

UNION ALL

SELECT
    5,
    'Divya',
    'Coimbatore',
    'Tamil Nadu',
    'India'
