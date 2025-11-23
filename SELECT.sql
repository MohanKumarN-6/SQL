use parks_and_recreation;

select first_name,
last_name,
age,
(age+10)*50
from parks_and_recreation.employee_demographics;
#PEMDAS

select distinct gender 
from parks_and_recreation.employee_demographics;

select distinct first_name,gender 
from parks_and_recreation.employee_demographics;