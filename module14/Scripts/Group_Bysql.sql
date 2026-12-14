--find the avg age of students in a country
select country, avg(age) from students
group by country;

--count the nummer of students in a country;
select count (*), country from students group by country;

--count students by grade;
select count (*) as student_count, grade from students group by grade order by student_count desc;


--lets understand group by with filltering

--select coures where enroll student is more than 3;
select count (*) as enrolled_student, course from students group by course having count(*)>3;

-- select countries where average student age is greater than 21
select avg(age), country from students group by country having avg(age)>21;