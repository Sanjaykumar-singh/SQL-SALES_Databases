-- INSERT data into the table
-- ruel-> match the no of col and values
use mydatabase ;

insert into customers (id,first_name,country,score)
values 
(7,'Anna','USA',null),
(8,'Sam',NULL,100);
select * from customers;

insert into customers (id,first_name)
values 
(9,'sokat');
select * from customers;

-- INSERT (USING SELECT FROM another table)
-- copy data from customers table into persons
insert into persons(id,person_name,birth_date,phone)
select 
id,
first_name,
null,
'unknown'
from customers;

-- DELETE the ata drom table and without where all rows will be updated!
-- delet all customer with and id greater than 5
delete from customers
where id>5;

select * from customers;
-- TRUNCATE  clear the whole table at once without checking or logging
-- delete all the data from table persons
truncate table persons;

