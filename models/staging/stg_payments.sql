-- Staging model: Jaffle Shop customers
-- Staging contract: 1:1 with the source, rename/recast only. No business logic.
with source as (

    select * from {{ ref('raw_payments') }}

),

renamed as (

    select
        id as payment_id,
        order_id,
        payment_method,
        amount

    from source

)

select * from renamed
