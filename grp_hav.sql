select country, max(creditLimit) from customers group by country;

select country, avg(creditLimit) from customers group by country;

select country, count(*) from customers group by country order by count(*) desc;
 
select country, min(creditLimit), max(creditLimit) from customers group by country;
select * from employees;

select officeCode, jobTitle, count(*) from employees where officeCode=6 group by officeCode, jobTitle;

select officeCode, jobTitle, count(*) from employees group by officeCode, jobTitle having count(*) > 1;

select officeCode, jobTitle, count(*) from employees where officeCode != 4 group by officeCode, jobTitle having count(*) > 1;

select * from employees order by reportsTo;

select * from employees order by reportsTo desc;