create table employe (
	id serial,
	name varchar(100),
	age int

);

drop table employe;

--Renaming table name
alter table employe rename to employee;

--add column in a existing table
alter table employee add column email varchar(50);


alter table employee drop column email;

--renaming table column name
alter table employee rename column name to user_name;


--modying constrains
alter table employee 
alter table column user_name type varchar(50);

--add new constrains to existing table
alter table employee
alter column email set not null;

-- remove constrans from existing column
alter table employee 
alter column email drop not null;

--add new default value to existing columen
alter table employee 
alter column email set default 'default@email.com';

-- insert value to check default is working of not
insert into employee(user_name, age)
values('mr.jamal', 30);

-- add table level contraint
alter table employee
add constraint unqiue_employee_email unique (email);

alter table employee
add constraint pk_emloyee_id primary key (id);

--remove table level constrain
alter table employee 
drop constraint unqiue_employee_email;





