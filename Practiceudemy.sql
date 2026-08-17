Create table customer_table(
Cust_id INT,
first_name VARCHAR,
last_name VARCHAR,
age int,
email_id varchar
);


insert into customer_table values
(1,'rio', 'Lee', 20,'riolee@gmail.com');

insert into customer_table(cust_id,first_name,age,email_id) 
values (2, 'dee',34,'dee23@gmail.com');


insert into customer_table values
(3,'ere','fg',34,'eregf@gmail.com'),
(4,'fre','fg',14,'fregf@gmail.com'),
(5,'rre','fg',45,'rregf@gmail.com'),
(6,'are','fg',36,'aregf@gmail.com');


update customer_table set last_name = 'kang' where cust_id=5;
update customer_table set email_id = 'rrekang5@gmail.com' where cust_id=5;
update customer_table set last_name ='wan' where cust_id=4;
update customer_table set last_name ='rang' where cust_id=3;
update customer_table set email_id ='ererang3@gmail.com' where cust_id=3;
update customer_table set email_id ='frewan4@gmail.com' where cust_id=4;

select * from customer_table;

copy customer_table from 'C:\Program Files\PostgreSQL\16\data\data_copy\copy.csv' delimiter ',' csv header;


copy customer_table from 'C:\Program Files\PostgreSQL\16\data\data_copy\copytext.txt' delimiter ',';

select first_name from customer_table;

select first_name, last_name from customer_table;

select distinct first_name from customer_table;

select distinct * from customer_table;

copy customer_table from 'C:\Program Files\PostgreSQL\16\data\data_copy\copytext.txt' delimiter ',';

select * from customer_table;
select distinct * from customer_table order by cust_id asc;

/* where clause */
select distinct first_name from customer_table where age > 25;

select * from customer_table where first_name ='Jay';

/* And and Or operator with where clause:*/
select first_name, last_name, age from customer_table where age >20 and age<30;
select first_name, last_name, age from customer_table where age <20 or age>=30;

select * from customer_table where not age=25;

select * from customer_table where not age=25 and not first_name = 'Jay';

/* update */

select * from customer_table where cust_id = 2;

update customer_table set last_name = 'lie' where cust_id = 2;
update customer_table set email_id = 'gee123@gmai.com' where first_name ='Gee' and last_name ='Etch';

select distinct * from customer_table;

/* delete */

delete from customer_table where cust_id = 6;
delete from customer_table where age > 35;
delete from customer_table where first_name ='evd';

select * from customer_table order by cust_id;

/* alter */
/* add column*/
Alter table customer_table add test varchar(255);
/* drop column*/
alter table customer_table drop test;
/* drop column*/
alter table customer_table drop column test;
/* change type of column*/
alter table customer_table alter column age type varchar(255);
/* rename column*/
alter table customer_table rename email_id to customer_email;

/* add or delete constraint to the exsiting table*/
alter table customer_table alter column cust_id set not null;
insert into customer_table (first_name, last_name, age,customer_email) values('evd','evds',23,'edv@gmail.com');
	/* below error message due to above constraint on cust_id:
	ERROR:  Failing row contains (null, evd, evds, 23, edv@gmail.com).null value in column "cust_id" of relation "customer_table" violates not-null constraint 
	
	ERROR:  null value in column "cust_id" of relation "customer_table" violates not-null constraint
	SQL state: 23502
	Detail: Failing row contains (null, evd, evds, 23, edv@gmail.com).
	*/

/* drop the above not null constraint*/
alter table customer_table alter column cust_id drop not null;
insert into customer_table (first_name, last_name, age,customer_email) values('evd','evds',23,'edv@gmail.com');

/* check constraint*/
alter table customer_table add constraint cust_id check (cust_id >0);
insert into customer_table values(-1,'sf','fg',23,'fgf@gmailcom');
	/* ERROR:  Failing row contains (-1, sf, fg, 23, fgf@gmailcom).new row for relation "customer_table" violates check constraint "cust_id" 
	ERROR:  new row for relation "customer_table" violates check constraint "cust_id"
	SQL state: 23514
	Detail: Failing row contains (-1, sf, fg, 23, fgf@gmailcom).
	*/

/* adding primary key constraint */
alter table customer_table add primary key(cust_id);
	/*ERROR:  column "cust_id" of relation "customer_table" contains null values */
delete from customer_table where first_name = 'evd';
alter table customer_table add primary key(cust_id);

select * from customer_table order by cust_id;

/* adding forign key constraint*/
alter table child_table add constraint child_column 
foreign key (parent_column) references parent_table;





