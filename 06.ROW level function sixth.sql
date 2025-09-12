-- ->SQL FUNCTION ARE TWO TYPES
-- 1.SINGLE ROW FN(types->String,Numeric,Date& time,Null)
-- 2.MULTI_ROW FN(types ->Aggregate fn(basics),	Window(advanced)


-- STRING FUNCTION ->(MANIPULATION,CALCULATION,STRING EXTRACTION)


-- 1.CONCAT
select 
first_name,
country,
concat(first_name,'-',country) as name_country
from mydatabase.customers;
-- 2.UPPER AND LOWER
select 
first_name,
country,
concat(first_name,'-',country) as name_country,
lower(first_name) as low_name,
upper(first_name) as upp_name
from mydatabase.customers;

-- 3.TRIM( to remove space  from the word)
select 
first_name,
length(first_name) as len_name,
length(trim(first_name)) as len_trim_name
-- length(first_name)-length(trim(first_name)) as flag
from mydatabase.customers;
-- where length(first_name) !=length(trim(first_name))

-- 4.REPLACE(replace specific character with a new character

select 
'123-456-7890' as phone ,
replace('123-456-7890','-','/') as clean_phone;
select
'report.txt',
replace('report.txt','.txt','.csv') as newfile_name;

-- 6.LEN(to calculate length of character or value)

select
first_name,
length(first_name) as len_name
from mydatabase.customers;

-- 7.STRING EXTRACTION(LEFT and RIGHT)
-- -> extract specific number of character from the start and end

select 
first_name,
left(first_name,2),
right(first_name,2)
from mydatabase.customers;

-- 8.SUBSTRING->(extract the character afetr the nth charater exctract n number of charactaer)
/* retrieve a list of cust first name after removing the first character*/
select
first_name,
substring(first_name,2,length(first_name)) as sub_name
from mydatabase.customers;

-- ->NUMBER FUNCTION
-- 1.ROUND
select 
3.156,
round(3.156,2) as round_value,
round(3.156,1) as round_value,
round(3.156,0) as round_value,
round(3.156,4) as round_value;

-- 2.ABS
select
-10,
abs(-10);

-- -> DATE(YY/MM/DD) AND TIME(HH/MM/SS)  AND DATETIME(YY/MM/DD HH/MM/SS)
select 
orderID,
OrderDate,
ShipDate,
CreationTime,
'2025-08-20' as Hardcoded_date,
now(), -- for current datetime
curdate() -- only current date
from salesdb.orders;
-- getdate()  function used to  get currect date in SQL server
select 
orderID,
OrderDate,
ShipDate,
CreationTime
from salesdb.orders;
-- ->(PARTS EXTRACTION,FORMAT AND CASTING,CALCULATIONS,VALIDATION)
-- 1.PART EXTRACTION(DAY,MONTH,YEAR,DATEPART,DATENAME,DATETRUNC,EOMONTH)

select 
orderID,
CreationTime,
day(CreationTime),
month(CreationTime),
year(CreationTime),
dayofmonth(CreationTime)
from salesdb.orders;

select 
OrderID
OrderDate,
extract(year from OrderDate), -- datepart in sql server inplace of extract
extract(month from OrderDate),
extract(week from OrderDate),
extract(day from OrderDate),
extract(week from OrderDate),
extract(hour from CreationTime)
from salesdb.orders;

select 
OrderID,
OrderDate,
CreationTime,
dayname(CreationTime),
monthname(CreationTime),
year(CreationTime),
weekday(CreationTime)-- datepart and datename for sql server
from salesdb.orders;


-- DATETRUNC->

select 
OrderID,
OrderDate,
CreationTime,
date_format(CreationTime,'%Y-01-01') as year, -- datetrunc in case of sqlserver
date_format(CreationTime,'%Y-%m-01') as month,
date_format(CreationTime,'%Y-%m-%d') as day,
date_format(CreationTime, '%Y-%m-%d %H:00:00') as hour,
date_format(CreationTime, '%Y-%m-%d %H:%i:00') as minutes,
date_format(CreationTime, '%Y-%m-%d %H:%m:%s') as seconds
from salesdb.orders;

select  
CreationTime,
count(*)
from salesdb.orders
group by CreationTime;

select  
date_format(CreationTime,'%Y-%m-01') as month,
count(*)
from salesdb.orders
group by date_format(CreationTime,'%Y-%m-01') ;

select  
date_format(CreationTime,'%Y-01-01') as year,
count(*)
from salesdb.orders
group by date_format(CreationTime,'%Y-01-01') ;

-- ->EOMONTH(end of month)  EXTRACTION PART (return the date)
select  
OrderID,
CreationTime,
last_day(CreationTime) as eom_lastday
from salesdb.orders;

select  
OrderID,
CreationTime,
last_day(CreationTime) as eom_lastday,-- eomonth not in mysql
DATE_FORMAT(CreationTime, '%Y-%m-01') AS start_of_month
from salesdb.orders;
/* How many orders were placed each year*/
select 
year(OrderDate),
count(*) as no_of_orders
from salesdb.orders
group by year(OrderDate);
/* How many orders were placed each month*/
select 
month(OrderDate),
count(*) as no_of_orders
from salesdb.orders
group by month(OrderDate);

/* show all orders orders were placed during the month of february*/

select *
from salesdb.orders
where month(OrderDate)=2; 







