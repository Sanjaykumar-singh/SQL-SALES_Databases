-- ->FORMATING AND CASTING(FORMAT,CONVERT,CAST)
-- -FORMAT->(YYYY-MM-DD(ISO),MM-DD-YYYY(USA),DD-MM-YYYY(EUROPEAN STANDARD)
-- formatting->is the changing the format of a value from one to another
-- casting -> changing the datatype from one to specific data type
-- DATEADD AND 
                |         CASTING                 |             FORMATTING              
-------------------------------------------------------------------------------------
CAST            |  Any Type to Any Type          |      ✘ No Formatting                
-------------------------------------------------------------------------------------
CONVERT         |  Any Type to Any Type          |      Formats only Date & Time       
-------------------------------------------------------------------------------------
FORMAT          |  Any Type to Only String       |      Formats ⟶ Date & Time, Numbers 


-- FORMAT()
select
  OrderID,
  CreationTime,
  DATE_FORMAT(CreationTime, '%d') AS dd-- format(CreationTime,'dd') as dd for sql server
FROM salesdb.orders;
	
    select
  OrderID,
  CreationTime,
  DATE_FORMAT(CreationTime, '%a') AS ddd
FROM salesdb.orders;

select
  OrderID,
  CreationTime,
  DATE_FORMAT(CreationTime, '%m') AS mm,
  DATE_FORMAT(CreationTime, '%b') AS m_name
FROM salesdb.orders;

select
  OrderID,
  CreationTime,
  DATE_FORMAT(CreationTime, '%m') AS mm,
  DATE_FORMAT(CreationTime, '%b') AS m_name
FROM salesdb.orders;

SELECT 
  OrderID,
  CreationTime,
  DATE_FORMAT(CreationTime, '%Y-%m-%d') AS iso_date,
  DATE_FORMAT(CreationTime, '%Y-%m-%d %H:%i:%s') AS iso_datetime
FROM salesdb.orders;
SELECT 
  OrderID,
  CreationTime,
  DATE_FORMAT(CreationTime, '%m/%d/%Y') AS usa_date,
  DATE_FORMAT(CreationTime, '%m/%d/%Y %r') AS usa_datetime -- with 12-hour time
FROM salesdb.orders;


select 
date_format(OrderDate,'%b %y') as mmd,
count(*)
from salesdb.orders
group by date_format(OrderDate,'%b %y');

-- CONVERT()
select 
convert(int,'123')as [string to int convert],
convert(date,'2025-08-20') as [string to date convert],
convert(date,CreationTime) as [datetime  to date convert]
from salesdb.orders;-- for sql server

SELECT 
  CAST('123' AS UNSIGNED) AS string_to_int_convert,
  CAST('2025-08-20' AS DATE) AS string_to_date_convert,
  CreationTime,
  DATE(CreationTime) AS datetime_to_date_convert
FROM salesdb.orders;


-- DATEADD(part,interval,date)->add or subtract a specific time interval to /from a date

select
OrderID,
OrderDate,
date_add(year,2,OrderDate) as twoyearlater
from salesdb.orders;-- for sql servaer

SELECT
  OrderID,
  OrderDate,
  DATE_ADD(OrderDate, INTERVAL 2 YEAR) AS twoyearlater
FROM salesdb.orders;
/* calculate the age of emplyoyees */
select 
EmployeeID,
BirthDate,
datediff(BirthDate,year,getdate()) as age-- for sql server
from salesdb.employees;
SELECT 
  EmployeeID,
  BirthDate,
  TIMESTAMPDIFF(YEAR, BirthDate, CURDATE()) AS age
FROM 
  salesdb.employees;
  
  /* find the avg shipping duration in days for each month*/
  select 
  OrderID,
  OrderDate,
  ShipDate,
  timestampdiff(day,OrderDate,Shipdate) as day 
  from salesdb.orders;
  
  select 
  month(OrderDate) as order_adte,
  avg(timestampdiff(day,OrderDate,ShipDate)) as avg_ship
  from salesdb.orders
  group by month(OrderDate);
  -- TIME GAP ANALYSIS
  /*find the number of days between each order and the previous prder*/
  select 
  OrderID,
  OrderDate as currunt_order_date,
  lag(OrderDate) over(order by OrderDate) as prvs_order_date,-- for sql
  timestampdiff(day,currunt_order_date,prvs_order_date) as no_of_days
  from salesdb.orders;
  select 
  OrderID,
  OrderDate as currunt_order_date,
  lag(OrderDate) over (order by OrderDate) AS prvs_order_date,
  timestampdiff(day, lag(OrderDate) over (order by OrderDate),OrderDate) as no_of_days
from salesdb.orders;
SELECT 
  OrderID,
  OrderDate AS currunt_order_date,
  LAG(OrderDate) OVER (ORDER BY OrderDate) AS prvs_order_date,
  DATEDIFF(OrderDate, LAG(OrderDate) OVER (ORDER BY OrderDate)) AS gap_in_days
FROM 
  salesdb.orders;
  
  
  -- VALIDATION->ISDATE->check if a value is a date,return 1 if the string is a valid date otherwie zero
  select 
  isdate('123') as Datecheck1; --but this function in only sql server
  isdate('2025-08-20') as Datecheck2
  isdate('20-08-2025') as Datecheck2;
  isdate('2025') as Datecheck4;
  isdate('08') as Datecheck4;


select 
OrderDate,
isdate(OrderDate),
case when isdate(orderDate) =1 then cast(OrderDate as date)
else '9999-01-01'
end neworderdate
from
(
select '2025-08-20' as OrderDate union
select '2025-08-21' union
select '2025-08-23' union
select '2025-08'
) as t ;
-- where isdate(OrderDate)=0

-- NULL
/*->NUll  means nothing ,unknown
-> null is not zero,null is not blank,null is not bank space
*/
-- ISNULL ->replace a null values with a specific values
-- ISNULL(vale,replac_value) it is limited to two values 

-- COALESCE->return the fist non null value from a list
-- >coalesce(val1.val2,val3,....) it is unlimited in mysql ifnull()


/* find the avg score of the customers */
select  
CustomerID,
Score,
coalesce(Score,0) as score2,
avg(Score) over() avgScore,
avg(coalesce(Score,0)) over() Avgacore2
from salesdb.customers;

/*
-Display the full name of customers in a single field
-by merging their first and last names
-and add 10 bonus points to each customers score
*/
   
select 
CustomerID,
FirstName,
LastName,
coalesce(LastName,' ') as lastname2,
concat(FirstName , ' ',coalesce(LastName,' ')) as full_name,
Score,
coalesce(Score,0)+10 as scorewithbonus
from salesdb.customers;

-- handle null before joining tables

/* sort the customers from lowest to highest scores,
-- with nulls appearing last
*/
select 
CustomerID,
Score,
case when Score is null then 1 else 0 end flag
from salesdb.customers
order by coalesce(Score, 999999);

select 
CustomerID,
Score,
case when Score is null then 1 else 0 end flag
from salesdb.customers
order by case when Score is null then 1 else 0 end,Score;

-- NULLIF(val1,val2)


select 
CustomerID,
Sales,
Quantity,
Sales/nullif(Quantity,0)  as price
from salesdb.Orders;

-- identify the customers who have no scores
select
*
from salesdb.customers
where Score is null;

select
*
from salesdb.customers
where Score is  not null;

-- list of all customers who   have not placed any orders
select
c.*,
o.OrderID
FROM salesdb.customers as c
left join salesdb.Orders as O
on c.CustomerID=o.CustomerID
where  o.CustomerID is null;


with Orders as (
select 1 Id,'A' Category union
select 2, null  union
select 3, '' union
select 4,' '
)
select
*,
length(Category) as cat_length,
trim(Category)as policy1,
nullif(trim(Category),'')as policy2,
coalesce(nullif(trim(Category),''),'unknown') as policy3
from Orders;

/* Retrieve employee details with gender displayed as full text*/
select 
EmployeeID,
FirstName,
LastName,
Gender,
case 
	when Gender='F' then 'FEMALE'
    when Gender='M' then 'MALE'
    else  'Noye awaible'
end  as Genderfulltext
from salesdb.employees;

--
select 
CustomerID,
FirstName,
Country,
case
	when Country='Germany' then 'GM'
    when Country='USA' then 'US'
    else 'unknown'
end as  counytr_abb
from salesdb.customers;

-- OR 

select 
CustomerID,
FirstName,
Country,
case country
	when 'Germany' then 'GM'
    when 'USA' then 'US'
    else 'unknown'
end as  counytr_abb
from salesdb.customers;
-- handling nulls
-- find the scores of customers and treat Nulls as 0
select 
CustomerID,
LastName,
Score,
avg(Score) over() AvgCustomer,
case 
	when Score is null then 0
    else Score
    end score_clean,
avg(case 
	when Score is null then 0
    else Score
	end ) over() avg_cust_clean
from salesdb.customers;

/* count how many times each customer has made an order with sales >30*/
select 
CustomerID,
sum( case 
	when Sales>30 then 1
    else 0
end) totalorderhighsales,
count(*) totoalorders
from salesdb.orders
group by CustomerID