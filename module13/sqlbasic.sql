-- create new database
CREATE DATABASE school;

-- delete database
DROP DATABASE school;

-- table cration
CREATE TABLE student (
    id serial,
    name varchar(50),
    age int,
    is_active boolean,
    dob date
);

DROP TABLE IF EXISTS student;

-- create table with constrains

CREATE TABLE students (
    id serial PRIMARY KEY,
    username varchar(20) NOT NULL,
    email varchar (100) UNIQUE,
    age SMALLINT CHECK (age >= 18),
    is_active BOOLEAN DEFAULT true
)

select * from students

drop table students;
