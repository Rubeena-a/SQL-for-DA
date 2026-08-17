/* Exercise - 1: 
1. Create a Database ‘Classroom’
2. Create a table named ‘Science_class’ with the following properties
3. Cloumns (Enrollment_no INT, Name VARCHAR, Science_Marks INT*/
create table science_class
(Enrollment_no INT, Name VARCHAR, Science_Marks INT);

/*Exercise - 2:
1. Insert the following data into Science_class using insert into command */
insert into science_class values (1,'Popeye',33);
insert into science_class values (2,'Olive',54);
insert into science_class values (3,'Brutus',98);
select * from science_class;
/*2. Import data from csv file ’Student.csv’ attached in resources to Science_class to insert data of next 8 students*/
copy science_class from 'C:\Program Files\PostgreSQL\16\data\data_copy\Student.csv' delimiter ',' csv header;

/* Ex -3 
1. Retrieve all data from the table ‘Science_Class’
*/
select * from science_class;
/*2. Retrieve the name of students who have scored more than 60 marks*/
select name from science_class where science_marks > 60;
/*3. Retrieve all data of students who have scored more than 35 but less 
than 60 marks*/
select * from science_class where science_marks > 35 and science_marks < 60;
/*4. Retrieve all other students i.e. who have scored less than or equal to 
35 or more than or equal to 60*/
select * from science_class where science_marks <= 35 or science_marks >= 60;

/* another method */
select * from science_class where science_marks between 35 and 60;
select * from science_class where science_marks not between 35 and 60;

/* Exercise - 4:
1. Update the marks of Popeye to 45
*/
update science_class set science_marks = 45 where name = 'Popeye';
select * from science_class;
/* 2. Delete the row containing details of student named ‘Robb’*/
delete from science_class where name = 'Robb';
select * from science_class;
/* 3. Rename column ‘Name’ to ‘student_name*/
alter table science_class rename name to student_name;
select * from science_class;
