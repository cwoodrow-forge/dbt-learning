-- Staging model: Jaffle Shop customers
-- Staging contract: 1:1 with the source, rename/recast only. No business logic.
with source as (

    select * from {{ ref('raw_orders') }}

),

renamed as (

    select
        id as order_id,
        user_id as customer_id,
        order_date,
        status

    from source

)

select * from renamed
