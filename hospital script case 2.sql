-- creating a database
create database hospital_portfolio;

-- making the database active
use hospital_dataset;

-- inserting table

-- SQL Case Study 2:
 -- Hospital Patient Records Analysis 
-- You are a data analyst at Lifecare Multispecialty Hospital. Your objective is to help the 
-- operations team uncover trends in patient demographics, diagnosis, cost, and departmental 
-- activity. Analyze the dataset and generate insights to support hospital planning and 
-- performance improvement.
-- Business Questions 

select*
from hospital_dataset;


-- 1. Retrieve records of patients with length of stay greater than 7 days.

select patient_id,gender,age, diagnosis, admission_date,discharge_date,treatment_cost,doctor,Length_of_Stay
from hospital_dataset
where Length_of_Stay > 7 ;

-- deep down analysis of how many patients  whose record of lenght of stay is greater than 7
select count(Patient_ID)
from hospital_dataset
where Length_of_Stay > 7 ;

-- 559 patients have record of length of stay greater than 7


-- 2. Find the average treatment cost across all patients.

select  avg(treatment_cost)
from hospital_dataset;

-- rounding the answer to 2 decimal places

select round( avg(treatment_cost),2)
from hospital_dataset;


-- 3. Count how many patients were treated in each department.
select department,count(Patient_ID)
from hospital_dataset
group by department ;


-- 4. Determine the most frequent diagnoses.
select diagnosis,count(diagnosis)
from hospital_dataset
group by diagnosis
order by count(diagnosis) desc ;

-- the most frequent diagnosis is Migraine , coming up top most with frequency of 233. 

-- 5. Count male and female patients in each department.
select department,gender,count(gender)
from hospital_dataset
group by department, gender ;

-- 6. Calculate the average stay duration by diagnosis.
select diagnosis, avg(Length_of_Stay)
from hospital_dataset
group by diagnosis ;

-- rounding the no to 2 decimal places 
select diagnosis, round(avg(Length_of_Stay),2)
from hospital_dataset
group by diagnosis ;


-- 7. Identify departments with average treatment cost above 5000.

select department,avg(Treatment_Cost)
from hospital_dataset
group by department
having avg(Treatment_Cost) > 5000 ;

-- rounding the answer to 2 decimal places

select department,round(avg(Treatment_Cost),2)
from hospital_dataset
group by department
having avg(Treatment_Cost) > 5000 ;


-- 8. Count patient admissions by month.

select patient_id, month(Admission_Date) as month_of_admission
from hospital_dataset;
 
select month(Admission_Date) as month_of_admission, count(Patient_ID)
from hospital_dataset
group by month(Admission_Date) ;

-- 9. Categorize patients by age group using credit logic.
-- getting the age range of the patients
select age
from hospital_dataset
order by age desc ;

select age,
case
when age < 35 then 'young age'
when age >35 and age <=65 then 'middle age'
else 'old age'
end as age_group
from hospital_dataset
group by age ;


-- 10. Find the earliest and latest admission dates for each department.
select Admission_Date
from hospital_dataset
order by Admission_Date desc ;
-- the latest date is 2025-05-17

select Admission_Date
from hospital_dataset
order by Admission_Date asc ;
-- the earliest date is 2024-05-18


-- 11. Identify the department with the highest average length of stay.

select Department, avg(Length_of_Stay)
from hospital_dataset
group by Department
order by avg(Length_of_Stay) desc ;

-- round the answer to 2 decimal places 
select Department,round( avg(Length_of_Stay),2)
from hospital_dataset
group by Department
order by avg(Length_of_Stay) desc ;

-- General medicine department has the highest lenght of stay with the score of 9.05 

-- 12. Determine the total treatment cost attributed to each doctor.

select doctor, sum(Treatment_Cost) as total_treatment_cost
from hospital_dataset
group by doctor ;


-- 13. List all patients discharged after more than 10 days.

select Patient_ID
from hospital_dataset
where Length_of_Stay > 10 ;

-- 14. Find diagnoses with the highest average treatment cost.

select Diagnosis, avg(Treatment_Cost)
from hospital_dataset
group by Diagnosis
order by avg(Treatment_Cost) desc ;

-- rounding the answer to 2 decimal places 
select Diagnosis, round(avg(Treatment_Cost),2)
from hospital_dataset
group by Diagnosis
order by avg(Treatment_Cost) desc ;
-- the diagnoses with the highest average treatment cost is Migraine with average treatment cost of 5530.52


-- 15. Count how many patients each doctor has treated.
select doctor, count(Patient_ID)
from hospital_dataset
group by doctor ;


