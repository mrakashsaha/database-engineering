--Scaler functins upper, lower, concat, length

select upper(first_name) from students;

select concat (first_name, ' ', last_name) as "Full Name" from students;

--Aggreate function avg, max, min, sum, count
select avg(age) as avg_age from students;

select count(first_name) from students;
select count(*) from students;

select max (age) from students;

select sum (age) as sum_of_age from students;
