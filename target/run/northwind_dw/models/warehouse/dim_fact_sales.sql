
    

    create  table
      "northwind"."main_warehouse"."dim_fact_sales__dbt_tmp"
  
    
    as (
      -- grain: 1 แถว = สินค้า 1 รายการในใบสั่งซื้อ 1 ใบ
with order_details as (
    select 'current' as source_system, * from "northwind"."main_staging"."stg_order_details"
    union all
    select 'legacy' as source_system, * from "northwind"."main_staging"."stg_legacy_order_details"
),
orders as (
    select 'current' as source_system, * from "northwind"."main_staging"."stg_orders"
    union all
    select 'legacy' as source_system, * from "northwind"."main_staging"."stg_legacy_orders"
)
select
    cast(strftime(o.order_date, '%Y%m%d') as integer) as order_date_key,
    dc.customer_key,
    de.employee_key,
    dp.product_key,
    coalesce(ds.shipper_key, 0) as shipper_key,
    od.source_system,
    od.order_id,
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
join "northwind"."main_warehouse"."dim_customer" dc on dc.customer_id = o.customer_id
join "northwind"."main_warehouse"."dim_employee" de on de.employee_id = o.employee_id
join "northwind"."main_warehouse"."dim_product"  dp on dp.product_id = od.product_id
left join "northwind"."main_warehouse"."dim_shipper" ds on ds.shipper_id = o.shipper_id
    );
    
  