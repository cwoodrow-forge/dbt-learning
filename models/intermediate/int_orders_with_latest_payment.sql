with orders as (
    select * from {{ ref('stg_orders') }}
),
payments as (
    select * from {{ ref('stg_payments') }}
),

latest_payment as (
    select
        p.order_id,
        p.payment_id,
        p.payment_method,
        p.amount
    from payments p
    qualify row_number() over (partition by p.order_id order by p.payment_id desc) = 1
),

final as (
    select
        o.order_id,
        o.customer_id,
        o.order_date,
        lp.payment_method,
        lp.amount
    from orders o
    left join latest_payment lp on o.order_id = lp.order_id
)

select * from final