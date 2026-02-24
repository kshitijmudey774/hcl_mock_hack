select
    order_date,
    sum(quantity_sold) as total_items_sold,
    sum(total_amount) as daily_revenue
from {{ ref('stg_canteen_sales') }}
group by order_date