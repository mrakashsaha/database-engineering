--crate user table
create table users (
	id serial primary key,
	username varchar (25) not null
);


--create post_table 
create table posts (
	id serial primary key,
	title text not null,
	user_id integer references "users"(id)
);

insert into users (username)
values
('akashsaha'),
('hridoysaha'),
('alihossain'),
('rajondip'),
('tanvirm');

insert into posts (title, user_id)
values
('Enjoying a sunny day with, Hridoy', 2),
('Rajon just share a amazing story', 1),
('Exploring adventures with Tanvir Mahbub', 4),
('Tanvir''wisdome alswa leaves me inpired', 3);




