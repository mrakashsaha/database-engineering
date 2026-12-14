
select * from posts left join users on posts.user_id  = users.id;


select * from posts right join users on posts.user_id  = users.id;

select * from posts full join users on posts.user_id = users.id;