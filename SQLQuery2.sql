create database practice_1;


use hello;
select * from Persons;

select * from Orders;

-- Inserting data from one table to another table

create table test(
	first_name varchar(50),
	last_name varchar(50)
);

insert into test
select FirstName, LastName from Persons;

select * from test;


select * from Persons
where LastName in ('Hansen', 'Pettersen');

select * from hr.Persons;

use namastesql;
select * from users;
select * from users2;

-- casting datetime as date 
select cast(order_date as date) as order_date_new
from users2;

select GETDATE();

-- Pattern Matching Like Operator

use practice_1;

select * from Orders;

select max(len(product_name)) from Orders;

-- Making SQL case sensitive
use "practice_1"
go
alter database "practice_1" set single_user with rollback immediate
go
alter database "practice_1" set multi_user
go

select product_name from Orders
where product_name like 'A%t'
group by product_name;

select top 50 percent * from Orders;

select * into temp_table
from Orders;

select * from temp_table;

drop table temp_table;

select * into hello.hr.Orders
from Orders;

use hello;
select * from hr.Orders;

drop table hr.orders;

use practice_1;

select * from Orders;

select distinct sub_category from Orders;

select sub_category, sum(sales) as total_sales
from Orders
--where sub_category = 'Phones'
group by sub_category
having max(order_date) > '2021-12-26';

select distinct top 5 order_date from Orders order by order_date desc;

select * from Orders where order_date > '2021-12-26';

select count(discount) from Orders;

use hello;
select * from Persons;
select * from Orders;

alter table Persons
alter column P_Id integer not null;

alter table Persons
add constraint pk_Persons primary key(P_Id);

alter table Orders
alter column O_Id integer not null;

alter table Orders
add constraint fr_Orders foreign key(P_Id) references Persons(P_Id)

delete from Orders where O_Id = 5;

exec sp_help 'Orders';

exec sp_help Persons;

use hello;

create table employees(
	emp_id integer primary key identity,
	name varchar(50) not null,
	registered_date date default getdate()

);

exec sp_rename 'employees.id', 'emp_id', 'column';

drop table employees;



create table dept(
	dep_id integer primary key identity,
	temp_text varchar(50),
	emp_id integer foreign key references employees(emp_id)
);

select * from employees;
select * from dept;

drop table dept;


insert into employees (name) values ('Natansh');
insert into employees (name) values ('Dushyant');
insert into employees (name) values ('Prakhar');
insert into employees (name) values ('Navneet');
insert into employees (name) values ('Hemant');

insert into dept (temp_text, emp_id) values ('hello', 3);
insert into dept (temp_text, emp_id) values ('hii', 4);
insert into dept (temp_text, emp_id) values ('byee', 1);



select * from employees
inner join dept on 1=1;

select * from employees, dept;

select e.emp_id as employee_e_id, e.name, d.emp_id as dept_e_id from employees e
inner join dept d on e.emp_id = d.emp_id;

select e.emp_id as employee_e_id, e.name, d.emp_id as dept_e_id from employees e
left join dept d on e.emp_id = d.emp_id;

select e.emp_id as employee_e_id, e.name, d.emp_id as dept_e_id from employees e
full outer join dept d on e.emp_id = d.emp_id;

use practice_1;
select * from orders;

select order_date, datename(month, order_date) as name_date from orders;

select order_id, customer_name, profit, case
	when profit < 100 then 'Low Profit'
	when profit >=100 and profit < 250 then 'Moderate Profit'
	when profit >=250 and profit < 400 then 'Good Profit'
	when profit >= 400 then 'High Profit'
	else 'hehe'
	end as profit_category
from orders;


select order_id, customer_name, profit, case
	when profit < 0 then 'Loss'
	when profit > 0 and profit < 100 then 'Very less profit'
	when profit >= 100 and profit < 250 then 'Moderate profit'
	when profit >= 250 and profit < 400 then 'Good profit'
	else 'Great profit'
	end as profit_category
from orders;


