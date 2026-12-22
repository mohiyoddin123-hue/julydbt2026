{{
    config(
        materialized='table'
    )
}}

select 123 as id  
union all 
select 999 as id
