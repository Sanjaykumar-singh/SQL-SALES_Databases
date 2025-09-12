

-- for single line comment
/*  multiline comment
*/
use mydatabase;
select * 
from customers;

select 
	first_name,
	country ,
	score
from customers;


select *
from customers
where score>500; -- to filter data based on condition use where

select *
from customers 
where score !=0;

select *
from 
	customers 
where country='Germany';

-- ORDER BY( sorting data by asc or desc manner)
select *
from customers
order by score asc;

select *
from customers
order by score desc;

-- (nested) order by sort the data
select *
from customers
order by 
country asc,
score desc; -- sort the result by the country and then by highest score 

select *
from customers
order by 
score desc,
country asc;-- see first have more priority than other and so on

-- (group by) comes between where and order by to aggregate the data
-- gby combines rows with the same value 
-- gby aggregate a column by another column e.g total score by country(category,aggregation)
select 
	country,-- we can use only gby col and aggrgate col here 
	sum(score) as total_score-- alias
from customers
group by country;






select 
	country,-- we cannt use another col witout using in  gby 
	sum(score) as total_score-- alias
from customers
group by country;
use  mydatabase;
select 
	country,
    first_name,
	sum(score) as total_score -- alias
from customers
group by country,first_name ;
 -- find the total score and total number of customers for each country
 select 
 country,
 sum(score),
 count(id)
 from customers
 group by country; 



select 
	country,-- we can use only gby col and aggrgate col here 
	sum(score) as total_score-- alias
from customers
group by country;

-- Having (filter data after aggregation),having like the filter 
-- can be used only with groupby
-- before the aggregation use where to filter the data and having after the aggregation to filter the data

select
	country,
	sum(score)
from  customers
group by country
having sum(score)>750;

select
	country,
	sum(score)
from  customers
where score>400
group by country
having sum(score)>700;
/*find the avg score for each country considering only considering only customers with a score not equal to 0 and 
return  only those countries with an average score greater than 430 */
select 
country,
avg(score) as avg_score
from customers
where score!=0
group by country
having avg(score)>430;

-- DISTINCT to remove duplicate of data
-- return list of all countries 
select
 distinct country
 from customers;
 
 -- TOP and LIMIT -> Restrict the number of rows returned (or limit your data)
 -- in mysql limit inplace of TOP
 select  *
 from customers
 order by score  desc
 limit 3;
 
 -- retrieve the lowest 2 customers based on the score
 select *
 from customers
 order by score asc
 limit 2;
 
 -- get the two most recent orders
 select * from orders
 order by order_date desc
 limit 2;
 
 -- SELECT STATIC VALUES
 select 123;
 
 select 234 as number;
 select 
 id,
 country,
 'new cust' as cust_type
 from customers;
 
 


















