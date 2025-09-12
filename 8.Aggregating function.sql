-- AGGEREGATE FUNCTION-> give single values and functions are given below
-- SUM(),AVG(),MAX(),MIN(),COUNT()

--  find the total number of orders
select 
count(*) as totoal_no_of_orders
from salesdb.orders;

-- find the total sales of the orders
select 
CustomerID,
count(*) as totoal_no_of_orders,
sum(sales),
avg(Sales) as avg_sales,
max(sales) as highest_sales,
min(sales) as lowhest_sales
from salesdb.orders
group by CustomerID;

--
select 
Country,


-- ->WINDOW BASICS OR ANALYTICAL FUNCTIONS

count(*) as totoal_no_of_orders,
sum(Score),
avg(Score) as avg_score,
max(Score) as highest_score,
min(Score) as lowhest_score
from salesdb.customers
group by Country;
