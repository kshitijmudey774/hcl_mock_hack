select
    order_date,
    product_name,
    sum(quantity_sold) as daily_demand
from {{ ref('stg_canteen_sales') }}
group by order_date, product_name