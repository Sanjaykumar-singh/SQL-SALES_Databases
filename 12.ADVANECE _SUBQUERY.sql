-- SUBQUERY -> query inside query
-- WHEN TO USE SEBQUERY->
/*
| Use Subquery When You Need To...           | Clause |
| ------------------------------------------ | ------ |
| Filter based on another query result       | WHERE  |
| Use result of one query as a virtual table | FROM   |
| Use aggregate value in SELECT              | SELECT |
| Use condition based on existence           | EXISTS |
| Compare groups after grouping              | HAVING |
*/
-- TYPES of suquery based on dependence->1.NON-CORREALTED--2.CORRELATED
-- TYPES of subquery based on result type->1.SCALER--2.ROW--3.TABLE
-- TYPES of subquery based on location/clause ->SELECT,FROM,JOIN,WHERE(1.COMPARISION OPERATOR,2.LOGICAL OPERATOR)

-- RESULT BASED SUBQUERY

-- SCALAR SUB
select 
avg(Sales)
from salesdb.orders;

-- ROW SUB

select 
Sales
from salesdb.orders;

-- TABLE SUB

select 
OrderID,ProductID,OrderStatus,Sales
from salesdb.orders;


-- BASED ON LOCATION

-- FROM CLAUSE 

/* find the product that have a price higher than the avg price of all products */
select 
*
from(
select 
ProductID,
Price,
avg(Price) over() avg_price
from salesdb.products) as t
where price>avg_price;

/* rank customers based on their total amount of sales */
select *,
rank() over(order by totalsales) as rank_sales
 from (select 
CustomerID,
sum(Sales) as totalsales
from salesdb.orders
group by CustomerID) as t;


-- SELECT CLAUSE

-- show the product ids,product names ,prices, and the total number of orders

select 
ProductID,
Product,
Price,
	(select 
count(*) totalorders
from salesdb.orders) as total_orders
from salesdb.products;-- subquery return only one value then it will works

-- JOIN CLAUSE 

/* Show all customet details and find the total orders for each customer*/
select 
c.*,
o.totalorders
from salesdb.customers as c
left join (
select 
CustomerID,
count(*) totalorders
from salesdb.orders
group by CustomerID) as o
on c.CustomerID=o.CustomerID;

-- WHERE CLAUSE SUB
-- comparison and logical operator

/* find the products that have a price higher than the avg price of all products*/

select 
ProductID,
Price
from salesdb.products
where Price>(select 
avg(Price)
from salesdb.products) ;

-- OPERATOR WHERE CLAUSE
-- IN 

/* SHOW the details of orders made by customers in germany */
select
*
from salesdb.orders
where CustomerID in(select 
CustomerID
from salesdb.customers
where Country='Germany');

select
*
from salesdb.orders
where CustomerID not in(select 
CustomerID
from salesdb.customers
where Country='Germany');

-- ANY/ALL OPERATOR
/* find the employees whose salaries are greater than the salaries of any male employees */

select 
EmployeeID,
FirstName,
Salary
from salesdb.employees
where Gender='F' and Salary> any(select 
Salary
from salesdb.employees
where Gender='M');

-- ALL

select 
EmployeeID,
FirstName,
Salary
from salesdb.employees
where Gender='F' and Salary> all(select 
Salary
from salesdb.employees
where Gender='M');


-- CORRELATED/NON_CORRELATED SUBQUERY 
/* show all customer details and fine the total orders of each customers*/
select 
*,
(select 
count(*)
from  salesdb.orders  o where o.CustomerID=c.CustomerID ) as totalsales 
from salesdb.customers c;

-- EXISTS operator
-- show the details of orders made by cust in germany
select *
 from salesdb.orders o
 where exists(select
				*
                from salesdb.customers c 
                where Country='Germany' and o.CustomerID=c.CustomerID);
                
select *
 from salesdb.orders o
 where  not exists(select
				*
                from salesdb.customers c 
                where Country='Germany' and o.CustomerID=c.CustomerID);
 




