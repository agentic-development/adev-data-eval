with source as (
    select * from {{ ref('raw_products') }}
),

renamed as (
    select
        id as product_id,
        name as product_name,
        category,
        {{ cents_to_dollars('price_cents') }} as price,
        cast(created_at as date) as created_at
    from source
)

select * from renamed
