CREATE DATABASE day1;
USE day1;

CREATE TABLE customers (
    id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(100) NOT NULL,
    phone VARCHAR(15) UNIQUE,
    address TEXT,
    customer_type ENUM('Normal', 'VIP') DEFAULT 'Normal'
);

CREATE TABLE products (
    id INT PRIMARY KEY AUTO_INCREMENT,
    product_name VARCHAR(150) NOT NULL,
    category VARCHAR(50),
    price DECIMAL(10, 2) NOT NULL,
    stock INT DEFAULT 0
);

-- Tạo bảng Đơn hàng
CREATE TABLE orders (
    id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT,
    order_date DATE DEFAULT (CURRENT_DATE),
    status ENUM('completed', 'cancelled') DEFAULT 'completed',
    FOREIGN KEY (customer_id) REFERENCES customers(id)
);

-- Tạo bảng Chi tiết đơn hàng
CREATE TABLE order_details (
    id INT PRIMARY KEY AUTO_INCREMENT,
    order_id INT,
    product_id INT,
    quantity INT NOT NULL,
    total_price DECIMAL(10, 2),
    FOREIGN KEY (order_id) REFERENCES orders(id) ON DELETE CASCADE,
    FOREIGN KEY (product_id) REFERENCES products(id)
);

INSERT INTO customers (full_name, phone, address, customer_type) VALUES 
('Nguyễn Văn An', '0901234567', 'Số 12 Đường Láng, Hà Nội', 'VIP'),
('Trần Thị Bích', '0917654321', 'Hẻm 456 CMT8, TP.HCM', 'VIP'),
('Lê Hoàng Minh', '0934567890', '45 Cầu Giấy, Hà Nội', 'Normal'),
('Phạm Thu Hà', '0945678901', 'Kiệt 89 Phan Châu Trinh, Đà Nẵng', 'Normal'),
('Võ Quốc Huy', '0956789012', '123 Trần Hưng Đạo, Cần Thơ', 'Normal'),
('Đặng Văn Lâm', '0967890123', 'Lê Lợi, Hải Phòng', 'Normal'), 
('Hoàng Anh Tuấn', '0978901234', 'Quang Trung, Vinh', 'Normal');

INSERT INTO products (product_name, category, price, stock) VALUES 
('Mì tôm Hảo Hảo', 'Thực phẩm', 4500, 100),
('Nước mắm Nam Ngư', 'Thực phẩm', 35000, 50),
('Tương ớt Chinsu', 'Thực phẩm', 15000, 30),
('Coca Cola 1.5L', 'Đồ uống', 20000, 0),
('Bia Larue', 'Đồ uống', 12000, 200),
('Nước suối Aquafina', 'Đồ uống', 5000, 150),
('Dầu gội Clear', 'Hóa mỹ phẩm', 120000, 20),
('Sữa tắm Lifebuoy', 'Hóa mỹ phẩm', 95000, 25),
('Bột giặt Omo', 'Hóa mỹ phẩm', 180000, 15),
('Kem đánh răng PS', 'Hóa mỹ phẩm', 30000, 40);

INSERT INTO orders (customer_id, order_date, status) VALUES 
(1, '2025-04-10', 'completed'),
(2, '2025-04-11', 'completed'),
(3, '2025-04-12', 'completed'),
(1, '2025-04-13', 'cancelled'), -- Don huy
(5, '2025-04-14', 'completed');

INSERT INTO order_details (order_id, product_id, quantity, total_price) VALUES 
(1, 1, 10, 45000), (1, 2, 1, 35000), (1, 3, 1, 15000), -- Don 1 co 3 mon
(2, 7, 1, 120000), (2, 8, 1, 95000),
(3, 5, 5, 60000), (3, 6, 2, 10000), (3, 1, 4, 18000), -- Don 3 co 3 mon
(4, 9, 1, 180000), (4, 10, 2, 60000),
(5, 1, 5, 22500), (5, 3, 2, 30000);

UPDATE products 
SET stock = stock - 5 
WHERE id = 1;