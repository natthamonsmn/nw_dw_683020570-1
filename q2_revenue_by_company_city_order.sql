--Q2 ลูกค้า 5 อันดับแรกตามยอดขาย และอยู่เมืองใด
select
    c.customer_id,
    c.first_name,
    c.last_name,
    c.city,
    c.company,
    round(sum(f.net_amount),2) as revenue
from main_warehouse.fact_sales as f
join main_warehouse.dim_customer as c
    on f.customer_key = c.customer_key
group by
    c.customer_id,
    c.first_name,
    c.last_name,
    c.city,
    c.company
order by revenue DESC
limit 5;
