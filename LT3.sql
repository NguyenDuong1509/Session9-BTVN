CREATE TABLE Products (
	product_id SERIAL PRIMARY KEY,
	category_id INT ,
	price NUMERIC (10,2),
	stock_quantity INT					
);
INSERT INTO Products (category_id, price, stock_quantity) VALUES
(1, 1500.00, 10), 
(1, 1200.50, 25), 
(2, 800.00, 15),   
(2, 950.00, 30),
(3, 45.99, 100),  
(3, 25.00, 200),
(4, 300.00, 8),    
(4, 550.00, 12),
(5, 120.00, 50),   
(5, 89.90, 75);

--Yeu cau 1
CREATE INDEX idx_products_category_id ON Products(category_id);
CLUSTER Products USING idx_products_category_id;
--Yeu cau 2
CREATE INDEX idx_price ON Products(price);
--Yeu cau 3
SELECT * 
FROM Products 
WHERE category_id = 3 
ORDER BY price;
--Index sẽ xếp dữ liệu theo sơ đồ phân cấp. Khi chúng ta thực hiện truy vấn dữ liệu thì sẽ thực hiện theo phương pháp tìm kiếm nhị phân giúp tối ưu tốc độ tìm kiếm nhanh hơn