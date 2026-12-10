with cte as(
    select *,
    row_number() over(partition by id order by timestamp desc) as dedup_id
    from {{source('source','items')}}
)
select id,name,category,Timestamp 
from cte 
where dedup_id=1