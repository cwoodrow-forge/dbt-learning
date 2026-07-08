-- Intermediate model: orders per customer
-- Intermediate contract: 1 row per customer. Aggregates orders to the customer level. No business logic.

with
orders as (
    select * from {{ ref('stg_orders') }}
),

orders_per_customer as (

    select
        customer_id,                          -- (a) the new grain key
        count(order_id) as lifetime_orders,      -- (b) aggregates orders — one number per customer
        min(order_date) as first_order_date,     -- (b) earliest order date — one date per customer
        max(order_date) as latest_order_date,     -- (b) latest order date — one date per customer
        row_number() over (partition by customer_id order by latest_order_date desc) as latest_order_seq_number  -- (c) assigns a sequential number to latest order per customer
    from orders
    group by customer_id                      -- declares the new grain

)

select * from orders_per_customer  -- returns one row per customer with their order statistics
