select title, username from posts join users on posts.user_id = users.id;

select * from posts join users on posts.user_id = users.id;

select p.id, title, username  from posts p join users u on p.user_id = u.id;

insert into posts (title)
values ('This is a check post for null user');

select * from posts;

select * from posts inner join users on posts.user_id = users.id;
select * from users inner join posts on posts.user_id = users.id;

-- inner joint only kept who satisfy he condition.