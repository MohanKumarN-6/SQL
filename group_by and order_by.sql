select gender from parks_and_recreation.employee_demographics
group by gender;

select gender , count(*) as counted_rows from parks_and_recreation.employee_demographics
group by gender; 

select occupation,avg(salary) from parks_and_recreation.employee_salary
group by occupation,salary; 

select gender , avg(age),min(age),max(age),count(age)
from parks_and_recreation.employee_demographics
group by gender;

select *
from parks_and_recreation.employee_demographics
order by gender,age desc;