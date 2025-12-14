select curdate();
select curtime();
select now();

select sysdate();

select month('2019-05-19');
select year('2019-05-19');

select * from customers where year(HIRE_DATE)='1987';
select * from customers where month(HIRE_DATE)='6';
select * from customers where monthname(HIRE_DATE)='June';