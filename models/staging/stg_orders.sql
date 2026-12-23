{{ config(materialized='view') }}

SELECT
    ORDER_ID,
    CUSTOMER_ID,
    PRODUCT_ID,
    QUANTITY,
    ORDER_DATE

FROM {{ source('raw', 'raw_orders') }}

WHERE ORDER_ID IS NOT NULL