-- creating database 
create database Retail_sales_Performance ;

-- making the database active 
use Retail_sales_Performance ;



-- SQL Case Study 3: Retail Sales Performance Analysis

-- You have just joined a national retail chain as a data analyst. Your role is to assist the business 
-- intelligence team by analyzing product sales across various categories and regions. The goal is to 
-- monitor trends, identify best-selling products, and uncover performance gaps.
-- Business Questions 

select *
from retail_dataset ;

-- 1. Retrieve all sales records for the last 3 months.

select* 
from retail_dataset
where `date` >= curdate() -interval 3 month ;


-- 2. List the total number of units sold per product.

select product, units_sold
from retail_dataset ;

-- 3. Find the top 5 products by total revenue.

select product, Total_Sales
from retail_dataset
order by Total_Sales desc
limit 5 ;


-- 4. Calculate the profit margin for each product category.
select (Profit/Total_Sales)*100 as profit_margin
from retail_dataset ;

-- rounding the answer to 2 decimal places

select round ((Profit/Total_Sales)*100,2) as profit_margin 
from retail_dataset ;


-- 5. List products with total sales above 10,000.

select product, Total_Sales
from retail_dataset
where Total_Sales > 10000 ;


-- 6. Show total revenue grouped by region.

select region, sum(Total_Sales) as total_revenue
from retail_dataset
group by region ;

-- rounding up the answer to 2 decimal places

select region, round( sum(Total_Sales),2) as total_revenue

from retail_dataset
group by region ;


-- 7. Identify the region with the highest profit.

select region, profit
from retail_dataset
order by profit desc ;

-- The region with the highest profit is East with 4253.23 profit

-- 8. Determine the average number of units sold per sales rep.

select Sales_Rep, avg(Units_Sold) 
from retail_dataset
group by Sales_Rep ;

-- 9. Find the month with the highest total sales.

select Total_Sales, month(Date)
from retail_dataset
order by Total_Sales  desc ;

-- The month with the highest total sales is month 4 (April) with total sales of 9947.2


-- 10. Rank product categories based on total profit.

select Category,sum(Profit)
from retail_dataset
group by category
order by sum(Profit) desc ;

-- rounding up the answer to 2 decimal places
select Category, round(sum(Profit),2)
from retail_dataset
group by category
order by sum(Profit) desc ;


-- 11. Identify sales reps who sold more than 500 units in total.
select Sales_Rep,Units_Sold
from retail_dataset
where Units_Sold > 500 ;

-- 12. Calculate the total cost and profit per product.
select Product, sum(Cost) as total_cost
from retail_dataset
group by Product ;

-- rounding the answer to 2 decimal places 
select Product,round( sum(Cost),2) as total_cost
from retail_dataset
group by Product ;



select Product, sum(Profit) as total_profit
from retail_dataset
group by Product ;

-- rounding the answer to 2 decimal places
select Product, round( sum(Profit),2) as total_profit
from retail_dataset
group by Product ;


-- 13. List the top 3 sales reps by revenue generated.
select Total_Sales,Sales_Rep
from retail_dataset
order by Total_Sales desc 
limit 3 ;


-- 14. Find the products that were sold in all four regions.
select Product
from retail_dataset
group by product
having count(distinct region) = (select count(distinct region) from retail_dataset) ;
-- confirming / doublechecking the answer above
select  region,Product, count(product)
from retail_dataset
group by region,Product
having product = 'to' ;


-- 15. Determine the number of unique products sold in each region.

select region, count(Product)
from retail_dataset
group by region ;
