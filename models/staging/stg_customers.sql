{{ config(materialized='view') }}

SELECT
    CUSTOMER_ID,
    TRIM(CUSTOMER_NAME) AS CUSTOMER_NAME,
    UPPER(TRIM(CITY)) AS CITY

FROM {{ source('raw', 'raw_customers') }}

WHERE CUSTOMER_ID IS NOT NULL