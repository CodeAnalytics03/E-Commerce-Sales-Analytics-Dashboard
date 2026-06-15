-- Top Customers by Sales
select 
customer_name, 
round(sum(sales), 2) as sales
from superstore
group by customer_name
order by sales desc
limit 10;

-- Top Customers by Profit
select 
customer_name,
round(sum(profit), 2) as profit
from superstore
group by customer_name
order by profit desc
limit 10;

-- Segment Analysis
select 
segment,
count(distinct customer_id) as customers,
round(sum(sales), 2) as sales,
round(sum(profit), 2) as profit
from superstore
group by segment;