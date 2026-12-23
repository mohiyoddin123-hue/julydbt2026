{{
    config(
        materialized='table'
    )
}}

SELECT DISTINCT
    PRODUCT_ID,
    PRODUCT_NAME,
    PRICE

FROM {{ ref('stg_products') }}