create table Customers (
	customer_id serial primary key,
	name varchar(100),
	total_spent numeric(10,2)
);
create table Orders (
	order_id serial primary key,
	customer_id int references Customers(customer_id),
	total_amount numeric (10,2)
);
INSERT INTO Customers (customer_id, name, total_spent) VALUES
(1, 'Nguyen Van A', 0),
(2, 'Tran Thi B', 0),
(3, 'Le Van C', 0),
(4, 'Pham Minh D', 0),
(5, 'Hoang Thi E', 0),
(6, 'Vu Hoang F', 0),
(7, 'Phan Van G', 0),
(8, 'Do Thi H', 0),
(9, 'Trinh Van I', 0),
(10, 'Ly Thi K', 0);
--Yeu cau 1
CREATE OR REPLACE PROCEDURE add_order_and_update_customer(
    p_customer_id INT, 
    p_amount NUMERIC
)
LANGUAGE plpgsql
AS $$
DECLARE
    v_customer_exists BOOLEAN;
BEGIN
    SELECT EXISTS(SELECT 1 FROM Customers WHERE customer_id = p_customer_id) 
    INTO v_customer_exists;
    IF NOT v_customer_exists THEN
        RAISE EXCEPTION 'Khách hàng ID % không tồn tại. Không thể thêm đơn hàng.', p_customer_id;
    END IF;
    INSERT INTO Orders (customer_id, total_amount)
    VALUES (p_customer_id, p_amount);
    UPDATE Customers
    SET total_spent = COALESCE(total_spent, 0) + p_amount
    WHERE customer_id = p_customer_id;
    RAISE NOTICE 'Đã thêm đơn hàng và cập nhật chi tiêu cho khách hàng %', p_customer_id;
END;
$$;

CALL add_order_and_update_customer(1, 500000);
SELECT * FROM Customers WHERE customer_id = 1;