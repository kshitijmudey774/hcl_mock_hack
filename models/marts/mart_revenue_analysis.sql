select
    product_name,
    sum(total_amount) as total_revenue
from {{ ref('stg_canteen_sales') }}
group by product_name
order by total_revenue desc