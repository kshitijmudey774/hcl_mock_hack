select
    date_trunc('week', order_date) as week,
    sum(quantity_sold) as weekly_quantity,
    sum(total_amount) as weekly_revenue
from {{ ref('stg_canteen_sales') }}
group by week