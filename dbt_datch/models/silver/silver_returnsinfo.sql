with returns as(
    select sales_id,product_sk,store_sk,returned_qty,return_reason,refund_amount 
    from {{ref('bronze_returns')}}
),
customer as(
    select gender,customer_sk
    from {{ref("bronze_customer")}}
),
product as(
    select product_sk,category,department,product_name
    from {{ref("bronze_product")}}
),
join_query as(
    select r.sales_id,r.product_sk,r.store_sk,r.returned_qty,r.return_reason,r.refund_amount,
    p.category,p.department,p.product_name
    from returns r
    join product p on r.product_sk=p.product_sk
)
--find the total returned quantity and total refund amount for each product category,
--broken down by customer gender.

select category,c.gender,sum(returned_qty) as returned_qty,sum(refund_amount) as total_refund_amount
from join_query join customer c on join_query.store_sk=c.customer_sk
group by category,gender
order by category,total_refund_amount desc