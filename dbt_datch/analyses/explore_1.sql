--selecting columns from lookup and bronze_sales tables and joining them on customer_id and customer_sk respectively
-- select * from {{ref('lookup')}} left join {{ref('bronze_sales')}} 
-- on {{ref('lookup')}}.customer_id = {{ref('bronze_sales')}}.customer_sk

