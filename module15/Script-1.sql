select true = true, null = null, 2 = 1, 1 = 1;


insert into students (first_name, last_name, age, blood_group, country) 
values ('Rafique', 'Hossain', 22, 'O+', 'Bangladesh');

--when we do operation with null = then return will be null accrodning to postgres so we need to use is operator here
select * from students where email is null;



--coalesce is a function, when I pass argument in this function, it will check for not null value, and return 1st not null value;
select coalesce (2, null);
select coalesce(null, 2);

select coalesce (null, null, 3, null, 2);

--when we need this function
select first_name, age, coalesce(email, 'Not Provided') as email from students;