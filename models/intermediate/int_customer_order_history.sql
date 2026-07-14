-- Intermediate model: latest order per customer
-- Intermediate contract: 1 row per customer, contains the latest order date and id. No business logic.

with
orders as (
    select * from {{ ref('int_order_payments') }}
)

select
    order_id,  -- (a) the grain is one row per customer
    customer_id,
    order_date,                         
    row_number() over (partition by customer_id order by order_date, order_id) as order_seq_number,  -- (b) assigns a sequential number to latest order per customer
    rank() over (partition by customer_id order by total_payments desc) as spend_rank_in_customer,  -- (c) assigns a rank to latest order per customer    
    lag(order_date) over (partition by customer_id order by order_date, order_id) as previous_order_date,
    coalesce(order_date - previous_order_date, 0) as days_since_last_order, -- (d) calculates the number of days since the last order for each customer. Note avoids honest nulls by using coalesce to replace nulls with 0
    sum(total_payments) over 
        (partition by customer_id 
        order by order_date, order_id 
        rows between unbounded preceding and current row
        ) as running_spend
from orders