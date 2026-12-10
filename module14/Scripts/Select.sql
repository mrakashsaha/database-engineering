-- Create a new students table
create table students (
	student_id serial primary key,
	first_name varchar (50) not null,
	last_name varchar(50) not null,
	age smallint,
	grade char(2),
	course varchar(50),
	email varchar (100) unique,
	dob date,
	blood_group varchar(5),
	country varchar(50)
);

--Insert data into tables
insert into students (first_name, last_name, age, grade, course, email, dob, blood_group, country)
values
('Arif', 'Hossain', 20, 'A+', 'Data Analysis', 'arifh@gmail.com', '2005-03-15', 'O+', 'Bangladesh'),
('Oliver', 'Smith', 24, 'B+', 'Computer Science', 'oliver.smith@gmail.com', '2001-07-21', 'A-', 'United Kingdom'),
('Aarav', 'Sharma', 22, 'A', 'Software Engineering', 'aarav.sharma@gmail.com', '2003-11-10', 'B+', 'India'),
('Emma', 'Johnson', 21, 'A-', 'Database Management', 'emma.j@gmail.com', '2004-02-18', 'O-', 'United States'),
('Tanvir', 'Hasan', 23, 'B', 'Web Development', 'tanvirh@gmail.com', '2002-09-05', 'AB+', 'Bangladesh'),
('Yuki', 'Tanaka', 19, 'A+', 'Data Science', 'yuki.tanaka@gmail.com', '2006-04-12', 'A+', 'Japan'),
('Liam', 'Wilson', 25, 'B-', 'Cyber Security', 'liam.w@gmail.com', '2000-12-25', 'B-', 'Australia'),
('Sofia', 'Garcia', 22, 'A', 'Artificial Intelligence', 'sofia.garcia@gmail.com', '2003-06-30', 'O+', 'Spain'),
('Noah', 'Martin', 26, 'C+', 'Networking', 'noah.martin@gmail.com', '1999-08-14', 'AB-', 'Canada'),
('Tanjila', 'Sultana', 20, 'A+', 'Data Analysis', 'tanjilas@gmail.com', '2005-01-19', 'B+', 'Bangladesh'),
('Ahmed', 'Khan', 27, 'B+', 'Software Engineering', 'ahmed.khan@gmail.com', '1998-05-22', 'O+', 'Pakistan'),
('Anika', 'Chowdhury', 23, 'A-', 'Computer Science', 'anika.c@gmail.com', '2002-10-08', 'A+', 'Bangladesh'),
('Rafael', 'Silva', 21, 'B', 'Web Development', 'rafael.silva@gmail.com', '2004-03-27', 'O-', 'Brazil'),
('Mia', 'Schneider', 24, 'A+', 'Database Management', 'mia.schneider@gmail.com', '2001-07-16', 'B-', 'Germany'),
('Daniel', 'Brown', 28, 'C', 'Cyber Security', 'daniel.brown@gmail.com', '1997-12-03', 'AB+', 'United States'),
('Priya', 'Patel', 22, 'A', 'Artificial Intelligence', 'priya.patel@gmail.com', '2003-04-11', 'O+', 'India'),
('Nayeem', 'Hassan', 20, 'B+', 'Data Science', 'nayeemh@gmail.com', '2005-09-29', 'A-', 'Bangladesh'),
('Isabella', 'Rossi', 25, 'A-', 'Networking', 'isabella.rossi@gmail.com', '2000-02-07', 'B+', 'Italy'),
('Sabbir', 'Hossain', 23, 'B-', 'Software Engineering', 'sabbirh@gmail.com', '2002-06-17', 'O+', 'Bangladesh'),
('Chloe', 'Dubois', 19, 'A+', 'Computer Science', 'chloe.dubois@gmail.com', '2006-11-23', 'AB-', 'France'),
('Mehedi', 'Hasan', 26, 'B', 'Data Analysis', 'mehedih@gmail.com', '1999-01-14', 'A+', 'Bangladesh'),
('Lucas', 'Muller', 21, 'A-', 'Web Development', 'lucas.muller@gmail.com', '2004-08-20', 'O-', 'Germany'),
('Ethan', 'Taylor', 24, 'B+', 'Database Management', 'ethan.taylor@gmail.com', '2001-03-09', 'B+', 'United Kingdom'),
('Priya', 'Das', 22, 'A+', 'Artificial Intelligence', 'priya.das@gmail.com', '2003-12-15', 'AB+', 'India'),
('Kenji', 'Sato', 27, 'C+', 'Cyber Security', 'kenji.sato@gmail.com', '1998-07-04', 'A+', 'Japan'),
('Samira', 'Khan', 20, 'A', 'Networking', 'samira.k@gmail.com', '2005-05-26', 'B-', 'Pakistan'),
('Mateo', 'Lopez', 29, 'B-', 'Data Science', 'mateo.lopez@gmail.com', '1996-10-31', 'O-', 'Mexico'),
('Nabila', 'Sultana', 23, 'A+', 'Software Engineering', 'nabilas@gmail.com', '2002-01-28', 'A-', 'Bangladesh'),
('Adnan', 'Karim', 25, 'B+', 'Computer Science', 'adnan.karim@gmail.com', '2000-04-16', 'AB+', 'United Arab Emirates'),
('Sohana', 'Rahman', 21, 'A-', 'Data Analysis', 'sohanar@gmail.com', '2004-09-13', 'O+', 'Bangladesh');


-- Using Select operation

select *  from students;

select first_name, age from students;

--column alias
select first_name as "First Name", age as "years" from students;

--Sorting
select 
student_id,
first_name,
blood_group,
country,
age
from students 
order by age desc;

--distinct
select distinct country from students;

--Problem Soultion with AND opeator

--Select all student who live in United States
select * from students
where country = 'United States';

-- Select Students with A+ grade in Database Mangement
select * from students
where grade = 'A+' and course = 'Database Management' 

--select student with a blood group O+

select * from students
where blood_group = 'O+';


--Problem soultion with or operator

--select students who lives in india or bangladesh
select first_name, country from students
where country = 'Bangladesh' or country = 'India'


--select students with grade with A+ or "B-" grade in Computer Science or Data Science
select * from students
where (grade = 'A+' or grade = 'B+') and (course = 'Data Science' or course = 'Computer Science');

--select student from bangladesh or india and stuent age is 20;
select * from students
where (country = 'Bangladesh' or country = 'India') and age = 22;


--Comparison operator

--select student above 20 years
select first_name, age from students 
where age >= 20;

--select all student without India

--not equal to symbol != or we may use <>

select * from students
where country != 'India' and country != 'Bangladesh';

--select student whose age between 20 to 22;
select * from students
where age between 21 and 24;

--select student from bangladesh india or united state using IN operator

select * from students
where country in ('Bangladesh', 'India', 'United States')

--Another example of in operator

select * from students 
where course in ('Database Management', 'Data Science', 'Computer Science') and grade in ('A+', 'B+');

--for search type of works in postgres
--select students whoese first name start with 'A'
select * from students
where first_name like 'M%';

select * from students
where first_name like '%a';

select * from students
where first_name like 'M__';

select * from students
where first_name like 'M__';

select * from students
where first_name like '%a_';


--ILIKE is case insensative
select * from students
where email ilike 'A%'


--select student whose last name end with n
select * from students
where last_name like '%n'

--not operator
select first_name, country from students
where not country = 'India';

select first_name, country, grade from students
where not grade = 'A+';

