select * from employees; 

select e.*,
max(salary) over() as max_salary
from employees e;
select e.*,
max(salary) over(partition by department_id) as max_salary
from employees e;

select e.*, row_number() over(partition by department_id) as row_n from employees e;

select e.*, row_number() over(partition by department_id order by employee_id) as row_n from employees e;

select * from (select e.*, row_number() over(partition by department_id order by employee_id) as row_n from employees e) x
where x.row_n < 4;

select e.*, rank() over(partition by department_id order by salary desc) as rnk, 
dense_rank() over(partition by department_id order by salary desc) as drnk  from employees e;


select * from (select e.*, rank() over(partition by department_id order by salary desc) as rnk from employees e) x where x.rnk<4;

-- lead and lag will be used when we want to fetch data compared to previous or forward records

select e.*, lag(salary) over(partition by department_id order by employee_id) as prev_emp_sal from employees e;


select e.*, lead(salary) over(partition by department_id order by employee_id) as prev_emp_sal from employees e;