CREATE TABLE Users (
	user_id SERIAL PRIMARY KEY,
	email VARCHAR(100),
	username VARCHAR(100)
);
INSERT INTO Users (email, username) VALUES
('nguyenvana@example.com', 'vanan_99'),
('tranthib@gmail.com', 'thi_be_tran'),
('le_hoang_c@yahoo.com', 'hoangle_pro'),
('pham_minh_d@outlook.com', 'minh_dang_pham'),
('hoang_thu_e@hcmut.edu.vn', 'thu_hoang_95'),
('vu_gia_f@company.com', 'giavu_work'),
('dang_lan_g@freemail.net', 'lan_dang_88'),
('bui_tien_h@service.io', 'tien_bui_dev'),
('ngo_mai_i@startup.vn', 'mai_ngo_creative'),
('do_quang_k@webmail.com', 'quang_do_123');
--Yeu cau 1
CREATE INDEX idx_email ON Users USING HASH (email);
--Yeu cau 2
EXPLAIN 
SELECT * FROM Users
WHERE email = 'pham_minh_d@outlook.com';
/*
-Trước khi tạo INDEX HASH tốc độ truy cập chậm 
với tốc độ Seq Scan on users  (cost=0.00..12.12 rows=1 width=440),
còn sau khi tạo INDEX HASH tốc độ truy cập nhanh hơn 
với tốc độ Index Scan using idx_email on users  (cost=0.00..8.02 rows=1 width=440)
*/