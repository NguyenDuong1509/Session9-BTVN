CREATE TABLE Sales (
	sale_id SERIAL PRIMARY KEY,
	customer_id INT,
	product_id INT,
	sale_date DATE, 
	amount INT
);
INSERT INTO Sales (customer_id, product_id, sale_date, amount) VALUES
(101, 1, '2026-01-10', 1500),
(102, 2, '2026-01-12', 800),
(101, 3, '2026-01-15', 50),
(103, 1, '2026-01-20', 1500),
(104, 5, '2026-02-01', 120),
(102, 2, '2026-02-05', 800),
(105, 4, '2026-02-10', 300),
(101, 2, '2026-02-15', 950),
(103, 3, '2026-03-01', 25),
(104, 1, '2026-03-05', 1200);

--Yeu cau 1
CREATE VIEW CustomerSales AS
SELECT customer_id, SUM(amount) AS total_amount,COUNT(sale_id) AS total_orders
FROM Sales
GROUP BY customer_id;
--Yeu cau 2
SELECT * FROM CustomerSales 
WHERE total_amount > 1000;
--Yeu cau 3
UPDATE CustomerSales 
SET total_amount = 5000 
WHERE customer_id = 101;
/*
Không thể cập nhật qua view phức tạp PosgreSQL báo lỗi.
*/