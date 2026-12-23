{{ config(materialized='view') }}

SELECT
    PRODUCT_ID,
    TRIM(PRODUCT_NAME) AS PRODUCT_NAME,
    PRICE

FROM {{ source('raw', 'raw_products') }}

WHERE PRODUCT_ID IS NOT NULL