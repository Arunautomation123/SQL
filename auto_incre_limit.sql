create table students3(sno INT(5) primary key auto_increment, sname varchar(15), marks int(5));

insert into students3(sname, marks) values('Arun', 67);
insert into students3(sname, marks) values('Ram', 78);
insert into students3(sname, marks) values('Suri', 87);

describe students3;

select * from students3;
drop table students3;

delete from students3 where sno=2;
  
-- specify starting value for incremenet
alter table students3 auto_increment=10;


-- limit records in table
select * from students3 limit 2;

select * from students3 limit 2, 3;
