with products as (
    select
        distinct
        stock_code,
        description
    from {{ ref('stg_online_retail') }}
    where stock_code is not null
)

select
    stock_code,
    initcap(description) as product_name
from products
