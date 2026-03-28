create table Products (
	product_id SERIAL primary key,
	name varchar(100),
	price numeric(10,2),
	category_id int
);
INSERT INTO Products (name, price, category_id) VALUES
('iPhone 15 Pro', 25000000.00, 1),
('Samsung Galaxy S23', 18000000.00, 1),
('MacBook Air M2', 28000000.00, 1),
('Nồi chiên không dầu', 2500000.00, 2),
('Máy hút bụi Dyson', 12000000.00, 2),
('Lò vi sóng Sharp', 3200000.00, 2),
('Bút bi Thiên Long', 5000.00, 3),
('Sổ tay A5', 55000.00, 3),
('Kẹp giấy màu', 15000.00, 3),
('Máy tính Casio', 550000.00, 3);
--Yeu cau 1
create or replace procedure update_product_price(p_category_id INT, p_increase_percent NUMERIC)
language plpgsql
as $$
begin 
	update Products
	set price = price * (1+p_increase_percent/100)
	where category_id = p_category_id;
end;
$$
--Yeu cau 2 :Sử dụng biến để tính giá mới cho từng sản phẩm trong vòng lặp
create or replace procedure update_product_price(p_category_id INT, p_increase_percent NUMERIC)
language plpgsql
as $$
declare 
	v_price numeric(10,2);
	v_product_id RECORD;
begin 
 for v_product_id IN 
	select product_id,name,price 
	from Products
	where category_id = p_category_id
loop
	v_price = v_product_id.price * (1+p_increase_percent/100);
	
	update Products
	set price = v_price
	where product_id = v_product_id.product_id;
end loop;
end;
$$

--Yeu cau 3
SELECT product_id, name, price, category_id 
FROM Products 
WHERE category_id = 2;

CALL update_product_price (2,10);

