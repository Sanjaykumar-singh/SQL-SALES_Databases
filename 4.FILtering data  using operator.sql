-- COMPARISION OPERATOR
-- retrieve all customers from germany
select *
from customers
where country='Germany';

select *
from customers
where country !='Germany';

select *
from customers
where score>500;
select *
from customers
where score>=500;

-- LOGICAL OPERATOR
-- and opeartor  when all conditions are true
select *
from customers
where country='USA' and score>500;
-- or operator atleast one condition is true

select *
from customers
where country='USA' or score>500;

-- not opeartor
select *
from customers
where  not score < 500;

-- BETWEEN OPERATOR(check if a value is within a range)
select *
from customers
where score between 100 and 500;

select *
from customers
where score >=100 and score <= 500;

-- MEMBERSHIP OPERATOR( check if a value exists in a list)
select *
from customers
where country in ('Germany','USA');

select *
from customers
where country  not in ('Germany','USA');

-- LIKE OPERATOR(search for a pattern in text)
-- % for anything and - for exactly one 


/* find all customer whose name starts with m */
select *
from customers
where first_name like 'm%';
/* find all customer whose name ends with n*/
select *
from customers
where first_name like '%n';
/* find all customer whose name contain r*/
select *
from customers
where first_name like '%r%';

/* find all customer whose name contain rin the third position*/
select *
from customers
where first_name like '__r%';








