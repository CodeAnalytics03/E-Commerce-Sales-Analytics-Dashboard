-- Top 10 Products by sales (Which products generate the highest revenue?)
select product_name, round(sum(sales), 2) as total_sales
from superstore
group by product_name
order by total_sales desc
limit 10;

-- Top 10 Products by Profit (Which products are most profitable?)
select
product_name, round(sum(profit), 2) as total_profit
from superstore
group by product_name
order by total_profit desc
limit 10;

-- Category Performance (Which category contributes the most revenue and profit?)
select
category, 
round(sum(sales), 2) as sales,
round(sum(profit), 2) as profit
from superstore
group by category
order by sales desc;

-- Sub-Category Performance (Which Sub-category contributes the most revenue and profit?)
select 
sub_category,
round(sum(sales), 2) as sales,
round(sum(profit), 2) as profit
from superstore
group by sub_category
order by sales desc;

-- Loss-Making Products (Which products are causing losses?)
select 
product_name, 
round(sum(profit), 2) as total_loss
from superstore
group by product_name
having total_loss < 2
order by total_loss asc
limit 20;

