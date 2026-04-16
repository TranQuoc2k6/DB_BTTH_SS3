create database shop_fashion;
use shop_fashion;

create table products(
	id_product varchar(10) primary key,
    name_product varchar(100) not null,
    size_product enum('S','L','M','XL'),
    price_product decimal(10)
);

insert into products(id_product, name_product, size_product, price_product)
values
	('P01', 'Áo sơ mi trắng', 'L', 250000),
    ('P02', 'Quần Jean xanh', 'M', 450000),
    ('P03', 'Áo thun Basic', 'XL', 150000),
    ('P04', 'Áo hoodie', null , -200000);
    
update products
set price_product = '400000'
where id_product = "P02";

SET SQL_SAFE_UPDATES = 0;
update products
set price_product = price_product * 1.1;

delete from products where id_product = 'P03';

select * from products;

select name_product, size_product from products;

select * from products
where price_product > 300000;


