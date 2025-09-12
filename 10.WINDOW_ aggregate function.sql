-- AGGREGATE WINDOW FUNCTION
-- ->COUNT,SUM,AVG,MIN,MAX

-- COUNT() -> count the nuber of non_null values in the column se care fully for null values
-- it allows any data type  and also include the duplicates

/* find the total number of ordersand also provide details such as order id */
select
OrderID,
OrderDate, 
count(*) as totalorders
from salesdb.orders;-- error 

select
OrderID,
OrderDate, 
count(*)  over()   totalorders,
count(*) over(partition by CustomerID) orderbycust
from salesdb.orders;

-- find the total number of cust additionalyy provide all cust details
select 
*,
count(*) over() totoal_cust
from salesdb.customers;

-- find the total number of score for the cust
select 
*,
count(*) over() total_cust,
count(score) over() total_cust
from salesdb.customers;

select 
*,
count(*) over() total_cust_star,
count(1) over() total_cust_one,
count(score) over() total_cust_score,
count(Country) over() total_country
from salesdb.customers;

-- check whether the table  orders contain any duplicate rows
select 
OrderID,
count(*) over(partition by OrderID) checkpk-- bcheck by primary key
from salesdb.orders;
select
OrderID,
count(*) over(partition by OrderID) checkpk
from salesdb.ordersarchive;-- it has duplicates becoz cjeckpk miore than 1

select *
from(
	select
		OrderID,
		count(*) over(partition by OrderID) checkpk
	from salesdb.ordersarchive) as t
    where checkpk>1;
    
    -- SUM FN
/*find the total sales across all orders and the total sales for each product*/
-- additionaly ,provide details such as order id and order date

select 
	OrderID,
	OrderDate,
    Sales,
    sum(Sales) over() totalsales,
    sum(Sales) over(partition by ProductID) salesby_roduct
from salesdb.orders;

-- COMPARISION USES CASES
-- FIND the  % contribution of each prod sales to the total sales
select
OrderID,
ProductID,
Sales,
sum(Sales) over() totalsales,
sales/sum(Sales) over() *100 aspercentageof_total
from salesdb.orders;


-- AVG FUNCTION

-- avg sales of eachn product
select 
ProductID,
avg(Sales) over() as avg_sales
from salesdb.orders;
-- find the avg sales across all orders
-- and find avg sales for each product
-- and provide deatisl orderid,productid
select 
ProductID,
OrderID,
Sales,
avg(sales) over() avg_sales,
avg(coalesce(sales,0)) over(partition by ProductID) as avg_salesby_prod -- for handle null
from salesdb.orders;

-- find all orders where sales are higher  than avg sales across orders
select *
from(
	select  
	OrderID,
	ProductID,
	Sales,
	avg(Sales) over() avgsales -- we cant use wfn in the where calsue so use sebquery
	from salesdb.orders ) as t
    where	Sales>avgsales;
    
    -- MIN,MAX fn
    
    select 
    OrderID
    OrderDate,
    ProductID,
    Sales,
    min(Sales) over()  minsales,
    max(sales) over() maxsales,
    min(Sales) over(partition by ProductID)  minsalesby_prod,
    max(sales) over(partition by ProductID) maxsalesby_prod
    from salesdb.orders;
    
    -- show the employee with the highest salaries
 select 
 *
 from(
	select 
		*,
		max(Salary) over()  as highestsalary
		from salesdb.employees
        ) t
        where Salary=highestsalary;
--  find the deviation of each sales from the minimum and maximum sales amounts

select
OrderID,
OrderDate,
ProductID,
Sales,
max(Sales) over() highestsale,
min(Sales) over() lowestsale,
Sales-min(Sales) over() as devfrommin,
Sales-max(Sales) over() as devfrommax
from salesdb.orders;

-- RUNNING TOTALA ND ROLLING TOTAL
-- >tracking currect sales with target sales(tracking) ,providing insights into historical pattern(trend analysisi)
        
        
-- calculae the moving avg of sales for each product over time,
-- avg sales for each prod over time including the next order
select 
OrderID,
ProductID,
OrderDate,
Sales,
avg(Sales) over(partition by ProductID) avgbyprod,
avg(Sales) over(partition by ProductID order by OrderDate) movingavg
from salesdb.orders;

select 
OrderID,
ProductID,
OrderDate,
Sales,
avg(Sales) over(partition by ProductID) avgbyprod,
avg(Sales) over(partition by ProductID order by OrderDate) movingavg,
avg(Sales) over(partition by ProductID order by OrderDate rows between current row and 1 following) rollingavg
from salesdb.orders;

