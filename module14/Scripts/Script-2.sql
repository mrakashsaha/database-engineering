create table employees (
	emp_id int,
	emp_name varchar(50), 
	dept_id int);

create table departments (
	dept_id int,
	dept_name varchar(50)
);



insert into employees values (1, 'Akash Kumar Saha', 101), (2, 'Tanvir Mahbub', 102);
insert into departments values (101, 'Radilogy & Imaging'), (102, 'Human Resourece');



select * from employees;
select * from departments;


--cross join
select * from employees cross join departments;


-- natural join
select * from employees natural join departments;
