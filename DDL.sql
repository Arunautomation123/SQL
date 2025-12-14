USE mydb;

CREATE TABLE student2(NAME VARCHAR(10), SID INT(5));

describe student2; 

INSERT INTO student2 values('ARUN', 25);
INSERT INTO student2 values('RAMESH', 26);
INSERT INTO student2 values('SURESH', 27);

SELECT * FROM student2;
COMMIT;

-- Add new column
ALTER TABLE student2 ADD(GRADE VARCHAR(2));

-- drop the column
ALTER TABLE student2 DROP COLUMN GRADE;

-- modify the existing column
ALTER TABLE student2 modify column NAME VARCHAR(20);

-- rename the column
ALTER TABLE student2 RENAME column NAME TO SNAME;

SET autocommit=0;
SET SQL_SAFE_UPDATES = 0;

select * from student2;

DELETE from student2;
-- delete the transaction permanently
commit;

rollback;

INSERT INTO student2 VALUES('Vrudhvi', 28);
INSERT INTO student2 VALUES('Prudhvi', 29);

truncate TABLE student2;

-- Rename table

use sys;
RENAME TABLE sys_config to sys_config_new;
