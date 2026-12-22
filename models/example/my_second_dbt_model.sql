
-- Use the `ref` function to select from other models

{{
    config(
        materialized='table',
        schema = 'PUBLIC',
        transient = false
    )
}}

select customer_id, first_name ||' '||last_name as full_name,email,phone as phone_number,gender,date_of_birth,city,state,country,
registration_date, customer_status
from snowflake_dbt_data.sf_schema.customers
where city='Hyderabad'
