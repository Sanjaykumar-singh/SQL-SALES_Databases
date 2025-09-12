-- COMMON TABLE EXPRESSSION(CTE) 
-- CTE(
/* find the running total of sales for each month */
WITH cte_monthly_summary AS (
  SELECT
    DATE_FORMAT(OrderDate, '%Y-%m-01') AS ordermonth,
    SUM(Sales) AS totalsale,
    count(OrderID) totalorders,
    sum(Quantity) totalquantuty
  FROM salesdb.orders
  GROUP BY DATE_FORMAT(OrderDate, '%Y-%m-01')
)
SELECT
 ordermonth,
 totalsale,
 totalorders,
 totalquantuty,
sum(totalsale) over (order by 	ordermonth) as runningtotal
FROM cte_monthly_summary;


create view v_monthly_summary AS 
  SELECT
    DATE_FORMAT(OrderDate, '%Y-%m-01') AS ordermonth,
    SUM(Sales) AS totalsale,
    count(OrderID) totalorders,
    sum(Quantity) totalquantuty
	FROM salesdb.orders
	GROUP BY DATE_FORMAT(OrderDate, '%Y-%m-01');
    
    select *
    from v_monthly_summary;
    select
    ordermonth,
	totalsale,
    sum(totalsale) over (order by 	ordermonth) as runningtotal
    from v_monthly_summary;
    
    drop view mydatabase.v_monthly_summary;
    
    create view v_monthly_summary AS 
  SELECT
    DATE_FORMAT(OrderDate, '%Y-%m-01') AS ordermonth,
    SUM(Sales) AS totalsale,
    count(OrderID) totalorders,
    sum(Quantity) totalquantuty
	FROM salesdb.orders
	GROUP BY DATE_FORMAT(OrderDate, '%Y-%m-01');
    
    SELECT * FROM mydatabase.v_monthly_summary;

/* provide view that combines details from orders,products,customers and employees */
create view salesdb.v_order_details as 
select
o.OrderID,
o.OrderDate,
o.Quantity,
p.Product,
p.Category,
concat(coalesce(c.FirstName,''),'',coalesce(c.LastName,'')) as cust_name,
concat(coalesce(e.FirstName,''),'',coalesce(e.LastName,'')) as sales_name,
e.Department,
o.Sales,
c.Country cust_country 
-- SalesPersonID
from salesdb.orders o
left join salesdb.products p
on p.ProductID=o.ProductID
left join salesdb.customers c
on c.CustomerID=o.CustomerID
left join salesdb.employees e
on e.EmployeeID=o.SalesPersonID;

select * from 
salesdb.v_order_details;

/* Provide a view for EU sales team that combines details from all tables and excludes data related to the USA*/

--
create view salesdb.v_order_details_EU as
select
o.OrderID,
o.OrderDate,
o.Quantity,
p.Product,
p.Category,
concat(coalesce(c.FirstName,''),'',coalesce(c.LastName,'')) as cust_name,
concat(coalesce(e.FirstName,''),'',coalesce(e.LastName,'')) as sales_name,
e.Department,
o.Sales,
c.Country cust_country 
from salesdb.orders o
left join salesdb.products p
on p.ProductID=o.ProductID
left join salesdb.customers c
on c.CustomerID=o.CustomerID
left join salesdb.employees e
on e.EmployeeID=o.SalesPersonID
where c.Country !='USA'; -- use for data security to secure adat from eccesing USA data

select *
from salesdb.v_order_details_EU;



