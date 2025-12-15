-- display employees whose salary is less than of ellen's salary
select * from employees;
select salary, first_name from employees where first_name='Lex'; -- outer query
select salary, first_name from employees where salary<17000; -- inner

select salary, first_name from employees where salary < (select salary from employees where first_name='Lex');

-- 2nd highest salary
select salary from employees where salary < (select max(salary) from employees);

-- 3rd highest salary
select max(salary) from employees where salary < (select max(salary) from employees where salary < (select max(salary) from employees));

select salary, employee_id from employees where salary > (select salary from employees where employee_id=150);

select * from employees where salary = (select max(salary) from employees);

-- multi row sub queries

select * from employees where salary in (select salary from employees where department_id=30);

select * from employees where salary < any(select salary from employees where department_id=30);

select * from employees where salary > any(select salary from employees where department_id=30);

select * from employees where salary < all(select salary from employees where department_id=30);

select * from employees where salary > all(select salary from employees where department_id=30);


select first_name, employee_id, department_id, (select department_name from departments where employees.department_id=departments.department_id) 
dname from employees;

select * from employees where salary < (select max(salary) from employees) 
and hire_date > (select hire_date from employees where salary=(select max(salary) from employees));