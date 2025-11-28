select
    customer_id,
    invoice_no,
    sum(total_amount) as invoice_total,
    min(invoice_date) as invoice_date
from {{ ref('stg_online_retail') }}
group by 1,2
