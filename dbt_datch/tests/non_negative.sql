--singular test to check for negative values in gross_amount and net_amount columns
select * from
{{ref('bronze_sales')}}
where gross_amount <0 and net_amount <0