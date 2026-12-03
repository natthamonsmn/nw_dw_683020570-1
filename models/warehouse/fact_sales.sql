with order_details as (
    select
        source_system,
        order_id,
        product_id,
        quantity,
        unit_price,
        discount,
        status_id,
        date_allocated,
        purchase_order_id,
        inventory_id
    from {{ ref('stg_order_details') }}

    union all

    select
        source_system,
        order_id,
        product_id,
        quantity,
        unit_price,
        discount,
        status_id,
        date_allocated,
        purchase_order_id,
        inventory_id
    from {{ ref('stg_legacy_order_details') }}
),
orders as (
    select
        source_system,
        order_id,
        employee_id,
        customer_id,
        order_date,
        shipped_date,
        paid_date,
        shipper_id
    from {{ ref('stg_orders') }}

    union all

    select
        source_system,
        order_id,
        employee_id,
        customer_id,
        order_date,
        shipped_date,
        paid_date,
        shipper_id
    from {{ ref('stg_legacy_orders') }}
)
select
    dd.date_key as order_date_key,
    dc.customer_key,
    de.employee_key,
    dp.product_key,
    coalesce(ds.shipper_key, 0) as shipper_key,
    od.source_system,
    o.order_id,
    od.quantity,
    od.unit_price,
    od.discount,
    od.quantity * od.unit_price * (1 - od.discount) as net_amount,
    od.status_id,
    od.date_allocated,
    od.purchase_order_id,
    od.inventory_id,
    o.shipped_date,
    o.paid_date,
    current_timestamp as insertion_timestamp
from order_details od
join orders o
    on od.source_system = o.source_system
    and od.order_id = o.order_id
join {{ ref('dim_date') }} dd
    on dd.full_date = o.order_date
join {{ ref('dim_customer') }} dc
    on dc.customer_id = o.customer_id
join {{ ref('dim_employee') }} de
    on de.employee_id = o.employee_id
join {{ ref('dim_product') }} dp
    on dp.product_id = od.product_id
left join {{ ref('dim_shipper') }} ds
    on ds.shipper_id = o.shipper_id
