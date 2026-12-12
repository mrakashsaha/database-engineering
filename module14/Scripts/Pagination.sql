--limit and offset
select * from students limit 5;



select * from students offset 5 limit 5;


select * from students where country in ('Bangladesh', 'India') limit 5 offset 5;


select * from students limit 5 offset 5 * 0; -- when user in page 1, (1-1) = 0
select * from students limit 5 offset 5 * 1; -- when user in page 2, (2-1) = 1
select * from students limit 5 offset 5 * 2; -- when user in page 2, (3-1) = 2
select * from students limit 5 offset 5 * 3; -- when user in page 4, (3-1) = 3


