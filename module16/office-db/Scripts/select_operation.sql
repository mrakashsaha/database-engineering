--Inner join to retrive empolyee and department information

select
	*
from
	employees e
inner join departments d on
	e.department_id = d.department_id;


select
	*
from
	employees
inner join departments
		using (department_id);


--show department name with average salary

select
	department_name,
	avg(employees.salary)
from
	employees
inner join departments
		using (department_id)
group by
	department_name;

--Count Employee in each department
select
	department_name,
	count(*) as employee_count
from
	employees
inner join departments
		using (department_id)
		group by (department_name);



--Find the department name with higest avg salary

select 
d.department_name, avg(e.salary) from employees e
inner join departments d
	using (department_id)
group by d.department_name
order by avg(e.salary) desc limit 1;


--Count the employees hired each year
select extract(year from hire_date) as hired_year, count(*) from employees
group by extract(year from hire_date);



