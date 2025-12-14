
CREATE TABLE students(NAME varchar(10) NOT NULL, SID INT(3) NOT NULL, MARKS INT(3));

drop table students;

DESCRIBE students;

insert into students values('Arun', 101, 50);
insert into students values('Ram', 102, 58);

insert into students values('Ram', 101, 58);
 
select * from students;

insert into students values(NULL, 104, 50);

insert into students values(NULL, 103, 50);

-- column level
CREATE TABLE students(NAME varchar(10) NOT NULL, SID INT(3) UNIQUE, MARKS INT(3));

-- table level creation
CREATE TABLE students(NAME varchar(10), SID INT(3), MARKS INT(3), unique(SID, NAME));

-- primary key
CREATE TABLE students(NAME varchar(10), SID INT(3) primary key, MARKS INT(3), unique(SID, NAME));

CREATE TABLE students(NAME varchar(10), SID INT(3), MARKS INT(3), unique(SID, NAME), primary key(SID));

-- composite key
CREATE TABLE students(NAME varchar(10), SID INT(3), CLASS INT(2), MARKS INT(3), primary key(SID, CLASS));


-- foriegn key
create table school(sno int(3), sname varchar(15), marks int(3), primary key(sno));

insert into school values(101, 'arun', 90);
insert into school values(102, 'kiran', 70);
insert into school values(103, 'amit', 80);
select * from school;

DROP TABLE library;
drop table school;
create table library(sno int(3), foreign key(sno) references school(sno), book_name varchar(10));
insert into library values(102, 'java');
insert into library values(108, 'c');
insert into library values(null, '.net');

select * from library;
DELETE FROM school where sno=102; -- NOT possible

DELETE FROM library where sno=102; -- possible

-- ON delete cascade
create table library(sno int(3), foreign key(sno) references school(sno) ON delete cascade, book_name varchar(10)); 

