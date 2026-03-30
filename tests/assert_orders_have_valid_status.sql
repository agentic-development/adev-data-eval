-- Every order should have a recognized status
select
    order_id,
    order_status
from {{ ref('stg_orders') }}
where order_status not in ('placed', 'shipped', 'completed', 'returned')
