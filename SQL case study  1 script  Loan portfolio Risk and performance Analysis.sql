-- creating a database
create database Loan_portfolio;
-- make the database active 
use loan_portfolio;

-- SQL Case Study 1: Loan Portfolio Risk & Performance Analysis
-- You work at CapitalWave Microfinance Bank as a data analyst. Your task is to help the Risk 
-- and Credit team evaluate the performance of the loan portfolio. Use the data provided to 
-- extract insights that can support decision-making on approvals, defaults, and customer 
-- profiling.

-- Business Questions
select*
from loan_dataset;

-- 1. Extract all records where the loan status is 'Defaulted'.
select*
from loan_dataset
where loan_status = 'Defaulted';

select loan_status,count(loan_status)
from loan_dataset
group by loan_status
having loan_status = 'Defaulted';

-- The no of defaulted in loan_status is 267


-- 2. Identify loans where monthly income is below 2000.

select*
from loan_dataset
where monthly_income < 2000;

-- counting the no that returned as monthly_income below 2000 for my analysis

select count(monthly_income)
from loan_dataset;

--  1000 loans returned as monthly_income below 2000.



-- 3. Group loan records by loan purpose and count each category.

select loan_purpose , count(Loan_Purpose)
from loan_dataset
group by loan_purpose;


-- 4. Calculate the average credit score of customers who have defaulted.
select loan_status,avg(credit_score)
from loan_dataset
group by loan_status
having loan_status = 'defaulted';


-- 5. Count the number of loans in each status category.
select loan_purpose, count(loan_amount)
from loan_dataset
group by loan_purpose;


-- 6. Find the average interest rate for each loan purpose.

select loan_purpose,avg(interest_rate) 
from loan_dataset
group by loan_purpose;

select loan_purpose,round(avg(interest_rate),2)
from loan_dataset
group by loan_purpose;


-- 7. Identify the employment status with the most loan defaults.
select employment_status, loan_status, count(loan_status)
from loan_dataset
group by employment_status, loan_status
having loan_status = 'defaulted'
order by count(loan_status) desc;

-- the employment status with the most loan default is employed with count of 71 defaulted loan cases.


-- 8. Determine the average loan amount for each employment status.

select employment_status,avg(loan_amount)
from loan_dataset
group by employment_status;

select employment_status,round(avg(loan_amount),2)
from loan_dataset
group by employment_status;


-- 9. List the total number of loans with terms greater than 36 months.
select count(loan_term)
from loan_dataset
where loan_term > 36;


-- 10. For each loan status, show the minimum and maximum loan amounts.

select loan_status,min(loan_amount)
from loan_dataset
group by loan_status;

select loan_status,max(loan_amount)
from loan_dataset
group by loan_status;

-- 11. Count how many loans have credit scores less than 600 and were approved.

select loan_status,count(credit_score)
from loan_dataset
group by loan_status 
having count(credit_score) < 600 and loan_status = 'approved';


-- 12. Classify customers into credit bands based on credit score.
-- checking the range of credit _scores first

select credit_score
from loan_dataset;

select  credit_score,count(credit_score),
case
when credit_score <  400 then 'credit band C'
when credit_score >  400 and credit_score <= 650 then 'credit band B'
else 'credit band A'
end as credit_band
from loan_dataset
group by credit_score;


-- 13. Rank loan purposes by the total loan amount issued.

select loan_purpose,count(loan_amount)
from loan_dataset
group by loan_purpose
order by count(loan_amount) desc;


-- 14. Show the loan count grouped by gender and employment status.

select gender, employment_status, count(loan_amount)
from loan_dataset
group by gender, employment_status;


-- 15. List customers with approved loans over 30000 and credit score above 700.

select customer_id, loan_status,loan_amount,credit_score
from loan_dataset
where loan_status = 'approved' and loan_amount > 30000 and credit_score > 700 ;

-- counting how many customers are invloved in question no 15

select  count(credit_score)
from loan_dataset
where loan_status = 'approved' and loan_amount > 30000 and credit_score > 700 ;

-- there are 24 customers with approved loans over 30000 and credit score above 700.