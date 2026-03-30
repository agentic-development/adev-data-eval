with customers as (
    select * from {{ ref('stg_customers') }}
),

order_history as (
    select * from {{ ref('int_customer_order_history') }}
),

final as (
    select
        customers.customer_id,
        customers.first_name,
        customers.last_name,
        customers.email,
        customers.country,
        customers.created_at,
        order_history.first_order_date,
        order_history.most_recent_order_date,
        order_history.number_of_orders,
        coalesce(order_history.lifetime_value, 0) as lifetime_value
    from customers
    left join order_history on customers.customer_id = order_history.customer_id
)

select * from final
