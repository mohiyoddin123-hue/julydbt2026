{{
    config(
        materialized='incremental',
        incremental_strategy = 'delete+insert',
        unique_key = 'product_id',
        query_tag = 'dbt'

    )
}}

SELECT PRODUCT_ID,
PRODUCT_NAME,
PRICE,
CASE WHEN PRICE > 20000 THEN 'High'
    WHEN PRICE > 10000 THEN 'Medium'
    ELSE 'Low'
END AS PRICE_CAT
FROM {{ source('raw', 'raw_products') }}


