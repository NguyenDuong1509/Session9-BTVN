CREATE TABLE Sales (
    sale_id SERIAL PRIMARY KEY,
    customer_id INT,
	amount INT,
    sale_date DATE
);
INSERT INTO Sales (customer_id, amount, sale_date) VALUES
(1, 500, '2026-01-01'),
(2, 1200, '2026-01-02'),
(1, 300, '2026-01-05'),
(3, 2500, '2026-01-10'),
(2, 450, '2026-01-15'),
(4, 100, '2026-02-01'),
(1, 150, '2026-02-05'),
(3, 800, '2026-02-10'),
(5, 2000, '2026-02-15'),
(2, 600, '2026-03-01');
--Yeu cau 1
CREATE OR REPLACE PROCEDURE calculate_total_sales(start_date DATE, end_date DATE, OUT total NUMERIC)
LANGUAGE plpgsql
AS $$
BEGIN 
	SELECT amount INTO total
	FROM Sales
	WHERE sale_date BETWEEN start_date AND end_date;
	IF total IS NULL THEN
    total := 0;
    END IF;
END;
$$;
--Yeu cau 2
CALL calculate_total_sales('2026-01-01', '2026-02-01', NULL);
