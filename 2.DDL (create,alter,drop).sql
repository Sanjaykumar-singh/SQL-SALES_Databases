-- CREATE THE TABLE AND USE CRUD OPERATION
/* CREATE  a new table called persons with columns: id,perso name,doban dphone*/
create table persons  (
id int not null ,
person_name varchar(50) not null,
birth_date date,
phone varchar(15) not null,
constraint pk_persons primary key (id)
);


-- ALTER TABLE(edit the table or adding the data)
-- add a new col called email to the persons table
alter table persons
add email varchar(50) not null;
select * from persons;

-- DROP -> remove the column  phone from the persons table
alter table persons
drop column phone;
select * from persons;

-- DELETE THE TABLE FROM DATABASE
drop table persons;


