-- WINDOW function OR ANALYTICAL FUNCTIONS
-- DEFINITION->perform calculations(e.g aggregation) on a specific subset of data,without losing the level of details of rows
-- row level calculations
-- it is similar to group by but  group by loose some information
-- GROUP BY(simple aggregation,simple data analysis) and WIMDOW(aggregation + keep details,advance data analysis)
-- in group by we cant do aggregation and provide details at the same time 
-- window fn returns a result for each row
---
select 
	sum(Sales) over()
from salesdb.orders;

select 
	ProductID,
	sum(Sales) over(partition by ProductID)as totalsalesbyproducts
from salesdb.orders;

select 
	ProductID,OrderDate,ProductID,-- we cant do this by group by
	sum(Sales) over(partition by ProductID)as totalsalesbyproducts
from salesdb.orders;

-- SYNTAX OF WINDOW FUNCTION
--  AVG(sales) over(partition by category order by order_date rows unbounded preceding;
 /*find the total sales across all orders additinaly provide details such order id,order date*/
select 
OrderID,
OrderDate,
sum(Sales) over() total_sales
from salesdb.orders;

-- WINDOW FUNCTION PARTITION BY

select 
OrderID,
OrderDate,
ProductID,
sum(Sales) over() total_sales,
sum(Sales) over(partition by ProductID) prod_total_sales
from salesdb.orders;
-- find the total sales for each combination of product and order status
select 
OrderID,
OrderDate,
ProductID,
OrderStatus,
sum(Sales) over() total_sales,
sum(Sales) over(partition by ProductID) salesby_prod,
sum(Sales) over(partition by ProductID,OrderStatus) salesbyprod_and_status
from salesdb.orders;

--  WINDOW FUNCTION ORDER BY (TO SORT THE DATA)
-- rank each order based on their sales from highest to lowest,additionaly provide details such order id & order date

select 
OrderID,
OrderDate,
Sales,
rank() over(order by sales desc) ranksales  -- for rank use order by
from salesdb.orders;

-- WINDOW FRAME -> defines a subset of rows within each window that is relevant for the calculation
select 
OrderID,
OrderDate,
OrderStatus,
Sales,
sum(Sales) over(partition by OrderStatus order by OrderDate rows between current row and 2 following) as totalsales
from salesdb.orders;

select 
OrderID,
OrderDate,
OrderStatus,
Sales,
sum(Sales) over(partition by OrderStatus order by OrderDate rows between unbounded preceding and current row) as totalsales
from salesdb.orders;
select 
OrderID,
OrderDate,
OrderStatus,
Sales,
sum(Sales) over(partition by OrderStatus order by OrderDate ) as totalsales -- exactlt same as earlier
from salesdb.orders;

-- limitation of window function -> W fn can be used only in select and order by clauses
select 
OrderID,
OrderDate,
OrderStatus,
Sales,
sum(Sales) over(partition by OrderStatus ) as totalsales
from salesdb.orders;






select 
OrderID,
OrderDate,
OrderStatus,
Sales,
sum(Sales) over(partition by OrderStatus ) as totalsales -- same ans
from salesdb.orders
order by sum(Sales) over(partition by OrderStatus )  desc;

-- W fn cannt be used to filter data e.g below
select 
OrderID,
OrderDate,
OrderStatus,
Sales,
sum(Sales) over(partition by OrderStatus ) as totalsales
from salesdb.orders
where sum(Sales) over(partition by OrderStatus ) >100;


select 
OrderID,
OrderDate,
OrderStatus,
Sales,
sum(Sales) over(partition by OrderStatus ) as totalsales
from salesdb.orders
group by sum(Sales) over(partition by OrderStatus ) ;

-- cant use W fn inside W fn 
-- e.get
select 
OrderID,
OrderDate,
OrderStatus,
Sales,
sum(sum(Sales) over(partition by OrderStatus )) over(partition by OrderStatus ) as totalsales
from salesdb.orders;

-- SQL execute W fn after where clause
-- e.g
select 
OrderID,
OrderDate,
OrderStatus,
Sales,
sum(Sales) over(partition by OrderStatus ) as totalsales
from salesdb.orders
where ProductID in(101,102);

-- W fn can be used together with group by in the same query only if the same col are used
-- e.g
-- rank customers  based on their totoal sales
select 
CustomerID,
sum(Sales) as totoalsales,
rank() over(order by sum(Sales) desc) rankcustomers
from salesdb.orders
group by CustomerID;

select 
CustomerID,
sum(Sales) as totoalsales,
rank() over(order by Sales desc) rankcustomers -- for sales not allowed beacise it is not pat of group by
from salesdb.orders-- so we have to use same columns
group by CustomerID;

select 
CustomerID,
sum(Sales) as totoalsales,
rank() over(order by CustomerID desc) rankcustomers-- same col used 
from salesdb.orders
group by CustomerID;

