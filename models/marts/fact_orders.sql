{{ config(materialized='table') }}

SELECT
    ORDER_ID,
    ORDER_DATE,
    CUSTOMER_ID,
    PRODUCT_ID,
    QUANTITY,
    PRICE,
    TOTAL_AMOUNT

FROM {{ ref('int_order_details') }}