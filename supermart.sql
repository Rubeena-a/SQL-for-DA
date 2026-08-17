-- Selection Commands : Filtering  
-- IN condition helps to reduce the need of using multiple OR Conditions in select, insert, update, and delete stmt
select * from customer where city in ('Philadelphia','Seattle');
select * from customer where city = 'Philadelphia' or city = 'Seattle';

-- BETWEEN condition is used retrieve values with in a range in select, insert, update, and delete stmt

select * from customer where age between 20 and 30;
select * from customer where age >= 20 and age <= 30;

select * from customer where age not between 20 and 30;

select * from sales where ship_date between '2015-04-01' and '2016-04-01';

/* LIKE condition allows you to perform pattern matching using wildcards 
	% allows us to match any string of any length (including zero length)
	- allows us to match on a single character
*/

select * from customer
where customer_name like 'J%';

select * from customer 
where customer_name like '%Nelson%';

select * from customer
where customer_name like '____ %';

select distinct city from customer
where city not like 'S%';
-- to check if there is any % symbol in the customer name 
select * from customer 
where customer_name like 'G\%';

/* Exercise - 6:
1. In the database Supermart_DB, find the following
a. Get the list of all cities where the region is South or east without any 
duplicates using IN statement */

select * from customer;
select distinct city, region from customer 
where region in ('South', 'East');

-- b. Get the list of all orders where the ‘sales’ value is between 100 and 500 using the BETWEEN operator
select * from sales;
select * from sales 
where sales between 100 and 500;

-- c. Get the list of customers whose last name contains only 4 characters using LIKE
select * from customer
where customer_name like '% ____';


-- Selection Commands : Ordering  
-- ORDER BY statement is used sort records in the results set. used with select stmt

select * from customer
where state = 'California' 
order by customer_name;

select * from customer
where state = 'California'
order by customer_name DESC;

select * from customer
order by city asc, customer_name desc;

select * from customer
order by 2 desc;

select * from customer
order by age desc;

-- LIMIT Statement is used to limit the no of records returned based on limit values
select * from customer 
where age > 25
order by age desc
limit 8;

select * from customer 
where age > 25
order by age desc
limit 10;

/* Exercise - 7:
1. Retrieve all orders where ‘discount’ value is greater than zero ordered 
in descending order basis ‘discount’ value
2. Limit the number of results in above query to top 10*/

select * from sales; 

select * from sales
where discount > 0 
order by discount desc
limit 10;

-- Alias
-- AS is used assign an alias to the column or table. It is inserted between column name or column alias or table name or table alias

select customer_id as "Serial Number", customer_name as name, age as cusomter_name from customer;

-- Aggregate Functions:
-- COUNT Function returns the count of an expression. count no of no of non null values
select count(*) as totalCountOfSales from sales;

select * from sales;

select count(order_line) as no_of_product_ordered, count(distinct order_id) as no_of_orders 
from sales 
where customer_id ='CG-12520'

-- SUM Function returns the summed value of an expression
select sum(profit) as Total_Profit from sales;

select sum(quantity) as Total_Quantity 
from sales
where product_id ='FUR-TA-10000577';

-- AVG Function returns the average value of an expression
select avg(age) as Average_customer_age from customer;

select avg(sales *0.10) as "Average Commission Value" from sales;
select avg(sales *.10) as "Average Commission Value" from sales;

-- MIN/MAX Function returns the minimum and maximum value of an expression
select min(sales) as "Minimum Sales Value JUNE 15"
from sales
where order_date between '2015-06-01' and '2015-06-30';

select sales 
from sales
where order_date between '2015-06-01' and '2015-06-30'
order by sales;

select max(sales) as "Maximum Sales Value JUNE 15"
from sales
where order_date between '2015-06-01' and '2015-06-30';

select sales 
from sales
where order_date between '2015-06-01' and '2015-06-30'
order by sales desc;

-- Exercise - 8:
-- 1. Find the sum of all ‘sales’ values.
select sum(sales) from sales; -- 2297200.860299955

-- 2. Find count of the number of customers in north region with age between 20 and 30
select count(*) from customer
where region = 'North' and age between 20 and 30;

select count(*) from customer
where age between 20 and 30; -- 150

-- 3. Find the average age of East region customers
select avg(age) from customer 
where region = 'East'; -- 44.3363636363636364

-- 4. Find the Minimum and Maximum aged customer from Philadelphi
select min(age) as min_age, max(age) as max_age 
from customer 
where city = 'Philadelphia'; -- 18, 70

/* Note : COUNT function can be used on both numeric and non-numeric data. 
COUNT: Counts the number of rows in a dataset, regardless of whether they contain numeric or non-numeric values. */

-- GROUP BY COMMANDS:
-- GROUP BY Clause is used in a select statement to group the results by one or more columns

select * from customer;
-- Count no of customers in each region
select region, count(customer_id) as count_of_customers
from customer
group by region;

select region,age, count(customer_id) as count_of_customers
from customer
group by region;
/* ERROR:  column "customer.age" must appear in the GROUP BY clause or be used in an aggregate function
LINE 1: select region,age, count(customer_id) as count_of_customers*/

select region, avg(age) as avg_age, count(customer_id) as count_of_customers
from customer
group by region;

select region, state, avg(age) as avg_age, count(customer_id) as count_of_customers
from customer
group by region,state;

-- quantity of each product sold from sales table
select product_id, sum(quantity) as quantity_sold
from sales
group by product_id
order by quantity_sold desc;

-- all aggregate functions - top 5 customer who spent most at store
select customer_id, min(sales) as min_sales, max(sales) as max_sales, avg(sales) as avg_sales, sum(sales) as sum_sales
from sales
group by customer_id
order by sum_sales desc
limit 5;

-- HAVING is used in combination with GROUP BY clause to restrict the group of returned rows only those whose condition TRUE
select region, count(customer_id) as count_of_customers
from customer
group by region
having count(customer_id) > 200;

select region, count(customer_id) as count_of_customers 
from customer
where customer_name like 'A%'
group by region;

select region, count(customer_id) as count_of_customers 
from customer
where customer_name like 'A%'
group by region
having count(customer_id) > 15;


-- Exercise - 9
/*
1. Make a dashboard showing the following figures for each product ID
a) Total sales (in $) order by this column in descending
b) Total sales quantity
c) Number of orders
d) Max Sales value
e) Min Sales value
f) Average sales value
2. Get the list of product ID’s where the quantity of product sold is greater than 10
*/

select product_id, sum(sales) as totalSales, sum(quantity) as totalSalesQty, count(order_id) as noOfOrders, min(sales) as minSales, max(sales) as maxSales, avg(sales) as avgSales
from sales
group by product_id
order by totalSales desc;

select product_id, sum(quantity) as total_quantity 
from sales 
group by product_id
having sum(quantity) > 10;


-- CASE expression is a conditional expression similar to if /else statements
select *, case 
	when age < 30 then 'YOUNG'
	when age > 60 then 'SENIOR CITIZEN'
	else 'MIDDLE AGED'
	end as age_category
from customer;

/*
Quick coding exercise on CASE WHEN Statement
Retrieve the names of customers from the `Orders` table along with a column that categorizes them as 'High Value' 
if their order amount is greater than $150, otherwise categorizes them as 'Standard Value'.
*/

select customername, case 
	when amount > 150 then 'High Value' 
	else 'Standard Value' 
	end as CustomerCategory 
from orders 
order by customername;


-- Module - 12 - JOINS - How to combine data from multiple table in a database query
/*
	SUBQUERIES - are used to do multiple levels of analysis in a single query
	subqueries allow for the use of output from one query as input for another, enabling more complex and detailed analysis.
*/
-- VIEWS - are virtual tables built on top of original database and these used for saving space and to give limited access of data 
-- INDEXES - are used to improve the retrieval speed from the database

/*Creating sales table of year 2015*/

Create table sales_2015 as select * from sales where ship_date between '2015-01-01' and '2015-12-31';
select count(*) from sales_2015; --2131
select count(distinct customer_id) from sales_2015;--578

/* Customers with age between 20 and 60 */
create table customer_20_60 as select * from customer where age between 20 and 60;
select count (*) from customer_20_60;--597


-- inner join
select customer_id from  sales_2015 order by customer_id;
select customer_id from  customer_20_60 order by customer_id;

select a.order_line, a.product_id, a.customer_id, a.sales, b.customer_name, b.age
from sales_2015 as a
inner join customer_20_60 as b
on a.customer_id = b.customer_id
order by customer_id;

-- left join
select a.order_line, a.product_id, a.customer_id, a.sales, b.customer_name, b.age
from sales_2015 as a
left join customer_20_60 as b
on a.customer_id = b.customer_id
order by customer_id;

-- rigth join
select a.order_line, a.product_id, b.customer_id, a.sales, b.customer_name, b.age
from sales_2015 as a
right join customer_20_60 as b
on a.customer_id = b.customer_id
order by customer_id;

-- full join

select a.order_line, a.product_id, a.customer_id, a.sales, b.customer_name, b.age,b.customer_id
from sales_2015 as a
full join customer_20_60 as b
on a.customer_id = b.customer_id
order by a.customer_id, b.customer_id;

-- cross join
create table month_values (MM integer);
create table year_values (YYYY integer);

insert into month_values values (1), (2), (3), (4), (5), (6), (7), (8), (9), (10), (11), (12);
select * from month_values;

insert into year_values values (2011), (2012), (2013), (2014), (2015), (2016), (2017),(2018),(2019);
select * from year_values;

-- 12+ 9 = 21 rows only but we need 108 rows

select a.YYYY, b.MM 
from year_values as a, month_values as b
order by a.YYYY, b.MM; -- 108 rows


-- intersect and intersect all
select customer_id from sales_2015
intersect
select customer_id from customer_20_60;

select customer_id from sales_2015
intersect all
select customer_id from customer_20_60;

-- except
select customer_id from sales_2015
except
select customer_id from customer_20_60
order by customer_id;

-- union 
select customer_id from sales_2015
union
select customer_id from customer_20_60
order by customer_id;

-- Exercise - 10 
/*
1. Find the total sales done in every state for customer_20_60 and 
sales_2015 table
Hint: Use Joins and Group By command
*/
select distinct state from customer_20_60;
select * from sales_2015;
-- hint : total sales done in every state - all states we need get as result which is present in customer_20_60 table
select  a.state, sum(b.sales) as total_sales from customer_20_60 as a
left join sales_2015 as b
on a.customer_id = b.customer_id
group by state;-- 40 rows

-- is the expected solution - ans: 39 rows 
select b.state, sum(sales) as total_sales
from sales_2015 as a left join customer_20_60 as b 
on a.customer_id = b.customer_id
group by b.state

/*
2. Get data containing Product_id, product name, category, total sales 
value of that product and total quantity sold. (Use sales and product 
table)
*/
select * from sales;
select * from product;

select product.product_id, product.product_name, product.category, sum(sales.sales), sum(sales.quantity) 
from product  
left join sales
on sales.product_id = product.product_id
group by product.product_id;

-- SUBQUERIES 
-- find out the customers who bought the orders are aged over 60
-- subquery is in WHERE
select * from sales
where customer_id IN (select customer_id from customer where sales>=60);
-- subquery is in from
select * from product;
select * from sales;

SELECT a.product_id, a.product_name, a.category, b.quantity
from product as a
left join (select product_id, sum(quantity) as quantity 
					from sales
					group by product_id) as b
on a.product_id = b.product_id
order by b.quantity desc;

SELECT a.product_id, a.product_name, a.category, b.quantity 
FROM product AS a 
LEFT JOIN (
SELECT product_id, SUM(quantity) AS quantity 
FROM sales 
GROUP BY product_id) AS b 
ON a.product_id = b.product_id 
ORDER BY b.quantity desc;

-- VIEWS
Create view logistics as
Select a.order_line, a.order_id, b.customer_name, b.city, b.state, b.country
From sales as a
Left join customer as b
On a.customer_id = b.customer_id
Order by a.order_line;

Select * from logistics;
-- drop VIEW
Drop view logistics;

--INDEX
create index mon_idx 
on month_values(MM);

drop index mon_idx;

-- Exercise - 12
/*
1. Create a View which contains order_line, Product_id, sales and discount value of the first order date 
in the sales table and name it as “Daily_Billing” 
2. Delete this View*/

select * from sales;

create view Daily_Billing as
select order_line,order_date, Product_id, sales, discount from sales
order by order_date desc;

create view Daily_Billing1 as 
select order_line, order_date, product_id, sales, discount 
from sales
where order_date in (select max(order_date) from sales);

drop view Daily_Billing1;
select * from Daily_Billing;



-- String Functions:
--LENGTH:
select customer_name, length(customer_name) as charater_no 
from customer
where age > 30;

select customer_name, length(customer_name) as charater_no 
from customer
where length(customer_name) < 15;
-- upper /lower
select upper('rubeena');
select lower('RuBeena');
--repalce
select customer_name, country,
replace(country, 'United States','US') as country_new
from customer;

select customer_name, country,
replace(country, 'united States','US') as country_new
from customer;

select customer_name, country,
replace(lower(country), 'united states','US') as country_new
from customer;
-- trim
select trim(leading ' ' from ' Rubeena  ');
select trim(trailing ' ' from ' Rubeena ');
select trim(both ' ' from ' Rubeena ');
select rtrim('  Rubeena  ', ' ');
select ltrim('  Rubeena  ', ' ');

-- || operator allows you to concatenate 2 or more strings together
-- String1 || String2 || Stringn
select customer_name, city||', '||state||', '||country as address
from customer;

-- SUBSTRING function allows you to extract a substring from a string
-- substring(string [from start_postion] [for length])
select customer_id, customer_name,
		substring(customer_id for 2) as cust_group 
from customer
where substring(customer_id for 2) = 'AB';

select customer_id, customer_name,
		substring(customer_id from 4 for 5) as customer_no
from customer
where substring(customer_id for 2) = 'AB';

-- STRING_AGG Concatenates input values into a string separated by a delimiter
-- string_agg(expression, delimiter)

select * from sales;

select order_id, string_agg(product_id, ', ')
from sales
group by order_id
order by order_id;

-- Exercise - 13
-- 1. Find Maximum length of characters in the Product name string from Product table
select length(max(product_name)) from product; -- incorrect
select max(length(product_name)) from product;-- correct

/*
2. Retrieve product name, sub-category and category from Product table and an 
additional column named “product_details” which contains a concatenated string of 
product name, sub-category and category
*/
select * from product;
select product_name, sub_category, category, 
		product_name|| ',  ' ||sub_category|| ',  ' ||category as product_details 
from product;

select product_name,sub_category, category, 
	(product_name||' , '||sub_category||' , '||category) as product_details 
from product;

/*3. Analyze the product_id column and take out the three parts composing the product_id
in three different columns*/
select substring(product_id for 3), 
	substring(product_id from 5 for 2), 
	substring(product_id from 8 for 8)
from product;

select product_id, 
	substring(product_id for 3) as category_short, 
	substring(product_id from 5 for 2) as sub_short , 
	substring(product_id from 8) as id 
from product

/*
4. List down comma separated product name where sub-category is either Chairs or 
Table*/

select string_agg(product_name, ' , ')
from product
where sub_category in('Chairs', 'Tables');

select string_agg(product_name,', ') from product where sub_category in ('Chairs','Tables');

-- Module - 17 : MAthematical Functions
-- CEIL, FLOOR
select order_line, sales, ceil(sales), floor(sales) 
from sales; -- 1, 261.96, 262, 261

-- RANDOM 
-- random no between a =10 and b=50
select random(), random() * 40 + 10, floor(random() * 40) + 10; -- 0.12974610012450416, 16.542516783440433, 35

-- SETSEED 
select setseed(0.5);

select random(); -- 0.9851677175347999
select random(); -- 0.825301858027981

select setseed(0.5);


select random(); -- 0.9851677175347999
select random(); -- 0.825301858027981

-- ROUND
select order_line, sales, round(sales)
from sales
order by sales desc; -- for ex: from 22638.48, 17499.95... --> 22638, 17500...

-- POWER
select power(6,2);

select age, power(age,2) from customer; -- in statistics to find standard deviation or variance and squares etc.,

-- Exercise - 14
/*
1. You are running a lottery for your customers. So, pick a list of 5 Lucky customers from 
customer table using random function*/

select customer_id, random()  
from customer 
order by customer_id
limit 5;

select customer_id, random() as rand_cust  
from customer 
order by rand_cust
limit 5;

select customer_id, random() as rand_n 
from customer 
order by rand_n 
limit 5;-- correct

/*
2. Suppose you cannot charge the customer in fraction points. So, for sales value of 1.63, 
you will get either 1 or 2. In such a scenario, find out
a) Total sales revenue if you are charging the lower integer value of sales always
b) Total sales revenue if you are charging the higher integer value of sales always
c) Total sales revenue if you are rounding-off the sales alway*/

select floor(sum(sales)) from sales; -- 2297200
select ceil(sum(sales)) from sales; -- 2297201
select round(sum(sales)) as rand_s 
from sales; -- 2297201 
-- above solution incorrect

select sum(ceil(sales)) as higher_int_sales, 
		sum(floor(sales)) as lower_int_sales, 
		sum(round(sales)) as round_int_sales 
from sales; -- correct

-- MOdule -18 Date and Time functions
select current_date, current_time, current_time(3), current_time(2), current_timestamp;

-- AGE Function
select age('2018-12-27','2017-06-03'); -- 1 year 6 mons 24 days

select order_line, order_date, ship_date, age(ship_date, order_date) as time_taken
from sales
order by time_taken desc;

-- EXTRACT Function
select extract(day from current_date);
select current_timestamp, extract(hour from current_timestamp);
select order_date, ship_date, extract(epoch from (ship_date - order_date)) from sales;/*
ERROR:  function pg_catalog.extract(unknown, integer) does not exist
LINE 1: select order_date, ship_date, extract(epoch from (ship_date ...
                                      ^
HINT:  No function matches the given name and argument types. You might need to add explicit type casts. 
*/

select order_date, ship_date, extract(epoch from ship_date) - extract(epoch from order_date) from sales;

select order_date, ship_date, (extract(epoch from ship_date) - extract(epoch from order_date)) from sales;

-- Exercise -15
/*1. Find out the current age of “Batman” who was born on “April 6, 1939” in Years, months 
and days */
select age('2024-09-05', '1939-04-06'); -- 85 years 4 mons 29 days
select age(current_date, '1939-04-06'); -- 85 years 4 mons 29 days

/*2. Analyze and find out the monthly sales of sub-category chair. Do you observe any 
seasonality in sales of this sub-category */

select product.sub_category, sales.sales
from product 
join sales 
on product.product_id = sales.product_id 
where sub_category = 'Chair'; -- incorrect 

select extract(month from order_date) as month,
		sum(Sales) as total_sales
from sales
where product_id in (select product_id from product where sub_category = 'Chairs')
group by month
order by month;

select extract(month from order_date) as month_n, 
		sum(sales) as total_sales 
from sales 
where product_id in 
	(select product_id from product where sub_category = 'Chairs')
group by month_n
order by month_n;

-- Module 19 : PATTREN MATCHING
select customer_name from customer where customer_name like 'Jo%';

select customer_name from customer where customer_name like '%r\%';
SELECT customer_name FROM customer WHERE customer_name NOT LIKE 'J%'; 

select customer_name from customer where customer_name like 'Jas_n';

select customer_name from customer where customer_name like '%od%';

SELECT * FROM customer 
WHERE customer_name ~* '^a+[a-z\s]+$';

SELECT * FROM customer 
WHERE customer_name ~* '^(a|b|c|d)+[a-z\s]+$';

SELECT * FROM customer 
WHERE customer_name ~* '^(a|b|c|d)[a-z]{3}\s[a-z]{4}$'; 

SELECT * FROM users 
WHERE name ~* '[a-z0-9\.\-\_]+@[a-z0-9\-]+\.[a-z]{2,5}';

create table users(id serial primary key, name character varying);

insert into users (name) VALUES 
('Alex'), ('Jon Snow'), ('Christopher'), ('Arya'),('Sandip Debnath'), ('Lakshmi'),('alex@gmail.com'),('@sandip5004'), ('lakshmi@gmail.com');

select * from users;