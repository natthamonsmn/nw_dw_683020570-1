with source_order_details as (
    select order_detail_id
    from {{ ref('stg_order_details') }}

    union all

    select order_detail_id
    from {{ ref('stg_legacy_order_details') }}
),
expected_rows as (
    select count(*) as n
    from source_order_details
),
actual_rows as (
    select count(*) as n
    from {{ ref('fact_sales') }}
)
select
    expected_rows.n as expected_rows,
    actual_rows.n as actual_rows
from expected_rows
cross join actual_rows
where expected_rows.n <> actual_rows.n
