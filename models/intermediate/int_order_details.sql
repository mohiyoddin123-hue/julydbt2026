{{
    config(
        materialized='view'
    )
}}

SELECT
    o.ORDER_ID,
    o.ORDER_DATE,
    c.CUSTOMER_ID,
    c.CUSTOMER_NAME,
    c.CITY,
    p.PRODUCT_ID,
    p.PRODUCT_NAME,
    p.PRICE,
    o.QUANTITY,
    p.PRICE * o.QUANTITY AS TOTAL_AMOUNT

FROM {{ ref('stg_orders') }} o

LEFT JOIN {{ ref('stg_customers') }} c
ON o.CUSTOMER_ID = c.CUSTOMER_ID

LEFT JOIN {{ ref('stg_products') }} p 
ON o.PRODUCT_ID = p.PRODUCT_ID
      