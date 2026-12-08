-- select * from
-- dbt_project1.source.fact_sales;

select * from
{{ source('source', 'fact_sales') }}