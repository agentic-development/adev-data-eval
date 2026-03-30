with source as (
    select * from {{ ref('raw_orders') }}
),

renamed as (
    select
        id as order_id,
        customer_id,
        cast(order_date as date) as order_date,
        status as order_status,
        {{ cents_to_dollars('total_amount_cents') }} as order_total
    from source
)

select * from renamed
