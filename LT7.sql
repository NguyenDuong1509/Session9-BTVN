create table Customers (
	customer_id serial primary key,
	name varchar(100),
	email varchar(100)
);
create table orders (
	order_id serial primary key,
	customer_id int references Customers(customer_id),
	amount int,
	order_date date
);
--Yeu cau 1 + 2 + 3
create or replace procedure add_order(
p_customer_id INT, 
p_amount NUMERIC)
language plpgsql
as $$
begin 
	if not exists (Select 1
				 from Customers
				 where customer_id = p_customer_id) then
	raise exception 'Không có mã khách hàng trong bảng khách hàng';
	end if;
	insert into orders (customer_id,amount,order_date) values
	(p_customer_id,p_amount,p_order_date);
	
end;
$$;