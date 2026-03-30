with source as (
    select * from {{ ref('raw_customers') }}
),

renamed as (
    select
        id as customer_id,
        first_name,
        last_name,
        email,
        cast(created_at as date) as created_at,
        country
    from source
)

select * from renamed
