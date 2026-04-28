
USE SalesManagement;

DROP TABLE IF EXISTS Order_Detail;
DROP TABLE IF EXISTS Orders;
DROP TABLE IF EXISTS Product;
DROP TABLE IF EXISTS Customer;

CREATE TABLE Product (
    product_id VARCHAR(10) PRIMARY KEY,
    product_name VARCHAR(255) NOT NULL,
    manufacturer VARCHAR(100),
    price DECIMAL(18, 4) CHECK (price >= 0),
    stock_quantity INT check(stock_quantity >= 0)
);

CREATE TABLE Customer (
    customer_id VARCHAR(10) PRIMARY KEY,
    full_name VARCHAR(255) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    phone VARCHAR(20) UNIQUE,
    address TEXT
);

CREATE TABLE Orders (
    order_id VARCHAR(10) PRIMARY KEY,
    order_date DATE DEFAULT (CURRENT_DATE),
    total_amount DECIMAL(18, 4),
    customer_id VARCHAR(10),
    FOREIGN KEY (customer_id) REFERENCES Customer(customer_id)
);

CREATE TABLE Order_Detail (
    order_id VARCHAR(10),
    product_id VARCHAR(10),
    quantity INT NOT NULL,
    sale_price DECIMAL(18, 4) NOT NULL,
    PRIMARY KEY (order_id, product_id),
    FOREIGN KEY (order_id) REFERENCES Orders(order_id),
    FOREIGN KEY (product_id) REFERENCES Product(product_id)
);

ALTER TABLE Orders ADD COLUMN note TEXT;
ALTER TABLE Product RENAME COLUMN manufacturer TO nha_san_xuat;

INSERT INTO Product VALUES 
('P01', 'MacBook Air M2', 'Apple', 28000000, 10),
('P02', 'iPhone 15 Pro', 'Apple', 26000000, 15),
('P03', 'Ram 16GB Kingston', 'Kingston', 1500000, 50),
('P04', 'SSD 500GB Samsung', 'Samsung', 12000000, 20),
('P05', 'Mainboard ASUS Z790', 'ASUS', 18000000, 5);

INSERT INTO Customer VALUES 
('C01', 'Vũ Hoàng Nhiệm', 'nhiemptit@gmail.com', '0933445566', 'Linh Tây, Thủ Đức'),
('C02', 'Nguyễn Phương Vy', 'vyptit@gmail.com', '0901234567', 'TP.HCM'),
('C03', 'Từ Nhân Đức', 'ducptit@gmail.com', NULL, 'Hà Nội'),
('C04', 'Nguyen Tuan Khang', 'khangptit@gmail.com', '0911223344', 'Đà Nẵng'),
('C05', 'Nguyễn Đăng Khoa', 'khoaptit@gmail.com', '0922334455', 'Cần Thơ');

INSERT INTO Orders (order_id, total_amount, customer_id) VALUES 
('DH001', 30000000, 'C01'),
('DH002', 12000000, 'C02'),
('DH003', 18000000, 'C04'),
('DH004', 28000000, 'C01'),
('DH005', 40000000, 'C05');

INSERT INTO Order_Detail VALUES 
('DH001', 'P01', 1, 28000000),
('DH001', 'P03', 1, 1500000),
('DH002', 'P04', 1, 12000000),
('DH003', 'P05', 1, 18000000),
('DH004', 'P01', 1, 28000000);

SET SQL_SAFE_UPDATES = 0;
UPDATE Product SET price = price * 1.1 WHERE nha_san_xuat = 'Apple';
SET SQL_SAFE_UPDATES = 1;
DELETE FROM Customer WHERE phone IS NULL;

SELECT * FROM Product 
WHERE price BETWEEN 10000000 AND 20000000;

SELECT p.product_name FROM Product p
INNER JOIN Order_Detail od ON p.product_id = od.product_id
WHERE od.order_id = 'DH001';

SELECT DISTINCT c.full_name, c.email FROM Customer c
INNER JOIN Orders o ON c.customer_id = o.customer_id
INNER JOIN Order_Detail od ON o.order_id = od.order_id
INNER JOIN Product p ON od.product_id = p.product_id
WHERE p.product_name = 'MacBook Air M2';