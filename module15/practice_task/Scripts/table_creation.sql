create table students (
	student_id serial primary key,
	first_name varchar(50),
	last_name varchar(50), 
	email varchar(100),
	phone varchar (20),
	country varchar (50), 
	enrollment_date date
);

create table courses (
	course_id serial primary key,
	course_title varchar(150),
	category varchar(50),
	price numeric(10, 2),
	instructor varchar(100),
	published_year integer
	
);

create table enrollments (
	enrollment_id serial primary key,
	student_id integer references students(student_id),
	course_id integer references courses (course_id),
	enrollment_date date,
	progress_percentage integer,
	paid_amount numeric (10, 2)
);

drop table students;
drop table courses;
drop table enrollments;


