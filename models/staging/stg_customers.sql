-- Staging model: Jaffle Shop customers
-- Staging contract: 1:1 with the source, rename/recast only. No business logic.
with source as (

    select * from {{ ref('raw_customers') }}

),

renamed as (

    select
        id as customer_id,
        first_name,
        last_name

    from source

)

select * from renamed
