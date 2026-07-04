-- Intermediate model: total payments per order
-- Intermediate contract: 1 row per order, aggregates payments to the order level. No business logic.

with
orders as (
    select * from {{ ref('stg_orders') }}
),

payments as (
    select * from {{ ref('stg_payments') }}
),

order_total as (
    select
        order_id,                          -- (a) the new grain is one row per order
        sum(amount) as total_payments      -- (b) aggregates payments — one number per order
    from payments
    group by order_id                      -- declares the new grain
)

select
    orders.order_id,
    orders.customer_id,
    orders.order_date,
    coalesce(order_total.total_payments, 0) as total_payments
from orders

left join order_total
    on orders.order_id = order_total.order_id  -- (c) left join to preserve all orders, even those with no payments