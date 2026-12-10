CREATE TABLE students (
    id serial,
    username varchar(20) NOT NULL,
    email varchar (30) NOT NULL,
    age smallint check (age >=18),
    is_Active BOOLEAN default true,

    PRIMARY KEY (id),
    UNIQUE (username, email)
);

select * from students;

-- Single row insertion
INSERT INTO students (username, email, age, is_Active) 
VALUES ('mrkashsaha', 'mr.akashsaha@gmail.com', 29, true);

-- Multirow insertin in database
INSERT INTO students (username, email, age, is_Active)
VALUES 
('mspriyanka', 'mspriyanaka@gmail.com', 33, true),
('tanvirM', 'tanvir2010@gmail.com', 33, true),
('abid100', 'abidip100@gmail.com', 44, false);



-- without columen list insert;
-- if there is no serial id then we may use this.
-- INSERT INTO students
-- VALUES (1, 'mrkashsaha', 'mr.akashsaha@gmail.com', 29, true);