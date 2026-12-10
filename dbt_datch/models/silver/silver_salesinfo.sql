with sales as(
    select sales_id,gross_amount,payment_method,product_sk,customer_sk,
    {{multiply("unit_price","quantity")}} as calculated_gross_amount
    from {{ref("bronze_sales")}}
)
,customer as(
    select customer_sk,gender from {{ref("bronze_customer")}}
)
,product as(
    select product_sk,category from {{ref("bronze_product")}}
)
,join_query as(
   select s.sales_id,s.gross_amount,s.payment_method,p.category,c.gender
   from sales s join product p on s.product_sk=p.product_sk
   join customer c on c.customer_sk=s.customer_sk
)

--which gender performed well in each category by amount desc

select category,gender,sum(gross_amount)as total_sales
from join_query
group by category,gender
order by category,total_sales desc