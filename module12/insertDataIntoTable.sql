CREATE TABLE person (
    id serial PRIMARY KEY,
    username varchar (30) unique,
    email varchar (50) unique,
    age SMALLINT CHECK (age>=18),
    isActive BOOLEAN DEFAULT true
);


-- Single row insertion
INSERT INTO person (id, username, email, age)
VALUES (2, 'mostofakamal', 'mostofaKamal@gmail.com', 30);

select * from person;


-- Multirow insertion

INSERT INTO person (username, email, age, isActive)
VALUES
('tushar', 'tushar@gmail.com', 20, false),
('rakib', 'rakib@gmail.com', 16, true),
('sajib', 'sajib@gmail.com', 22, false),
('sohel', 'sohel@gmail.com', 11, true);