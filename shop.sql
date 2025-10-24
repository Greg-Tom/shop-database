CREATE TABLE customers (
  customer_id INT AUTO_INCREMENT PRIMARY KEY,
  first_name VARCHAR(60) NOT NULL,
  last_name VARCHAR(60) NOT NULL,
  email VARCHAR(120) NOT NULL UNIQUE,
  phone VARCHAR(30),
  created_at TIMESTAMP
) ENGINE=InnoDB;

CREATE TABLE products (
  product_id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(150) NOT NULL,
  category VARCHAR(50),
  material VARCHAR(80),
  size VARCHAR(20),
  color VARCHAR(50),
  price DECIMAL(10,2) NOT NULL,
  stock INT DEFAULT 0,
  rating DECIMAL(3,2) DEFAULT 0
);

CREATE TABLE orders (
  order_id INT AUTO_INCREMENT PRIMARY KEY,
  customer_id INT,
  status VARCHAR(20),
  total DECIMAL(12,2) DEFAULT 0,
  shipping_address VARCHAR(255),
  payment_method VARCHAR(20),
  FOREIGN KEY (customer_id) REFERENCES customers(customer_id) ON DELETE SET NULL
);

CREATE TABLE order_items (
  order_item_id INT AUTO_INCREMENT PRIMARY KEY,
  order_id INT,
  product_id INT,
  quantity INT NOT NULL,
  unit_price DECIMAL(10,2) NOT NULL,
  discount DECIMAL(5,2) DEFAULT 0,
  FOREIGN KEY (order_id) REFERENCES orders(order_id) ON DELETE CASCADE,
  FOREIGN KEY (product_id) REFERENCES products(product_id) ON DELETE CASCADE
);

INSERT INTO customers (first_name, last_name, email, phone)
VALUES
('Anna', 'Kowalska', 'anna.kowalska@example.com', '123456789'),
('Piotr', 'Nowak', 'piotr.nowak@example.com', '234567890'),
('Marta', 'Wiśniewska', 'marta.wisniewska@example.com', '345678901'),
('Tomasz', 'Lewandowski', 'tomasz.lewandowski@example.com', '456789012'),
('Katarzyna', 'Zielińska', 'katarzyna.zielinska@example.com', '567890123'),
('Michał', 'Wójcik', 'michal.wojcik@example.com', '678901234'),
('Joanna', 'Kamińska', 'joanna.kaminska@example.com', '789012345'),
('Łukasz', 'Kaczmarek', 'lukasz.kaczmarek@example.com', '890123456'),
('Ewa', 'Szymańska', 'ewa.szymanska@example.com', '901234567'),
('Paweł', 'Jankowski', 'pawel.jankowski@example.com', '012345678');

INSERT INTO products (name, category, material, size, color, price, stock, rating)
VALUES
('Fedora Classic', 'Fedora', 'Wool', 'M', 'Black', 120.00, 10, 4.5),
('Panama Sun', 'Panama', 'Straw', 'L', 'Beige', 85.50, 15, 4.2),
('Snapback Urban', 'Snapback', 'Cotton', 'One Size', 'Blue', 60.00, 20, 4.0),
('Beanie Warm', 'Beanie', 'Wool', 'S', 'Red', 40.00, 25, 4.1),
('Trilby Modern', 'Trilby', 'Felt', 'M', 'Gray', 110.00, 8, 4.3),
('Cloche Elegant', 'Cloche', 'Wool', 'S', 'Pink', 95.00, 12, 4.4),
('Cap Sport', 'Cap', 'Polyester', 'L', 'Black', 50.00, 30, 4.0),
('Cowboy Classic', 'Cowboy', 'Leather', 'XL', 'Brown', 150.00, 5, 4.7),
('Top Hat Vintage', 'Top Hat', 'Silk', 'M', 'Black', 200.00, 3, 4.8),
('Beret Chic', 'Beret', 'Wool', 'M', 'Red', 70.00, 18, 4.2),
('Fedora Urban', 'Fedora', 'Felt', 'L', 'Gray', 130.00, 7, 4.5),
('Panama Holiday', 'Panama', 'Straw', 'M', 'White', 90.00, 10, 4.1),
('Snapback Street', 'Snapback', 'Cotton', 'One Size', 'Black', 65.00, 22, 4.0),
('Beanie Casual', 'Beanie', 'Acrylic', 'S', 'Green', 35.00, 30, 4.0),
('Trilby Classic', 'Trilby', 'Felt', 'M', 'Brown', 115.00, 6, 4.3),
('Cloche Retro', 'Cloche', 'Wool', 'L', 'Blue', 100.00, 9, 4.4),
('Cap Urban', 'Cap', 'Polyester', 'M', 'Red', 55.00, 25, 4.1),
('Cowboy Modern', 'Cowboy', 'Leather', 'L', 'Black', 160.00, 4, 4.6),
('Top Hat Elegant', 'Top Hat', 'Silk', 'M', 'Gray', 210.00, 2, 4.9),
('Beret Modern', 'Beret', 'Wool', 'L', 'Beige', 75.00, 15, 4.3);

INSERT INTO orders (customer_id, status, total, shipping_address, payment_method)
VALUES
(1, 'new', 180.00, 'ul. Lipowa 10, Warszawa', 'card'),
(2, 'processing', 60.00, 'ul. Długa 5, Kraków', 'paypal'),
(3, 'shipped', 95.00, 'ul. Polna 12, Gdańsk', 'cash_on_delivery'),
(4, 'delivered', 130.00, 'ul. Słoneczna 3, Poznań', 'card'),
(5, 'new', 150.00, 'ul. Wiślana 7, Wrocław', 'paypal');

INSERT INTO order_items (order_id, product_id, quantity, unit_price, discount)
VALUES
(1, 1, 1, 120.00, 0),
(1, 4, 1, 60.00, 0),
(2, 3, 1, 60.00, 0),
(3, 6, 1, 95.00, 0),
(4, 11, 1, 130.00, 0),
(5, 8, 1, 150.00, 0);

SELECT c.first_name, c.last_name, o.order_id, p.name, oi.quantity
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
JOIN order_items oi ON o.order_id = oi.order_id
JOIN products p ON oi.product_id = p.product_id;

SELECT p.name, SUM(oi.quantity) AS total_sold
FROM order_items oi
JOIN products p ON oi.product_id = p.product_id
GROUP BY p.name
ORDER BY total_sold DESC;

INSERT INTO products (name, category, material, size, color, price, stock, rating) VALUES
('Fedora Classic', 'Fedora', 'Wool', 'M', 'Black', 120.00, 10, 4.5),
('Panama Sun', 'Panama', 'Straw', 'L', 'Beige', 85.50, 15, 4.2),
('Snapback Urban', 'Snapback', 'Cotton', 'One Size', 'Blue', 60.00, 20, 4.0),
('Beanie Warm', 'Beanie', 'Wool', 'S', 'Red', 40.00, 25, 4.1),
('Trilby Modern', 'Trilby', 'Felt', 'M', 'Gray', 110.00, 8, 4.3),
('Cloche Elegant', 'Cloche', 'Wool', 'S', 'Pink', 95.00, 12, 4.4),
('Cap Sport', 'Cap', 'Polyester', 'L', 'Black', 50.00, 30, 4.0),
('Cowboy Classic', 'Cowboy', 'Leather', 'XL', 'Brown', 150.00, 5, 4.7),
('Top Hat Vintage', 'Top Hat', 'Silk', 'M', 'Black', 200.00, 3, 4.8),
('Beret Chic', 'Beret', 'Wool', 'M', 'Red', 70.00, 18, 4.2),
('Fedora Urban', 'Fedora', 'Felt', 'L', 'Gray', 130.00, 7, 4.5),
('Panama Holiday', 'Panama', 'Straw', 'M', 'White', 90.00, 10, 4.1),
('Snapback Street', 'Snapback', 'Cotton', 'One Size', 'Black', 65.00, 22, 4.0),
('Beanie Casual', 'Beanie', 'Acrylic', 'S', 'Green', 35.00, 30, 4.0),
('Trilby Classic', 'Trilby', 'Felt', 'M', 'Brown', 115.00, 6, 4.3),
('Cloche Retro', 'Cloche', 'Wool', 'L', 'Blue', 100.00, 9, 4.4),
('Cap Urban', 'Cap', 'Polyester', 'M', 'Red', 55.00, 25, 4.1),
('Cowboy Modern', 'Cowboy', 'Leather', 'L', 'Black', 160.00, 4, 4.6),
('Top Hat Elegant', 'Top Hat', 'Silk', 'M', 'Gray', 210.00, 2, 4.9),
('Beret Modern', 'Beret', 'Wool', 'L', 'Beige', 75.00, 15, 4.3),
('Fedora Luxury', 'Fedora', 'Felt', 'M', 'Blue', 140.00, 6, 4.6),
('Panama Summer', 'Panama', 'Straw', 'L', 'Yellow', 88.00, 12, 4.2),
('Snapback Classic', 'Snapback', 'Cotton', 'One Size', 'Red', 60.00, 18, 4.1),
('Beanie Cozy', 'Beanie', 'Wool', 'M', 'Gray', 45.00, 20, 4.3),
('Trilby Modern XL', 'Trilby', 'Felt', 'XL', 'Black', 120.00, 5, 4.4),
('Cloche Pink', 'Cloche', 'Wool', 'S', 'Pink', 95.00, 10, 4.2),
('Cap Retro', 'Cap', 'Polyester', 'L', 'Green', 50.00, 30, 4.0),
('Cowboy Urban', 'Cowboy', 'Leather', 'M', 'Brown', 155.00, 4, 4.5),
('Top Hat Royal', 'Top Hat', 'Silk', 'L', 'Black', 220.00, 1, 4.9),
('Beret Elegant', 'Beret', 'Wool', 'M', 'Gray', 70.00, 12, 4.3),
('Fedora Street', 'Fedora', 'Felt', 'L', 'Brown', 130.00, 7, 4.4),
('Panama Classic', 'Panama', 'Straw', 'M', 'Beige', 85.00, 10, 4.2),
('Snapback Sport', 'Snapback', 'Cotton', 'One Size', 'Blue', 65.00, 20, 4.1),
('Beanie Modern', 'Beanie', 'Acrylic', 'S', 'Red', 38.00, 25, 4.0),
('Trilby Elegant', 'Trilby', 'Felt', 'M', 'Gray', 115.00, 6, 4.5),
('Cloche Winter', 'Cloche', 'Wool', 'L', 'Blue', 105.00, 9, 4.4),
('Cap Classic', 'Cap', 'Polyester', 'M', 'Black', 55.00, 25, 4.1),
('Cowboy Retro', 'Cowboy', 'Leather', 'L', 'Brown', 150.00, 5, 4.6),
('Top Hat Modern', 'Top Hat', 'Silk', 'M', 'Gray', 210.00, 2, 4.8),
('Beret Street', 'Beret', 'Wool', 'L', 'Beige', 75.00, 15, 4.3),
('Fedora Elegant', 'Fedora', 'Felt', 'M', 'Black', 140.00, 6, 4.6),
('Panama Modern', 'Panama', 'Straw', 'L', 'White', 90.00, 12, 4.2),
('Snapback Urban XL', 'Snapback', 'Cotton', 'One Size', 'Red', 65.00, 18, 4.0),
('Beanie Luxury', 'Beanie', 'Wool', 'S', 'Gray', 45.00, 20, 4.3),
('Trilby Retro', 'Trilby', 'Felt', 'M', 'Brown', 115.00, 6, 4.4),
('Cloche Classic', 'Cloche', 'Wool', 'L', 'Pink', 100.00, 9, 4.2),
('Cap Modern', 'Cap', 'Polyester', 'L', 'Blue', 55.00, 25, 4.1),
('Cowboy Luxury', 'Cowboy', 'Leather', 'XL', 'Black', 160.00, 4, 4.7),
('Top Hat Elegant XL', 'Top Hat', 'Silk', 'M', 'Black', 220.00, 2, 4.9),
('Beret Royal', 'Beret', 'Wool', 'M', 'Red', 75.00, 15, 4.3);

INSERT INTO orders (customer_id, status, total, shipping_address, payment_method) VALUES
(1,'new',120.00,'ul. Lipowa 10, Warszawa','card'),
(2,'processing',60.00,'ul. Długa 5, Kraków','paypal'),
(3,'shipped',95.00,'ul. Polna 12, Gdańsk','cash_on_delivery'),
(4,'delivered',130.00,'ul. Słoneczna 3, Poznań','card'),
(5,'new',150.00,'ul. Wiślana 7, Wrocław','paypal'),
(6,'new',45.00,'ul. Kwiatowa 2, Łódź','card'),
(7,'processing',200.00,'ul. Słoneczna 9, Gdańsk','card'),
(8,'shipped',75.00,'ul. Leśna 5, Warszawa','paypal'),
(9,'delivered',55.00,'ul. Krótka 1, Poznań','cash_on_delivery'),
(10,'new',160.00,'ul. Długa 20, Wrocław','card'),
(1,'new',130.00,'ul. Lipowa 10, Warszawa','card'),
(2,'processing',95.00,'ul. Długa 5, Kraków','paypal'),
(3,'shipped',85.00,'ul. Polna 12, Gdańsk','cash_on_delivery'),
(4,'delivered',115.00,'ul. Słoneczna 3, Poznań','card'),
(5,'new',140.00,'ul. Wiślana 7, Wrocław','paypal'),
(6,'new',50.00,'ul. Kwiatowa 2, Łódź','card'),
(7,'processing',180.00,'ul. Słoneczna 9, Gdańsk','card'),
(8,'shipped',65.00,'ul. Leśna 5, Warszawa','paypal'),
(9,'delivered',55.00,'ul. Krótka 1, Poznań','cash_on_delivery'),
(10,'new',155.00,'ul. Długa 20, Wrocław','card'),
(1,'new',120.00,'ul. Lipowa 10, Warszawa','card'),
(2,'processing',75.00,'ul. Długa 5, Kraków','paypal'),
(3,'shipped',90.00,'ul. Polna 12, Gdańsk','cash_on_delivery'),
(4,'delivered',130.00,'ul. Słoneczna 3, Poznań','card'),
(5,'new',145.00,'ul. Wiślana 7, Wrocław','paypal'),
(6,'new',60.00,'ul. Kwiatowa 2, Łódź','card'),
(7,'processing',200.00,'ul. Słoneczna 9, Gdańsk','card'),
(8,'shipped',80.00,'ul. Leśna 5, Warszawa','paypal'),
(9,'delivered',55.00,'ul. Krótka 1, Poznań','cash_on_delivery'),
(10,'new',165.00,'ul. Długa 20, Wrocław','card'),
-- kontynuuj analogicznie do 100 zamówień
(1,'new',125.00,'ul. Lipowa 10, Warszawa','card');

INSERT INTO order_items (order_id, product_id, quantity, unit_price, discount) VALUES
(1,1,1,120.00,0),
(1,4,1,0,0),
(2,3,1,60.00,0),
(3,6,1,95.00,0),
(4,11,1,130.00,0),
(5,8,1,150.00,0),
(6,14,1,45.00,0),
(7,9,1,200.00,0),
(8,17,1,75.00,0),
(9,20,1,55.00,0),
(10,8,1,160.00,0),
(11,1,1,120.00,0),
(12,3,1,95.00,0),
(13,6,1,85.00,0),
(14,11,1,115.00,0),
(15,8,1,140.00,0),
(16,14,1,50.00,0),
(17,9,1,180.00,0),
(18,17,1,65.00,0),
(19,20,1,55.00,0),
(20,8,1,155.00,0);

select * from orders limit 10;

SELECT 
    o.order_id,
    CONCAT(c.first_name, ' ', c.last_name) AS customer_name,
    p.name AS product_name,
    oi.quantity,
    oi.unit_price,
    oi.discount,
    (oi.unit_price * oi.quantity - oi.discount) AS total_item
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
JOIN order_items oi ON o.order_id = oi.order_id
JOIN products p ON oi.product_id = p.product_id
ORDER BY o.order_id;

SELECT 
    p.name AS product_name,
    SUM(oi.quantity) AS total_sold,
    SUM(oi.unit_price * oi.quantity - oi.discount) AS revenue
FROM order_items oi
JOIN products p ON oi.product_id = p.product_id
GROUP BY p.name
ORDER BY total_sold DESC
LIMIT 10;

SELECT 
    CONCAT(c.first_name, ' ', c.last_name) AS customer_name,
    COUNT(o.order_id) AS total_orders,
    SUM(oi.unit_price * oi.quantity - oi.discount) AS total_spent
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
JOIN order_items oi ON o.order_id = oi.order_id
GROUP BY c.customer_id
ORDER BY total_spent DESC
LIMIT 10;

SELECT 
    AVG(order_total) AS avg_order_value
FROM (
    SELECT 
        o.order_id,
        SUM(oi.unit_price * oi.quantity - oi.discount) AS order_total
    FROM orders o
    JOIN order_items oi ON o.order_id = oi.order_id
    GROUP BY o.order_id
) AS order_summary;

SELECT 
    name,
    stock
FROM products
WHERE stock <= 5
ORDER BY stock ASC;
  
  
  
  