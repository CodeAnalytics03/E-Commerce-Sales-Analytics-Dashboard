-- Regional Performance
select
region,
round(sum(sales), 2) as sales,
round(sum(profit), 2) as profit
from superstore
group by region
order by sales desc;

-- Top 10 States by Sales
select 
state,
round(sum(sales), 2) as sales
from superstore
group by state
order by sales desc
limit 10;

-- Top 10 States by Profit
select
state,
round(sum(profit), 2) as profit
from superstore
group by state
order by profit desc
limit 10;

-- Loss-Making States
select
state,
round(sum(profit), 2) as profit
from superstore
group by state
having profit < 2
order by profit asc;
