select * from employees;

create view employees_v1 as select employeeNumber, firstName from employees;


select * from employees_v1;
drop view employees_v1;


-- index
create index employee_idx on employees (firstName);
drop index employee_idx on employees;