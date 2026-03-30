-- Customer cohort analysis: monthly cohorts by signup date
-- Shows order count and revenue per cohort over time
with cohorts as (
    select
        customer_id,
        date_trunc('month', created_at) as cohort_month
    from {{ ref('dim_customers') }}
),

orders as (
    select
        customer_id,
        date_trunc('month', order_date) as order_month,
        total_amount
    from {{ ref('fct_orders') }}
    where order_status = 'completed'
)

select
    cohorts.cohort_month,
    orders.order_month,
    count(distinct orders.customer_id) as active_customers,
    count(*) as total_orders,
    round(sum(orders.total_amount), 2) as total_revenue
from cohorts
inner join orders on cohorts.customer_id = orders.customer_id
group by cohorts.cohort_month, orders.order_month
order by cohorts.cohort_month, orders.order_month
