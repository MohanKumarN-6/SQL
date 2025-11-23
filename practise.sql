-- create database if not exists `awesome chocolates`;
-- show tables;
-- desc sales;
select * from sales;
select * from products;
select SaleDate, Amount,Customers from sales;

select SaleDate,Amount,Boxes, GeoID,PID  from sales
where GeoID='g1'            --  --where is linke filtering
order by PID,amount desc;   -- ----sorting

select * from sales
where amount > 1000 and SaleDate >= '2022-01-01';
-- YY-MM---DD

-- select  SaleDate,Amount from Sales as s
-- where Amount>= 2000 and year(s.saleDate)=2022;
-- gives year() gives year portion of the date 

select *from Sales as s
-- where boxes >0 and boxes <=50;
where boxes between 0 and 50
order by boxes asc;

select PID,count(*) as total_sales, sum(Amount) as total_amount, from Sales as S
group by PID;

select p.PID,p.Category,count(*) as total_sales,sum(s.Amount)
 from Sales as s
 join products as P on P.PID=s.PID
 group by P.Category,P.PID
 order by P.PID asc;
 
 select SaleDate,Amount,Boxes,weekday(SaleDate) as 'Day_of_the_week'
 from Sales
 where weekday(saleDate)=4;
 
select * from people
where team in ('Delish','Juices');
--  like or  

select saledate, amount,
case
	when amount <1000 then 'under 1k'
    when amount <5000 then 'under 5k'
    when amount <10000 then 'under 10k'
    else '10k mor more'
end as 'Amount category'
from Sales;

select s.SaleDate,s.Amount,p.Salesperson,s.SPID
from sales as s
join people as p on p.SPID=s.SPID;

select * 
from Sales as s
left join people as p on p.SPID =s.spid;
    
create table enrollments(
	en_id INT primary key,
    student_id int,
    course varchar(100),
    foreign key(student_id) references students(student_id)
    );
    
    foreign key (student_id) references student(student_id)
    );







