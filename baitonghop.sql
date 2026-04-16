-- 1. TẠO DATABASE
DROP DATABASE IF EXISTS FashionShop;
CREATE DATABASE FashionShop;
USE FashionShop;

-- 2. TẠO BẢNG PRODUCTS
CREATE TABLE PRODUCTS (
    ProductID VARCHAR(10) PRIMARY KEY,
    ProductName VARCHAR(100) NOT NULL,
    Size VARCHAR(10),
    Price DECIMAL(10,2) CHECK (Price >= 0)
);

-- 3. INSERT DỮ LIỆU
INSERT INTO PRODUCTS (ProductID, ProductName, Size, Price)
VALUES
('P01', 'Ao so mi trang', 'L', 250000),
('P02', 'Quan jean xanh', 'M', 450000),
('P03', 'Ao thun basic', 'XL', 150000),
('P04', 'Ao hoodie', NULL, 200000); 

-- 4. CẬP NHẬT GIÁ
-- giảm giá P02 xuống 400000
UPDATE PRODUCTS
SET Price = 400000
WHERE ProductID = 'P02';

-- tăng toàn bộ sản phẩm lên 10%
UPDATE PRODUCTS
SET Price = Price * 1.1;

-- 5. XÓA SẢN PHẨM
DELETE FROM PRODUCTS
WHERE ProductID = 'P03';

-- 6. TRUY VẤN
-- xem toàn bộ sản phẩm
SELECT * FROM PRODUCTS;

-- in nhãn (Tên + Size)
SELECT ProductName, Size
FROM PRODUCTS;

-- sản phẩm giá > 300000
SELECT * FROM PRODUCTS
WHERE Price > 300000;