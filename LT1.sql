CREATE TABLE Orders (
	order_id SERIAL PRIMARY KEY,
	customer_id INT,
	order_date DATE,
	total_amount NUMERIC(10,2)
);
INSERT INTO Orders (customer_id, order_date, total_amount) VALUES
(101, '2023-10-01', 150.50),
(102, '2023-10-02', 200.00),
(101, '2023-10-03', 75.25),
(103, '2023-10-05', 310.00),
(104, '2023-10-10', 45.00),
(102, '2023-10-12', 120.75),
(105, '2023-10-15', 500.00),
(103, '2023-10-18', 89.90),
(106, '2023-10-20', 25.00),
(101, '2023-10-25', 135.60);

--Yeu cau 1
CREATE INDEX idx_customer_id ON Orders(customer_id);
--Yeu cau 2
EXPLAIN 
SELECT * FROM Orders WHERE customer_id = 101;

/*
Trước khi tạo index thì tốc độ select chậm với tốc độ Seq Scan on orders  (cost=0.00..1.12 rows=1 width=28), sau tạo index thì select với tốc độ nhanh hơn
với tốc độ Index Scan using idx_customer_id on orders  (cost=0.14..8.15 rows=1 width=28) 
*/

