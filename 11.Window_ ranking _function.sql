-- RANK->types are
-- ->ROW_NUMBER,RANK,DENSE_RANK,CUME_DIST,PERCENT_RANK,NTILE

-- ROW_NUMBER->Assign a unique number to each row and doesnt handle ties
select 
OrderID,
ProductID,
Sales,
row_number() over(order by Sales desc) sales_rank
from salesdb.orders;

-- RANK-> assign a rank to each row and handle ties
select 
OrderID,
ProductID,
Sales,
row_number() over(order by Sales desc) sales_rowrank,
rank() over(order by Sales desc) sales_rank
from salesdb.orders;

-- DENSE RANK->assign a rank to each row,it handle ties,it doesnot leaves gaps in rankin

select 
OrderID,
ProductID,
Sales,
row_number() over(order by Sales desc) sales_rowrank,
rank() over(order by Sales desc) sales_simple_rank,
dense_rank() over(order by Sales desc) sales_dence_rankwith_no_gap
from salesdb.orders;
-- TOP N ANALYSIS
-- find the top highest for each product
select *
from(
select 
OrderID,
ProductID,
Sales,
row_number() over(partition by ProductID order by Sales desc) rankby_prod
from salesdb.orders 
) t
where rankby_prod=1; -- for filter first row

-- BOTTOM N ANALYSIS
-- frind the lowest 2 customers based on theier total sales
select *
from(
select 
CustomerID,
sum(Sales) total_sale,
row_number() over(order by sum(Sales) desc) as rankcustomers
from salesdb.orders 
group by CustomerID
) t
where rankcustomers<=2;

-- GENERATE UNIQUE ID 
-- assign unique ID to the rows of the order archive 

select *,
row_number() over(order by OrderID,OrderDate) unique_id
from salesdb.ordersarchive;
-- identify duplicate and return clean data without duplicate
select * from(
select 
*,
row_number() over(partition by OrderID order by CreationTime desc) rn
from salesdb.ordersarchive) t
where rn=1;

-- NTILE(n)-> devides the rows into a specified number of aprox equal group (buckets)
select 
OrderID,
Sales,
ntile(4) over(order by Sales desc) foue_bucket,
ntile(3) over(order by Sales desc) three_bucket,
ntile(2) over(order by Sales desc) two_bucket,
ntile(1) over(order by Sales desc) one_bucket
from salesdb.orders;

-- DATA SEGMENTAION using NTILE
-- segment all orders into three cat high,low and medium
select *,
case 
	when bucket=1 then 'high'
	when bucket=2 then 'medium'
	when bucket=3 then 'low'
end salessegmentations
from(

select
OrderID,
Sales,
ntile(3) over(order by Sales desc) bucket
from salesdb.orders ) t;

-- in order to export the data ,devide the orders into 2 groups.
select 
*,
ntile(2) over(order by OrderID) buckets
from salesdb.orders;

-- CUME_DIST BASED RANKING->  for distribution analyse 
select 
Product,
Price,
cume_dist() over(order by Price desc) distrank
from salesdb.products;



-- PERCENT_RANK-> calculate the relative position of each row
select 
Product,
Price,
percent_rank() over(order by Price desc) distrank
from salesdb.products;
-- find the product that fall within th highest 40% of the prices
select
*,
concat(distrank*100,'%') distrankperc
from (
	select 
Product,
Price,
cume_dist() over(order by Price desc) distrank
from salesdb.products ) t
where distrank<=0.4;


