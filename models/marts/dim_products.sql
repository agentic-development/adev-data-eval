with products as (
    select * from {{ ref('stg_products') }}
),

-- Note: In a real project this would join to an order_items table.
-- For this eval project we use products directly since we don't have line items.
final as (
    select
        products.product_id,
        products.product_name,
        products.category,
        products.price,
        products.created_at
    from products
)

select * from final
