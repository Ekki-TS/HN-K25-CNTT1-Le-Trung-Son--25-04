CREATE DATABASE IF NOT EXISTS shop;
USE shop;

CREATE TABLE customers (
    id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(100) NOT NULL,
    phone VARCHAR(15) UNIQUE,
    address VARCHAR(255),
    customer_type ENUM('Normal', 'VIP') DEFAULT 'Normal'
);

CREATE TABLE products (
    id INT PRIMARY KEY AUTO_INCREMENT,
    product_name VARCHAR(100) NOT NULL,
    category VARCHAR(50),
    price DECIMAL(10,2) CHECK (price > 0),
    stock INT DEFAULT 0 CHECK (stock >= 0)
);

CREATE TABLE orders (
    id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT,
    order_date DATE,
    status ENUM('completed', 'cancelled') DEFAULT 'completed',
    FOREIGN KEY (customer_id) REFERENCES customers(id)
);

CREATE TABLE order_details (
    id INT PRIMARY KEY AUTO_INCREMENT,
    order_id INT,
    product_id INT,
    quantity INT CHECK (quantity > 0),
    total_price DECIMAL(10,2),
    FOREIGN KEY (order_id) REFERENCES orders(id),
    FOREIGN KEY (product_id) REFERENCES products(id)
);

INSERT INTO customers (full_name, phone, address, customer_type) VALUES
('Nguyen Van A', '0901111111', 'Ha Noi', 'VIP'),
('Tran Thi B', '0902222222', 'Ha Noi', 'Normal'),
('Le Van C', '0903333333', 'Hai Phong', 'VIP'),
('Pham Thi D', '0904444444', 'Da Nang', 'Normal'),
('Hoang Van E', '0905555555', 'Hue', 'Normal'),
('Do Thi F', '0906666666', 'Ha Noi', 'Normal'),
('Bui Van G', '0907777777', 'Ha Noi', 'Normal');

INSERT INTO products (product_name, category, price, stock) VALUES
('Laptop Dell', 'Electronics', 1500, 10),
('iPhone 13', 'Electronics', 1200, 5),
('Samsung TV', 'Electronics', 800, 0),
('Nike Shoes', 'Fashion', 200, 20),
('Adidas Shirt', 'Fashion', 100, 15),
('Jeans', 'Fashion', 80, 25),
('Rice 5kg', 'Food', 20, 50),
('Milk', 'Food', 5, 100),
('Coffee', 'Food', 10, 30),
('Chocolate', 'Food', 8, 40);

INSERT INTO orders (customer_id, order_date, status) VALUES
(1, '2024-01-01', 'completed'),
(2, '2024-01-02', 'completed'),
(3, '2024-01-03', 'cancelled'),
(1, '2024-01-04', 'completed'),
(4, '2024-01-05', 'completed');

INSERT INTO order_details (order_id, product_id, quantity, total_price) VALUES
(1,1,1,1500),
(1,4,2,400),
(2,2,1,1200),
(2,5,1,100),
(3,3,1,800),
(3,7,2,40),
(4,1,1,1500),
(4,6,2,160),
(5,8,5,25),
(5,9,3,30),
(1,10,2,16),
(2,7,1,20);

UPDATE products
SET stock = stock - 5
WHERE id = 1;

SELECT * FROM products; 