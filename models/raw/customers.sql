{{
    config(
        query_tag = 'DBT'
    )
}}

select customer_id, first_name ||' '||last_name as full_name,email,phone as phone_number,gender,date_of_birth,city,state,country,
registration_date, customer_status
from {{ source('mohi_source', 'cust') }}
where city='Hyderabad'