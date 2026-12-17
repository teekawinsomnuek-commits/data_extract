-- fact_sales row count must equal the row count of both raw systems
with source_count as (
    select count(*) as n
    from (
        select 1 from {{ source('raw', 'order_details') }}
        union all
        select 1 from {{ source('raw', 'legacy_order_details') }}
    )
),
warehouse_count as (
    select count(*) as n from {{ ref('fact_sales') }}
)
select s.n as source_rows, w.n as warehouse_rows, w.n - s.n as difference
from source_count s
cross join warehouse_count w
where w.n <> s.n
