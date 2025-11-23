select * from parks_and_recreation.employee_salary;

SELECT *
FROM parks_and_recreation.employee_demographics
-- where first_name like 'a%'; 
-- where birth_date='1994-03-27'
;

-- select * from parks_and_recreation.employee_salary
-- where (first_name='Leslie' and salary=75000) or employee_id=2;

-- like statments % or _
select * from parks_and_recreation.employee_demographics
where first_name like 'a__%' and birth_date like '19%'
order by age desc
limit 1;