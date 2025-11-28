with base as (
    select
        invoice_no,
        stock_code,
        initcap(description) as description,
        quantity::integer,
        unit_price::decimal(10,2),
        quantity * unit_price as total_amount,
        invoice_date,
        customer_id,
        trim(upper(country)) as country
    from {{ source('raw', 'raw_online_retail') }}
),

clean as (
    select 
        *,
        date(invoice_date) as invoice_date_only,
        to_char(invoice_date, 'HH24')::integer as invoice_hour,
        case
            when quantity <= 0 then null
            else quantity
        end as valid_quantity
    from base     
)

select * from clean