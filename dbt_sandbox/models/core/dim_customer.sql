with customers as (
    select distinct 
        customer_id,
        country,
        regexp_replace(country, '[^A-Z]', '') as country_clean
    from {{ ref('stg_online_retail') }}
    where customer_id is not null
)

select 
    customer_id,
    initcap(country_clean) as country
from customers