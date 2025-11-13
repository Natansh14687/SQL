use namastesql;
create table users(
	id integer,
	order_date date,
	product_name varchar(500),
	total_price decimal(6,2),
	payment_method varchar(50)
);

select * from users;
insert into users values(1,'2025-11-04','Baby Milk',30.5, 'UPI');

alter table users alter column order_date datetime;

alter table users add user_name varchar(50);

alter table users drop column user_name;

create table users2(
	order_id integer not null unique,
	order_date datetime,
	payment_methods varchar(20) check(payment_methods in ('UPI', 'CREDIT CARD')),
	discount integer check(discount <= 20),
	category varchar(100) default 'Mens Wear'
);

select * from users2;

insert into users2 (order_id, order_date,payment_methods,discount,category) values
(1, 2025-11-04, 'CREDIT CARD', 11, 'Kids Wear');

insert into users2 values
(2, 2025-11-04, 'UPI', 19, 'Womens Wear');

insert into users2 (order_id, order_date, payment_methods) values 
(3, 2025-11-04, 'upi');

alter table users2 alter column payment_methods varchar(20) not null; -- check will not be dropped by this cmd as check is separate object

delete from users2 where payment_methods is null;

update users2 set discount = 10;

select distinct payment_methods from users2;


