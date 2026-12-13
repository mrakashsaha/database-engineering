update students
set email = 'default@email.com'
where email is null;

select * from students order by student_id asc;

update students 
set grade = 'A+'
where student_id in (1, 2);