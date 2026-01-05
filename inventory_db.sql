CREATE DATABASE inventory_db;
USE inventory_db;

CREATE TABLE products (
    product_id INT AUTO_INCREMENT PRIMARY KEY,
    product_name VARCHAR(100),
    category VARCHAR(50),
    price DECIMAL(10,2),
    quantity INT,
    supplier VARCHAR(100)
);

CREATE TABLE sales (
    sale_id INT AUTO_INCREMENT PRIMARY KEY,
    product_id INT,
    quantity_sold INT,
    sale_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);
USE inventory_db;

INSERT INTO products (product_name, category, price, quantity, supplier) VALUES
('Laptop', 'Electronics', 55000, 25, 'Dell'),
('Mouse', 'Electronics', 600, 150, 'Logitech'),
('Keyboard', 'Electronics', 1200, 100, 'HP'),
('Monitor', 'Electronics', 14000, 40, 'Samsung'),
('Printer', 'Electronics', 9000, 20, 'Canon'),
('Desk Chair', 'Furniture', 4500, 60, 'Ikea'),
('Office Desk', 'Furniture', 12000, 30, 'Ikea'),
('Pen Drive 64GB', 'Accessories', 800, 200, 'SanDisk'),
('External HDD 1TB', 'Accessories', 5500, 50, 'Seagate'),
('Router', 'Networking', 3200, 35, 'TP-Link');

