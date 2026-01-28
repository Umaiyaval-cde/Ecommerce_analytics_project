select * from sales_data

--CUSTOMER RANKING BY REVENUE
select 
customerid , sum(totalprice) as revenue , 
rank () over(order by sum(totalprice) desc )
as dr
from sales_data
group by customerid
order by revenue

--TOP PRODUCTS BY QUANTITY 
select description , sum(quantity) as tot_qn ,
dense_rank() over(order by sum(quantity)desc)
as qn_rank
from sales_data
group by description
order by tot_qn desc

--FIRST AND LAST PURCHASE PER CUSTOMER
select
customerid , 
min(invoicedate) as FIRST_PURCHASE , 
max(invoicedate) as LAST_PURCHASE
from sales_data
group by customerid
order by LAST_PURCHASE desc

--CUSTOMER REVENUE PERCENTILE 
select 
percentile_cont(0.25) within group (order by revenue) as p25,
percentile_cont(0.50) within group (order by revenue) as median,
percentile_cont(0.75) within group (order by revenue) as p75

from 
(select customerid, sum(totalprice)  as revenue
from sales_data
group by customerid)
 as tab

--CUMULATIVE MONTHLY REVENUE
select 
year , month ,
sum(totalprice) as monthly_revenue , 
sum(sum(totalprice)) 
over(order by year, month)
as cumulative_revenue
from sales_data
group by year , month
order by year , month

--MOVING AVERAGE
select 
year , month ,
sum(totalprice) as revenue , 
avg(sum(totalprice)) sssss
over(order by year , month
rows between 2 preceding and current row)
as moving_avg
from sales_data
group by year , month
order by year , month






















