select * from employees;


-- case statment
select employee_id, salary,
CASE
when salary > 10000 then 'Higher salary'
when salary <1000 then 'lower salary'
else 'No salary'

end as Product
from employees;

-- case expression

select employee_id, salary,
CASE salary
when 10000 then 'Higher salary'
when 5000 then 'lower salary'
else 'No salary'

end as Product
from employees;