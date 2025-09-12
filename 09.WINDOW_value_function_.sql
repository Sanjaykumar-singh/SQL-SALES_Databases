-- VALUE FUNCTION ->acces a vlaue from other rows
-- LEAD,LAG,FIRST_VALUE,LAST_VALUE

 -- USED FOR TIME SERIES ANALYSIS
 
 
-- LEAD ->access a value from the next row within a window
-- LAG -> access a value from the prev row within a window
/*analyze the month over month(mom) performance by finding the % change in sales between the current and prev month */
select 
OrderID,
OrderDate,
month(OrderDate) ordermonth,
Sales
from salesdb.orders;

select
*,
currentmonthsales-prevmonthsales as mom_change,
(currentmonthsales-prevmonthsales)/prevmonthsales *100 as mom_percentagechange
from (
select 
	month(OrderDate) ordermonth,
	sum(Sales) currentmonthsales,
	lag(sum(Sales)) over(order by month(OrderDate)) prevmonthsales
from salesdb.orders
group by month(OrderDate) 
) t ;

-- customer retention analysis
-- -> measure customer behavior and loyalty to help businesses build strong realationships with customers.cross


-- analyse customer loyalty by ranking customers based on the avg number of days betwenn orders
/* in order to analyse customers loyalty,rank customers based on the avg days between their orders */
select 
OrderID,
CustomerID,
OrderDate as current_order,
lead(OrderDate) over(partition by CustomerID order by OrderDate)  as next_order,
timestampdiff(day,OrderDate,lead(OrderDate) over(partition by CustomerID order by OrderDate)) as days_untill_nextorder
from salesdb.orders;

select 
CustomerID,
avg(days_untill_nextorder) avgdays,
rank() over(order by avg(days_untill_nextorder)) rankavg
from(
	select 
OrderID,
CustomerID,
OrderDate as current_order,
lead(OrderDate) over(partition by CustomerID order by OrderDate)  as next_order,
timestampdiff(day,OrderDate,lead(OrderDate) over(partition by CustomerID order by OrderDate)) as days_untill_nextorder
from salesdb.orders
) t
group by CustomerID;


-- FIRST_VALUE ->access a value from row within a window
-- LAST_VALUE  ->Access a value from the last row within a window

/* find the lowest and highest sales for each product*/

select 
OrderID,
ProductID,
Sales,
first_value(Sales) over (partition by ProductID order by Sales) as lowest_sales,
last_value(Sales) over (partition by ProductID order by Sales rows between current row and unbounded following) as highest_sales,
first_value(Sales) over( partition by ProductID order by Sales desc) high_salest2,
min(Sales) over (partition by ProductID ) as lowest_sales2,
max(Sales) over (partition by ProductID order by Sales) as highest_sales2
from salesdb.orders;
