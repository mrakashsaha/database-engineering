CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100),
    email VARCHAR(150),
    age INT,
    created_at TIMESTAMP
);


INSERT INTO users (name, email, age, created_at)
SELECT
    'User ' || n,
    'user' || n || '@example.com',
    FLOOR(RANDOM() * 43 + 18)::INT,
    NOW() - RANDOM() * INTERVAL '365 days'
FROM GENERATE_SERIES(1, 100000) AS n;


explain analyze 
select * from users where email = 'user100000@example.com';

create index idx_users_email
on users (email)

drop index idx_users_email;

