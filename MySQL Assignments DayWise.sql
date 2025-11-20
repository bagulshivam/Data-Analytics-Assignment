use classicmodels;

##DAY 3
 ##Day 3 Assign(1)
select * from customers;
select customernumber,customername,state,creditlimit from customers 
where state is not null and creditlimit between 50000 and 100000 order by creditlimit desc;

##Day 3 Assign(2)
select * from products;
select distinct productline from products where productline like '%cars';


##DAY 4
##Day 4 Assign(1)
select * from orders;
select ordernumber,status,comments from orders where status = 'shipped';
set sql_safe_updates=0;
update orders set comments = " " where comments is null;
set sql_safe_updates=0;


##Day 4 Assign(2)
select * from employees;
select employeenumber,firstname,jobtitle,case jobtitle
when 'president' then 'P'
when 'VP Sales' then 'VP'
when 'vp marketing' then 'VP'
when 'sales rep' then 'SR'
else 'SM'
end as jobtitle_abbr from employees order by jobtitle;



##DAY 5
##Day 5 Assign(1)
select * from payments;
select year(paymentdate) as year,min(amount) as MinAmount from payments group by year order by year;

##Day 5 Assign(2)
select * from orders;
select * from orders;
 select year(orderDate) as Year,
 concat('Q',quarter(orderDate)) as Quarter,
  count(distinct(customerNumber)) as UniqueCustomers,
 count(distinct(customerNumber)) as TotalOrders
 from orders group by Year,Quarter;
 
 ##Day 5 Assign(3)
 select * from payments;
 select date_format(paymentDate,"%b") as Month,
concat(round(sum(amount) /1000),"K") as formatted_amount
from payments group by Month having sum(amount) between 500000 and 1000000 order by formatted_amount desc;


##DAY 6
##Day 6 Assign(1)
create table journey(bus_id integer not null,
bus_name varchar(20) not null,source_station varchar(20) not null,
destination char not null,email varchar(100) unique);
desc journey;

##Day 6 Assign(2)
create table vendor(vendor_id integer unique not null,
names char(20) not null,email varchar(100) unique,country char(20)  default 'N/A');
desc vendor;

##Day 6 Assign(3)
create table movies(movie_id integer primary key not null,
movie_name varchar(50) not null,
Release_year varchar(4) default "-" check(Release_year - "-"or (Release_year >= '1900' and Release_year <= '9999')) ,
cast char(60) not null,
Gender enum('Male','Female'),
no_of_shows integer);
desc movies;
select * from movies;

##Day 6 Assign(4)
create table suppliers (supplier_id integer primary key auto_increment,supplier_name varchar(30),location char(20));
desc suppliers;

create table product (product_id integer primary key auto_increment ,product_name char(20) not null unique,description char(30),supplier_id integer ,foreign key (supplier_id) 
references suppliers(supplier_id) on delete cascade on update cascade);
desc product;

create table stock(id integer primary key auto_increment ,product_id integer ,balance_stock integer ,foreign key (product_id) references product(product_id) on delete cascade 
on update cascade);
desc stock;


##DAY 7
##Day 7 Assign(1)
 select * from employees;
select * from customers;
select distinct employeenumber,concat(firstname,' ',lastname) as sales_person,
 count(salesRepEmployeeNumber) as unique_customers from employees inner join customers on employeeNumber = salesRepEmployeeNumber 
 group by salesRepEmployeeNumber order by unique_customers desc ;
 
 ##Day 7 Assign(2)
  select * from customers;
 select * from orderdetails;
 select * from orders;
 select * from products;
 select customernumber,customername ,productcode,productname,
 quantityOrdered as ordered_qty,quantityInStock as total_inventory,quantityInStock-quantityOrdered as left_Qty from
 customers c inner join orders o using (customernumber)
 inner join orderdetails od using (ordernumber)
 inner join products p using (productcode)
 group by c.customerNumber,p.productCode,quantityOrdered order by c.customernumber;
 
 ##Day 7 Assign(3)
 create table laptops(laptop varchar(30));  
 select * from laptops;
 insert into laptops values('Dell'),('HP');
 create table colours(color varchar(30));
 insert into colours values('white'),('silver'),('black');
 select * from colours;
 select  laptop,color from laptops cross join colours order by laptop;
 
 
 ##Day 7 Assign(4)
  create table project (employeeid integer ,fullname varchar(30),gender varchar(20),managerid integer );
 INSERT INTO Project Values(1, 'Pranaya', 'Male', 3),(2, 'Priyanka', 'Female', 1),
(3, 'Preety', 'Female', NULL),(4, 'Anurag', 'Male', 1),
(5, 'Sambit', 'Male', 1),(6, 'Rajesh', 'Male', 3),(7, 'Hina', 'Female', 3);
 select * from project;
select emp.fullname as manager_name,mgr.fullname as employee_name from project 
as emp inner join project as mgr on emp.employeeid = mgr.managerid order by manager_name;


##Day 8
##Day 8 Assign(1)
create table facility (facility_id integer,name varchar(20),state varchar(20),country char(30));
alter table facility modify column facility_id integer primary key auto_increment;
alter table facility add column city varchar(10) not null after name;
desc facility;


##Day 9
##Day 9 Assign(1)

create table university (id integer,name varchar(100));
INSERT INTO University
VALUES (1, "       Pune          University     "), 
               (2, "  Mumbai          University     "),
              (3, "     Delhi   University     "),
              (4, "Madras University"),
              (5, "Nagpur University");
select * from university;
update university
set name = concat(replace(replace(name," "," "),"university","")," ")
where id in (1,2,3,4,5);
set sql_safe_updates=0;
select* from university;
update university 
set name= concat(replace(replace(name," ",""),"university"," ")," ")
where id in (1,2,3);
select * from university;


##Day 10
##Day 10 Assign(1)
-- Create the view "products_status"
select * from orderdetails;
select * from orders;
create view  product_status as 
select 
   year(o.orderdate) as 'year',
   concat(count(d.ordernumber)," ","(",concat(round((count(d.ordernumber)/(select count(ordernumber) from orderdetails))*100),"%"),")") as "value"
   from orderdetails d
   inner join orders o on d.ordernumber = o.ordernumber
   group by 'year'
   order by concat(round((count(d.ordernumber)/(select count(ordernumber) from orderdetails))*100),"%") desc;
DROP view product_status;
select * from product_status;
set sql_safe_updates=0;


##Day 11
##Day 11 Assign(1)

use classicmodels;
CALL getcustomerlevel(123, @customerLevel);

SELECT @customerLevel AS CustomerLevel;

##Day 11 Assign(2)
CALL get_country_payments(2003, 'France', @total_amount);
SELECT @total_amount;
select * from payments;


##Day 12
##Day 12 Assign(1)
Select * from orders;
SELECT
    YEAR(orderdate) AS Year,
    DATE_FORMAT(orderdate, '%b') AS Month,
    COUNT(*) AS OrderCount,
    CONCAT(
	FORMAT((COUNT(*) - LAG(COUNT(*)) OVER (PARTITION BY YEAR(orderdate) ORDER BY MONTH(orderdate))) / NULLIF(LAG(COUNT(*)) OVER (PARTITION BY YEAR(orderdate) ORDER BY MONTH(orderdate)), 0) * 100,0),'%') AS YoYPercentageChange
FROM orders
GROUP BY Year, Month
ORDER BY Year, MONTH(orderdate);

##Day 12 Assign(2)
create table emp_udf(emp_id integer primary key auto_increment,name varchar(30),DOB date);
INSERT INTO Emp_UDF(Name, DOB)
VALUES ("Piyush", "1990-03-30"), ("Aman", "1992-08-15"), ("Meena", "1998-07-28"), ("Ketan", "2000-11-21"), ("Sanjay", "1995-05-21");
select * from emp_udf;
select emp_id,Name,DOB,concat(timestampdiff(year,dob,now())," "  , "years" ," ",  timestampdiff(month,dob,now())%12," ",  "months" )  as Age from emp_udf;


set sql_mode = only_full_group_by;



##Day 13
##Day 13 Assign (1)
select customernumber,customername from customers where creditlimit=(select min(creditLimit) from customers);
select * from customers;

##Day 13 Assign (2)
select * from customers;
select * from orders;
select c.customernumber,c.customername,count(o.ordernumber) as total_orders from customers as c left join  orders as o on
c.customerNumber = o.customerNumber group by c.customernumber,c.customername
union 
select c.customernumber,c.customername,count(o.ordernumber) as total_orders from customers as c right join  orders as o on
c.customerNumber = o.customerNumber group by c.customernumber,c.customername;

##Day 13 Assign (3)
select * from orderdetails;
with cte as (select *,dense_rank() over (partition by ordernumber order by quantityOrdered desc) as rnk from orderdetails)
select ordernumber,quantityordered from cte where rnk=2;

##Day 13 Assign (4)
WITH  OrderProductCounts AS (
    SELECT ordernumber, COUNT(*) AS product_count
    FROM Orderdetails
    GROUP BY ordernumber)

SELECT 
    MAX(product_count) AS max_product_count,
    MIN(product_count) AS min_product_count
FROM OrderProductCounts;

##Day 13 Assign (5)
select * from products;
with cte as ( select *, avg(buyprice) over (partition by productline) as avg_pr from products )
select productline , count(productline) from cte where buyprice >= avg_pr group by productline;


SELECT
    productline,
    COUNT(*) AS total
FROM Products
WHERE buyprice > (SELECT AVG(buyprice) FROM Products)
GROUP BY productline;


##Day 14
-- Create the Emp_EH table
CREATE TABLE Emp_EH (
    Emp_ID INT PRIMARY KEY,
    Emp_Name VARCHAR(30),
    Email_Address VARCHAR(30));
    drop table emp_eh;
select * from emp_eh;
call `Insert_Emp_EH`;


##Day 15
-- Create the Emp_BIT table
CREATE TABLE Emp_bit (
    Name VARCHAR(30),
    Occupation VARCHAR(30),
    Working_date DATE,
    Working_hours INT
);

-- Insert the data
INSERT INTO Emp_BIT (Name, Occupation, Working_date, Working_hours)
VALUES
    ('Robin', 'Scientist', '2020-10-04', 12),
    ('Warner', 'Engineer', '2020-10-04', 10),
    ('Peter', 'Actor', '2020-10-04', 13),
    ('Marco', 'Doctor', '2020-10-04', 14),
    ('Brayden', 'Teacher', '2020-10-04', 12),
    ('Antonio', 'Business', '2020-10-04', 11);

select * from emp_bit;




 








