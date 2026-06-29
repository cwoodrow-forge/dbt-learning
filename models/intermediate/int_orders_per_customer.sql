with
orders as (
    select * from {{ ref('stg_orders') }}
),

orders_per_customer as (

    select
        customer_id,                          -- (a) the new grain key
        count(order_id) as lifetime_orders,      -- (b) aggregates orders — one number per customer
        min(order_date) as first_order_date,     -- (b) earliest order date — one date per customer
        max(order_date) as latest_order_date     -- (b) latest order date — one date per customer
    from orders
    where status != 'return_pending'          -- (c) filter out orders that are pending return
    group by customer_id                      -- declares the new grain
    having count(order_id) > 2                 -- (d) filter out customers with 2 or fewer orders

)

select * from orders_per_customer
