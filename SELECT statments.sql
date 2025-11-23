select *
from parks_and_recreation.employee_salary;

SELECT first_name,  
       last_name,  
       age,  
       (age + 50 / 10 - 10) * 3 AS calculated_value  
FROM parks_and_recreation.employee_demographics;
#PEMDAS
select distinct first_name,gender
from parks_and_recreation.employee_demographics;