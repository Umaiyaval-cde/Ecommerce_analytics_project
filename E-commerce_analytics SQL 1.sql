select * from sales_data

--TOTAL NO. OF DISTINCT CUSTOMERS - 4338
select count(distinct customerid) as total_customers
from sales_data

-- TOTAL NUMBER OF DISTINCT PRODUCTS - 3877
select count( distinct description ) as total_products
from sales_data

--TOTAL REVENUE - 8887208.89
select sum(totalprice) as total_revenue
from sales_data

--TOTAL QUANTITY SOLD - 5152002
select sum(quantity) as total_quantity
from sales_data

/* DATE & TIME FUNCTION*/

--DAILY REVENUE 
select date(invoicedate) as date , 
sum(totalprice) as daily_revenue
from sales_data
group by date(invoicedate)
order by date(invoicedate)

--MONTHLY REVENUE
select (month , year ) as month_year , 
sum(totalprice)
from sales_data
group by month,year
order by month,year

--DAY-OF-WEEK REVENUE
select extract (dow from invoicedate) as dow ,
sum(totalprice)
from sales_data
group by dow
order by dow 

/* BASIC FILTERING */

--REVENUE FROM GERMANY - 228678.40
select sum(totalprice) as revenue_germany
from sales_data 
where country = 'Germany'

-- ORDER AFTER JULY 2011 - 222026
select count(*) as orders_after_july
from sales_data
where InvoiceDate >= '2011-07-01'

--ORDER PLACED BEFORE 10 AM - 30994
select count(*) as morning_orders
from sales_data
where extract (hour from invoicedate) < 10

/* PROGRESSIVE SUBQUERIES */

--CUSTOMERS WHO SPENT ABOVE AVERAGE
select customerid , sum(totalprice) revenue
from sales_data
group by customerid
having sum(totalprice) >
    (select avg(total_revenue)
     from  (select customerid , sum(totalprice) as total_revenue
           from sales_data
           group by customerid) as t)

-- PRODUCT WITH ABOVE AVERAGE ORDER QUANTITY
select description , sum(quantity) as total_qty
from sales_data
group by description 
having sum(quantity) > (select avg(qty)
      from
      (select description , sum(quantity) as qty
          from sales_data
          group by description)  as t  )














