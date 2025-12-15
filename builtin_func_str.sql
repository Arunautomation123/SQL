select upper(customerName) from customers;
select lower(customerName) from customers;
select length(customerName) from customers;

select * from customers;

select * from customers where LENGTH(customerName) = 17;

select TRIM('   WELCOME   ');

select TRIM('z' from 'zzoraclez');

select instr('welcome', 'l');

select substr('Oracle', 2, 3);

select substr('Oracle', 3, 3);

select substr('Oracle', 4, 3);

select substr(customerName, 4, 3) from customers;

select concat('Oracle', 'training');

select concat(contactFirstName, contactLastName) FULLNAME from customers;