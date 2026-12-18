-- select classic model database 
use classicmodels;
select * from employees;
select * from orders;
select * from orderdetails;
select * from customers;
select * from offices;
select * from payments;
select * from productlines;
select * from products;
-- 1.find each year total orders
select Year(orderdate),count(*) from orders group by (year(orderDate));
-- 1.1 get each month orders in 2003
select Month(orderdate),count(*) as total_count from orders where year(orderdate)=2003 group by month(orderdate) order by total_count desc;
-- 2.get records which comment is null
select * from orders where comments is null; -- where comments =null; null operation not suitable for camparisions
-- 3.get records which comment is not null
select * from orders where comments is not null;
-- 4.get the records which orders after 2004-05-01
select * from orders where orderdate > '2004-05-01'; -- comaparing ,mention date in str format.
-- 5.select * from customers & orders
select * from orders;
select * from customers;
-- return customer id who placed at least on order
(select customerNumber from customers) 
intersect
(select customerNumber from orders);
-- return customer id who havn't placed any order 
(select customerNumber from customers)
Except 
(select customerNumber from orders);
