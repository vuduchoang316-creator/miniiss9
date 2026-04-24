create database manager_store;
use manager_store;

create table Customer (
	customer_id int primary key auto_increment,
    full_name varchar(255) not null,
    email varchar(100) unique not null,
    sex tinyint not null,
    date_birth date 
);

create table Category (
	category_id int primary key auto_increment,
    category_name varchar(100) not null 
);

create table Product (
	product_id int primary key auto_increment,
    product_name varchar(100) not null ,
    price decimal(10,2) check(price > 0) NOT NULL ,
    category_id int not null ,
    foreign key (category_id) references category(category_id)
);
create table Orders (
	order_id int primary key auto_increment,
    order_date date default(current_date()),
    customer_id int ,
    foreign key (customer_id) references Customer(customer_id)
);

create table Order_Detail (
	order_detail_id int primary key,
	order_id int ,
    product_id int ,
    quantity int not null ,
    total_price decimal(10,2) check(total_price > 0) NOT NULL, 
    foreign key (order_id) references Orders(order_id),
    foreign key (product_id) references Product (product_id),
    unique(order_id,product_id)
);

INSERT INTO Category (category_name) VALUES
('Electronics'),
('Clothing'),
('Books'),
('Home Appliances'),
('Sports');

INSERT INTO Customer (full_name, email, sex, date_birth) VALUES
('Nguyen Van A', 'a@gmail.com', 1, '1995-05-10'),
('Tran Thi B', 'b@gmail.com', 0, '1998-08-20'),
('Le Van C', 'c@gmail.com', 1, '1992-03-15'),
('Pham Thi D', 'd@gmail.com', 0, '2000-12-01'),
('Hoang Van E', 'e@gmail.com', 1, '1997-07-07'); -- không mua

INSERT INTO Product (product_name, price, category_id) VALUES
('iPhone 14', 20000000, 1),
('T-Shirt', 200000, 2),
('Novel Book', 150000, 3),
('Washing Machine', 7000000, 4),
('Football', 300000, 5);

INSERT INTO Orders (order_date, customer_id) VALUES
('2026-04-01', 1),
('2026-04-02', 2),
('2026-04-03', 3),
('2026-04-04', 4);

INSERT INTO Order_Detail (order_detail_id, order_id, product_id, quantity, total_price) VALUES
(1, 1, 1, 1, 20000000),
(2, 2, 2, 2, 400000),
(3, 3, 3, 1, 150000),
(4, 4, 4, 1, 7000000);

update Product 
set price = 18000000
where product_id = 1;

update Customer
set email = 'cdz@gmail.com'
where customer_id = 3;

delete from Order_Detail
where order_detail_id = 2;

-- c1
select
full_name, email,
case 
when sex = 0 then 'Nữ' 
when sex = 1 then 'Nam'
else '3d'
end as nameSex 
, date_birth
from Customer;

-- c2 
select full_name , email,
(year(now()) - year(date_birth)) as age,
case 
when sex = 0 then 'Nữ' 
when sex = 1 then 'Nam'
else '3d'
end as nameSex 
from Customer
order by (year(now()) - year(date_birth))  
limit 3;

-- c3 
select 
c.customer_id,
o.order_date,
o.order_id,
c.full_name
from Orders o
inner join Customer c
on o.customer_id = c.customer_id;

-- c4 
select 
category_id ,
count(product_id) as totalProduct
from Product
group by category_id
having count(product_id) >= 2;

-- c5
select 
product_name,
price
from Product 
where price > (
	select avg(price)
    from Product
);

-- c6
select 
full_name ,
email,
date_birth,
case 
when sex = 0 then 'Nữ' 	
when sex = 1 then 'Nam'
else '3d'
end as nameSex 
from Customer 
where customer_id NOT IN (
	select
    customer_id
    from Orders
);

select 
category_id ,
sum(price) as total_price
from Product
group by  category_id 
having sum(price) > 1.2*(
	select avg(total_price)
    from Order_Detail
);

select 
product_name,
price,
category_id
from Product p1 
where price in (
	select max(price)
    from Product p2
    where p1.category_id = p2.category_id
);

select 
full_name
from Customer 
where customer_id in (
	select customer_id 
    from Orders 
    where order_id in (
		select order_id 
        from Order_Detail
        where product_id in (
			select 
            product_id 
            from Product
            where category_id = (
				select category_id 
                from Category 
                where category_name = 'Điện tử'
			)
		)
	)
);




