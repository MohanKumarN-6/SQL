select gender,avg(age)
from parks_and_recreation.employee_demographics
where avg(age)>40
group by gender;

select gender,avg(age)
from parks_and_recreation.employee_demographics
group by gender
having avg(age)>40;

select occupation,avg(salary)
from parks_and_recreation.employee_salary
group by occupation
having occupation like '%manager' and avg(salary)>70000;

select occupation,avg(salary)
from parks_and_recreation.employee_salary
where occupation like '%manager' and avg(salary)>70000
group by occupation;

-- limit
select * from parks_and_recreation.employee_demographics
order by age desc
limit 2,3;

-- --aliasing
select gender,avg(age) as avg_age
from parks_and_recreation.employee_demographics
group by gender
having avg_age>40;  