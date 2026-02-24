select
    product_name,
    sum(quantity_sold) as total_sold,
    sum(total_amount) as revenue,
    rank() over (order by sum(quantity_sold) desc) as sales_rank
from {{ ref('stg_canteen_sales') }}
group by product_name