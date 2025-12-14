select * from STUDENT1;
INSERT INTO STUDENT1 VALUES(107, 'Vijay', 78);
select * from STUDENT1 where SNAME like 'S%';
select * from STUDENT1 where SNAME like '%i';
select * from STUDENT1 where SNAME like 'S%i';

select * from STUDENT1 where SNAME like '%j%';

select * from STUDENT1 where SNAME not like 'S%';

select * from STUDENT1 where SNAME like '%A_';

select * from STUDENT1 where SNAME like '____';
-- _ reprents each character