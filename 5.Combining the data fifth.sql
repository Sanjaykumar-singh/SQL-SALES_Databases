-- COMBINING->(BY COLUMN OR BY ROWS)
-- FOR ROWS ->SET OPERATIONS AND FOR COL->JOINS
use mydatabase;
/* retrieve all data from customers and orders in two different results */
select * from customers;
select * from orders;

-- INNER JOIN(only the macthing rows from both table)check existence "filtering the data"
/* get all customers along with their orders,but only for customers who have placed an order*/
select 
c.id,
c.first_name,
o.order_id,
o.sales
from customers as c
inner join orders as o
on c.id=o.customer_id;

-- LEFT JOIN ->all rows from left table A and only matching from table B(order of table inporttant 

select 
c.id,
c.first_name,
o.order_id,
o.sales
from customers as c
left join orders as o
on c.id=o.customer_id;
-- order id importtant
select 
c.id,
c.first_name,
o.order_id,
o.sales
from orders as o
left join customers as c 
on c.id=o.customer_id;

-- RIGHT JOIN(all the rows from right table and matching rows from left table) and order also imptt like left join
/* get all customers along with their orders, including orders without matching customers */

select 
c.id,
c.first_name,
o.order_id,
o.sales
from customers as c 
right join orders as o 
on c.id=o.customer_id;
/* get all customers along with their orders,including orders without matching customers using left join*/ 

select 
c.id,
c.first_name,
o.order_id,
o.sales
from orders as o
left join customers as c 
on c.id=o.customer_id;

-- FULL JOIN (all rows from  both table )
/* get all customers and all orders ,even if there is no matching */
select 
c.id,
c.first_name,
o.order_id,
o.sales
from orders as o
full join customers as c -- in mysql full doesnot work use left,right and union for full join
on c.id=o.customer_id;

-- ADVANCE SQL JOINS

-- LEFT ANTI JOIN(return rows from left that has no match in right table)
 /* get all customers who havent placed any orders*/
 select 
c.id,
c.first_name,
o.order_id,
o.sales
from customers as c
left join orders as o
on c.id=o.customer_id
where o.customer_id is null;

-- RIGHT ANTI JOIN(return rows from right table that has no match in left
/* get all ordesr without matching customers */
select
c.id,
c.first_name,
o.order_id,
o.sales
from customers as c
right join orders as o
on c.id=o.customer_id
where c.id is null;

-- FULL ANTI JOIN(return only the rows that dont match in either table) order of table doesnt matter
/* find the customer without orders and orders without customers */
select 
c.id,
c.first_name,
o.order_id,
o.sales
from customers as c
fulfull join orders as o
on c.id=o.customer_id
where o.customer_id is null or c.id is null ;-- for checking existence of the data

/* get all customers along with their orders but only forcustomers who have placed an order(without inner join) */

select
c.id,
c.first_name,
o.order_id,
o.sales
from orders as o
right join customers as c 
on c.id=o.customer_id
where o.customer_id is not null;

-- CROSS JOIN(combine every row from left and every row from right table)
-- all possible combinations(cartesian join) and order of table doesdnot matter


select *
from orders as o
cross  join customers as c ;

-- MULTI TABLE JOIN(connect multiple table 
/* using sales db,retrieve a list of all orders,along with the related customer,product,and employee details*/
-- and display order id,cus name,prod name,sales amt,prod price,salesperson name

use salesdb;

select 
o.orderID,
o.Sales,
c.FirstName as cust_firstname,
c.LastName as cust_lastname,
p.Product as productName,
p.Price,
e.FirstName as emp_firstname,
e.LastName as emp_lastname
from orders as o
left join customers as c
on o.customerID=C.customerID
left join products as p
on o.ProductID=p.ProductID
left join Employees as e
on o.SalesPersonID=e.EmployeeID ;-- join always with main table


--   -> SET OPERATORS(how to combine the rows from multiple table
/*
-> set operator can be used almost in all clausese.g where,join,group by,having
-> order by is allowed only once at the end of query
*/ 
-- UNION SET OPERATOR
use salesdb;
select 
FirstName,
LastName
from salesdb.customers
union
select 
FirstName,
LastName
from salesdb.employees;
-- data type of each correcsponding col must be same



-- order of column in each query musr=t be same
use salesdb;
select 
CustomerID,
LastName
from salesdb.customers
union
select 
EmployeeID,
LastName
from salesdb.employees;

-- col names in the result set are determined by the col names specified in the first query

select 
CustomerID as cust_id,
LastName
from salesdb.customers
union
select 
EmployeeID,
LastName
from salesdb.employees;


-- importtant -> even if all rules are met and sql shows no errors,the result may be incorrect
-- incorrect column selection leadss to inaccurate results.
-- e.g
select 
FirstName,
LastName
from salesdb.customers
union
select 
LastName,
FirstName
from salesdb.employees;-- wrong result because incoorect matching of col


-- ================================
-- RULES FOR SET OPERATORS IN MYSQL
-- ================================

-- 1. ORDER BY can only be used ONCE and must appear at the end of the final query.
--    Example: (SELECT ...) UNION (SELECT ...) ORDER BY column_name;

-- 2. All SELECT statements must return the SAME number of columns.

-- 3. The data types of corresponding columns must MATCH or be COMPATIBLE.
--    Example: Do not mix INT with VARCHAR unless implicitly castable.

-- 4. Columns must be in the SAME ORDER across all SELECT queries.

-- 5. Aliases (column names) are taken from the FIRST SELECT query only.
--    Subsequent aliases are ignored.

-- 6. Ensure columns in each SELECT map CORRECTLY by POSITION, not name.
--    Column1 from SELECT 1 will match Column1 from SELECT 2, and so on.

-- Supported SET Operators in MySQL:
--   -> UNION (return all distinct rows from both queries and removes duplicates)

select 
FirstName,
LastName
from salesdb.customers
union
select 
FirstName,
LastName
from salesdb.employees;

--   -> UNION ALL->(return all rows from both queries including duplicates)
select 
FirstName,
LastName
from salesdb.customers
union all
select 
FirstName,
LastName
from salesdb.employees;

-- ->EXCEPT / MINUS (not natively supported, can be simulated with LEFT JOIN + WHERE IS NULL)
-- ->but in SQL server (Return all distinct rows from the first query that are not in the second query
-- order of query affact the results be carefull

/* find the employees who are not customers at the same time*/
select 
FirstName,
LastName
from salesdb.customers
except-- it is not work in mysql 
select 
FirstName,
LastName
from salesdb.employees;

SELECT 
    c.FirstName,
    c.LastName
FROM 
    salesdb.customers c
LEFT JOIN 
    salesdb.employees e
    ON c.FirstName = e.FirstName AND c.LastName <=> e.LastName
WHERE 
    e.FirstName IS NULL AND e.LastName IS NULL;

--   -> INTERSECT (return only rows that are common in both table)
/* find the employees who are also customers*/

select 
FirstName,
LastName
from salesdb.customers
intersect--> not work in mysql
select 
FirstName,
LastName
from salesdb.employees;

SELECT DISTINCT 
    c.FirstName,
    c.LastName
FROM 
    salesdb.customers c
INNER JOIN 
    salesdb.employees e
    ON c.FirstName <=> e.FirstName AND c.LastName <=> e.LastName;










