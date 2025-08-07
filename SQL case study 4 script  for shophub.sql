-- creating a database 
create database shophub ;

-- making the database active 

use shophub ;

-- imported the datasets

-- SQL Case Study 4: E-commerce Customer Order Analysis 
-- You have been hired as a freelance data analyst by ShopHub, a fast-growing e-commerce 
-- platform. The company wants to optimize its customer experience, identify sales trends, and 
-- improve payment tracking. They have provided you with three relational tables: customers, 
-- orders, and payments. Use your SQL skills to join, filter, aggregate, and analyze the data to 
-- uncover actionable insights.
-- Available Tables:
-- • customers (customer_id, customer_name, country)
-- • orders (order_id, customer_id, order_date, order_total)
-- • payments (payment_id, order_id, payment_date, amount_paid)
-- Business Questions 

select*
from customer ;

select*
from orders ;

select*
from payments ;


-- 1. List all customers and their corresponding total number of orders.

select customer_name,order_total
from customer c
inner join orders o 
on
c.customer_id = o.customer_id ;


 -- 2. Find the total sales generated per country.
 select  country, amount_paid
 from customer c 
 inner join orders o
 on 
 c.customer_id = o.customer_id
 inner join payments p 
 on 
 o.order_id = p.order_id ;
 
 
-- 3. List all customers who have made more than 2 orders.
select c.customer_id, customer_name, count(order_id)
from customer c 
inner join orders o
on 
c.customer_id = o.customer_id
group by c.customer_id,customer_name
having count(order_id) > 2 ;

-- 4. Calculate the total amount paid by each customer.
select c.customer_id,customer_name,sum(amount_paid)
from customer c 
inner join orders o
on 
c.customer_id = o.customer_id
inner join payments p 
on 
o.order_id = p.order_id 
group by c.customer_id,customer_name ;


-- 5. Identify orders that have not been paid in full (assume partial payment means order_total > 
-- amount_paid).
select customer_name,c.customer_id, o.order_id
from customer c 
inner join orders o
on 
c.customer_id = o.customer_id
inner join payments p 
on 
o.order_id = p.order_id where order_total > amount_paid ;
 

-- 6. Display customers whose total paid amount exceeds $1000.

select customer_name,c.customer_id, amount_paid
from customer c 
inner join orders o
on 
c.customer_id = o.customer_id
inner join payments p 
on 
o.order_id = p.order_id 
where  amount_paid > 1000 ;

-- 7. Find the average time between order date and payment date.

select avg(payment_date - order_date ) 
from orders o 
inner join payments p 
on 
o.order_id = p.order_id ;
 
-- 8. Retrieve all orders with no matching payment records.
select c.customer_id, customer_name,o.order_id,order_date,order_total,payment_id, payment_date, amount_paid
from customer c 
inner join orders o
on 
c.customer_id = o.customer_id
left join payments p 
on 
o.order_id = p.order_id  ;
  

-- 9. Show the number of orders placed each month and total revenue per month.

select date_format(order_date,'%y-%m') as month, sum(amount_paid) as total_revenue
from orders o 
inner join payments p 
on 
o.order_id = p.order_id 
group by month
order by month desc ;



-- 10. List all customers who made a purchase in the last 3 months.
select c.customer_id, customer_name,o.order_id,order_date,order_total
from orders o 
inner join customer c 
on 
c.customer_id = o.customer_id
where `order_date` >= curdate() -interval 3 month ;


-- 11. Join the tables to list order ID, customer name, order total, amount paid, and outstanding 
-- balance.
select customer_name, o.order_id, order_total, amount_paid, sum( order_total - amount_paid) as outstanding_balance 
from customer c 
inner join orders o
on 
c.customer_id = o.customer_id
inner join payments p 
on 
o.order_id = p.order_id 
group by customer_name, o.order_id, order_total, amount_paid ;

-- rounding the answer to 2 decimal places 
select customer_name, o.order_id, order_total, amount_paid, round(sum( order_total - amount_paid),2) as outstanding_balance 
from customer c 
inner join orders o
on 
c.customer_id = o.customer_id
inner join payments p 
on 
o.order_id = p.order_id 
group by customer_name, o.order_id, order_total, amount_paid ;


-- 12. Display customers who haven’t made any payment at all.

select customer_name, o.order_id, order_total,payment_id,payment_date, amount_paid 
from customer c 
inner join orders o
on 
c.customer_id = o.customer_id
left join payments p 
on 
 o.order_id = p.order_id 
where  p.amount_paid is null ;


-- 13. Find the top 5 customers by total payment amount.
select customer_name,c.customer_id,o.order_id,order_total,sum(amount_paid)
from customer c 
inner join orders o
on 
c.customer_id = o.customer_id
inner join payments p 
on 
o.order_id = p.order_id
group by customer_name,customer_id,order_id,order_total
order by sum(amount_paid) desc 
limit 5 ;


-- 14. Calculate the percentage of orders that were paid in full.

select count(amount_paid) as no_that_paid_in_full
from orders o 
inner join payments p 
on 
o.order_id = p.order_id 
where amount_paid >= order_total ;


-- 15. Rank countries based on the average payment amount per order.
select country, avg(amount_paid)
from customer c 
inner join orders o
on 
c.customer_id = o.customer_id
inner join payments p 
on 
o.order_id = p.order_id
group by country ;

-- rounding the answer to 2 decimal places 

select country, round( avg(amount_paid),2)
from customer c 
inner join orders o
on 
c.customer_id = o.customer_id
inner join payments p 
on 
o.order_id = p.order_id
group by country ;

