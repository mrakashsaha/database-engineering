create procedure delete_emp_by_id (emp_id int)
language plpgsql
as
$$
begin
 delete
from
	employees
where
	id = emp_id;
end;

$$


call delete_emp_by_id(22);

select * from employees;


--incrase low salary of a specific department
create procedure increase_low_salary (dept varchar(50))
language plpgsql
as
$$
-- to declear a variable name
declare avg_salary int;

begin
 select avg(salary) into avg_salary from employees where department = dept;
 update employees
 set salary = salary * 1.10
 where department = dept and salary < avg_salary;
end
$$

call increase_low_salary('HR');


select avg(salary) from employees where department = 'HR';
