with orders as (
    select * from {{ ref('stg_orders') }}
),

aggregated as (
    select
        customer_id,
        min(order_date) as first_order_date,
        max(order_date) as most_recent_order_date,
        count(order_id) as number_of_orders,
        sum(case when order_status = 'completed' then order_total else 0 end) as lifetime_value
    from orders
    group by customer_id
)

select * from aggregated
