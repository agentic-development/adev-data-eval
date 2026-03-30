-- Revenue breakdown by product category
-- Note: This is a simplified version since we don't have order line items
select
    category,
    count(*) as product_count,
    round(avg(price), 2) as avg_price,
    round(min(price), 2) as min_price,
    round(max(price), 2) as max_price
from {{ ref('dim_products') }}
group by category
order by product_count desc
