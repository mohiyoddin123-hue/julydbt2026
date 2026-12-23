{{ config(materialized='table') }}

SELECT DISTINCT
    CUSTOMER_ID,
    CUSTOMER_NAME,
    CITY

FROM {{ ref('stg_customers') }}