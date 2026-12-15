--Subquery meaning a queary inside another query;
create table employees (
	id serial primary key,
	name varchar(50), 
	department varchar (50),
	salary int

);

insert into employees (name, department, salary) values
('Rahim', 'IT', 50000),
('Karim', 'HR', 40000),
('Selim', 'IT', 60000),
('Jamal', 'Finanace', 45000),
('Kamal', 'HR', 35000);

select * from employees;

--find the highest salary;
select max(salary) from employees;

-- find which employee get the heighest salary;

select * from employees
where salary = (select max(salary) from employees);

-- find which employee get more than  avg salary;
select * from employees 
where salary > (select avg(salary)from employees)

--name of the employee who get the heightest salary in HR department
select * from employees
where salary = (select max(salary) from employees where department = 'HR')




