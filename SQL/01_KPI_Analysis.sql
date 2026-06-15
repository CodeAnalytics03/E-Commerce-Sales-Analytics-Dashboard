Create database ecommerce_sales;

use ecommerce_sales;

CREATE TABLE superstore (
    row_id INT,
    order_id VARCHAR(50),
    order_date VARCHAR(50),
    ship_date VARCHAR(50),
    ship_mode VARCHAR(50),
    customer_id VARCHAR(50),
    customer_name VARCHAR(255),
    segment VARCHAR(50),
    country VARCHAR(100),
    city VARCHAR(100),
    state VARCHAR(100),
    postal_code VARCHAR(20),
    region VARCHAR(50),
    product_id VARCHAR(50),
    category VARCHAR(100),
    sub_category VARCHAR(100),
    product_name VARCHAR(255),
    sales DECIMAL(10,2),
    quantity INT,
    discount DECIMAL(5,2),
    profit DECIMAL(10,2)
);

DESC superstore;

select count(*)
from superstore;

select * 
from superstore
limit 10;

-- Total Sales 
select 
round(sum(sales), 2) as Total_Sales
from superstore;

-- Total Profit
select
round(sum(profit), 2) as Total_Profit
from superstore; 

-- Total Orders
select
count(Distinct order_id) as Total_Orders
from superstore; 

-- Total Customers
select
count(distinct customer_id) as Total_Customers
from superstore; 

-- Average Order value
select 
round(sum(sales) / count(distinct order_id), 2) as Avg_Order_Value
from superstore;

SHOW WARNINGS;

DESCRIBE superstore;

SELECT *
FROM superstore
ORDER BY row_id DESC
LIMIT 5;