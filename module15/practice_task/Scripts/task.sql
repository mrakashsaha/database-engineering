--PRACTICE QUESTIONS


--Display all students and their phone numbers.
--If the phone number is NULL, show 'Not Provided' using COALESCE.
select student_id, first_name, last_name, email, coalesce(phone, 'Not Provided'), country, enrollment_date from students;



--Show all courses ordered by price (highest to lowest) and limit the result to 5 courses.
select * from courses order by price desc limit 5;


--Display courses for page 2, assuming 3 courses per page, using LIMIT and OFFSET.
select * from courses limit 3 offset 1*3;

--Update the price of all courses in the Programming category by increasing it 10%.
select * from courses where category = 'Programming';

update courses 
set price = price + (price*0.1)
where category = 'Programming';


--
--Delete all enrollment records where progress_percentage is NULL.
select * from enrollments;
delete from enrollments where progress_percentage is null;


--
--Find the total paid amount per course category using GROUP BY.
select course_id, sum(paid_amount) from enrollments group by course_id;


--
--Show course categories where the average course price is greater than 60 using HAVING.
select category, avg(price) from courses group by category having avg(price)>60;


--
--Count how many students are enrolled in each course.
select course_id, count(student_id) as enroll_student_count from enrollments group by course_id;


--
--Explain what happens if you try to insert an enrollment with a student_id that does not exist in the students table.
--It throws an refernce fk error.
--
--Display student full name, course title, and paid amount using an INNER JOIN.
select * from students;
select * from courses;
select * from enrollments;

select concat(first_name, ' ', last_name) as "full name", course_title, paid_amount
from students 
join enrollments on students.student_id = enrollments.student_id
join courses on enrollments.course_id = courses.course_id;


--Display all students and their enrolled courses.
--Include students who have not enrolled in any course using a LEFT JOIN.

select * from students
left join enrollments on students.student_id = enrollment_id;



--Display all courses and their enrolled students.
--Include courses that have no enrollments using a RIGHT JOIN.
select * from enrollments
right join courses on enrollments.course_id = courses.course_id;


--
--Display all students and all courses, even if there is no matching enrollment, using a FULL JOIN.

select * from students s
full join enrollments e on s.student_id = e.student_id
full join courses c on c.course_id = e.enrollment_id;

--
--Show the number of enrollments per year based on enrollment_date.
select count (*) as total_enrollment,  extract(year from enrollment_date) as enrollment_year
from enrollments
group by enrollment_year;
--
--Find the average progress percentage per course, ignoring NULL values.
select e.course_id, c.course_title, avg(e.progress_percentage) from enrollments e 
join courses c on e.course_id = c.course_id
group by e.course_id, c.course_title;

select * from enrollments;

