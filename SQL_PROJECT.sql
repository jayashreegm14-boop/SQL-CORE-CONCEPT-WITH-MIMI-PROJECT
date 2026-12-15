CREATE DATABASE shopeasy;
USE shopeasy;
CREATE TABLE customers (
    customer_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    phone VARCHAR(15),
    password_hash VARCHAR(255) NOT NULL,
    city VARCHAR(50),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE categories (
    category_id INT AUTO_INCREMENT PRIMARY KEY,
    category_name VARCHAR(100) UNIQUE NOT NULL
);
CREATE TABLE products (
    product_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    description TEXT,
    price DECIMAL(10,2) NOT NULL CHECK(price >= 0),
    stock_qty INT DEFAULT 0 CHECK(stock_qty >= 0),
    category_id INT,

    FOREIGN KEY(category_id)
    REFERENCES categories(category_id)
);
CREATE TABLE orders (
    order_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_id INT NOT NULL,
    order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(20) DEFAULT 'Pending',
    total_amount DECIMAL(10,2) DEFAULT 0,

    FOREIGN KEY(customer_id)
    REFERENCES customers(customer_id),

    CHECK(status IN
    ('Pending','Shipped','Delivered','Cancelled'))
);
CREATE TABLE order_items (
    order_item_id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity INT NOT NULL CHECK(quantity > 0),
    unit_price DECIMAL(10,2) NOT NULL,

    FOREIGN KEY(order_id)
    REFERENCES orders(order_id)
    ON DELETE CASCADE,

    FOREIGN KEY(product_id)
    REFERENCES products(product_id)
);
CREATE TABLE payments (
    payment_id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT NOT NULL,
    payment_method VARCHAR(30) NOT NULL,
    payment_status VARCHAR(20) DEFAULT 'Pending',
    paid_at TIMESTAMP NULL,

    FOREIGN KEY(order_id)
    REFERENCES orders(order_id),

    CHECK(payment_method IN
    ('UPI','Card','Net Banking','Cash')),

    CHECK(payment_status IN
    ('Pending','Success','Failed','Refunded'))
);
CREATE TABLE reviews (
    review_id INT AUTO_INCREMENT PRIMARY KEY,
    product_id INT NOT NULL,
    customer_id INT NOT NULL,
    rating INT NOT NULL CHECK(rating BETWEEN 1 AND 5),
    comment TEXT,

    FOREIGN KEY(product_id)
    REFERENCES products(product_id),

    FOREIGN KEY(customer_id)
    REFERENCES customers(customer_id),

    UNIQUE(product_id, customer_id)
);
SHOW TABLES;
INSERT INTO categories (category_name)
VALUES
('Electronics'),
('Clothing'),
('Books'),
('Furniture'),
('Grocery');
SELECT * FROM categories;
INSERT INTO products
(name, description, price, stock_qty, category_id)
VALUES
('Laptop', 'HP Laptop', 55000, 10, 1),
('Mobile', 'Samsung Mobile', 25000, 15, 1),
('Headphones', 'Wireless Headphones', 1500, 20, 1),
('Keyboard', 'Mechanical Keyboard', 2000, 12, 1),

('T-Shirt', 'Cotton T-Shirt', 500, 30, 2),
('Jeans', 'Blue Denim Jeans', 1200, 20, 2),
('Shirt', 'Formal Shirt', 900, 15, 2),
('Jacket', 'Winter Jacket', 2500, 8, 2),

('Python Book', 'Python Programming', 600, 25, 3),
('SQL Book', 'SQL Learning Guide', 450, 20, 3),
('Java Book', 'Java Programming', 700, 15, 3),
('Data Science', 'Data Science Guide', 850, 10, 3),

('Chair', 'Office Chair', 3000, 10, 4),
('Table', 'Study Table', 5000, 8, 4),
('Sofa', 'Three Seater Sofa', 18000, 5, 4),
('Cupboard', 'Wooden Cupboard', 12000, 6, 4),

('Rice', 'Basmati Rice', 80, 50, 5),
('Sugar', 'White Sugar', 45, 40, 5),
('Oil', 'Cooking Oil', 150, 30, 5),
('Wheat', 'Wheat Flour', 60, 35, 5);
SELECT * FROM products;
INSERT INTO customers
(name, email, phone, password_hash, city)
VALUES
('Arun', 'arun@gmail.com', '9876500001', 'hash001', 'Chennai'),
('Priya', 'priya@gmail.com', '9876500002', 'hash002', 'Bangalore'),
('Kumar', 'kumar@gmail.com', '9876500003', 'hash003', 'Chennai'),
('Divya', 'divya@gmail.com', '9876500004', 'hash004', 'Coimbatore'),
('Ravi', 'ravi@gmail.com', '9876500005', 'hash005', 'Madurai'),
('Sneha', 'sneha@gmail.com', '9876500006', 'hash006', 'Bangalore'),
('Manoj', 'manoj@gmail.com', '9876500007', 'hash007', 'Salem'),
('Anu', 'anu@gmail.com', '9876500008', 'hash008', 'Chennai'),
('Vijay', 'vijay@gmail.com', '9876500009', 'hash009', 'Trichy'),
('Meena', 'meena@gmail.com', '9876500010', 'hash010', 'Hosur');
SELECT * FROM customers;
INSERT INTO orders
(customer_id, status, total_amount)
VALUES
(1, 'Delivered', 55000),
(2, 'Delivered', 25000),
(3, 'Shipped', 3000),
(4, 'Pending', 1000),
(5, 'Delivered', 1200),
(6, 'Shipped', 600),
(7, 'Delivered', 900),
(8, 'Pending', 3000),
(9, 'Delivered', 5000),
(1, 'Delivered', 400),
(2, 'Shipped', 90),
(3, 'Pending', 300),
(4, 'Delivered', 2000),
(5, 'Shipped', 700),
(6, 'Pending', 180);
SELECT * FROM orders;
INSERT INTO order_items
(order_id, product_id, quantity, unit_price)
VALUES
(1, 1, 1, 55000),
(2, 2, 1, 25000),
(3, 3, 2, 1500),
(4, 5, 2, 500),
(5, 6, 1, 1200),
(6, 9, 1, 600),
(7, 10, 2, 450),
(8, 13, 1, 3000),
(9, 14, 1, 5000),
(10, 17, 5, 80),
(11, 18, 2, 45),
(12, 19, 2, 150),
(13, 4, 1, 2000),
(14, 11, 1, 700),
(15, 20, 3, 60);
SELECT * FROM order_items;
INSERT INTO payments
(order_id, payment_method, payment_status, paid_at)
VALUES
(1, 'UPI', 'Success', NOW()),
(2, 'Card', 'Success', NOW()),
(3, 'UPI', 'Success', NOW()),
(4, 'Cash', 'Pending', NULL),
(5, 'Card', 'Success', NOW()),
(6, 'UPI', 'Success', NOW()),
(7, 'Net Banking', 'Success', NOW()),
(8, 'UPI', 'Pending', NULL),
(9, 'Card', 'Success', NOW()),
(10, 'Cash', 'Success', NOW()),
(11, 'UPI', 'Success', NOW()),
(12, 'Card', 'Failed', NULL),
(13, 'Net Banking', 'Success', NOW()),
(14, 'UPI', 'Success', NOW()),
(15, 'Cash', 'Pending', NULL);
SELECT * FROM payments;
SELECT COUNT(*) AS total_categories
FROM categories;

SELECT COUNT(*) AS total_products
FROM products;

SELECT COUNT(*) AS total_customers
FROM customers;

SELECT COUNT(*) AS total_orders
FROM orders;

SELECT COUNT(*) AS total_order_items
FROM order_items;

SELECT COUNT(*) AS total_payments
FROM payments;
#
UPDATE products
SET price = price * 1.10
WHERE category_id = 1;

SELECT name, price, category_id
FROM products
WHERE category_id = 1;

DELETE FROM customers
WHERE customer_id = 25
AND NOT EXISTS (
    SELECT 1
    FROM orders
    WHERE orders.customer_id = customers.customer_id
);
SELECT * FROM customers;

ALTER TABLE products
ADD discount_percent DECIMAL(5,2)
DEFAULT 0
CHECK (discount_percent BETWEEN 0 AND 100);

DESC products;

UPDATE products
SET discount_percent = 10
WHERE category_id = 1;

SELECT
    name,
    price,
    discount_percent
FROM products;

SELECT  * FROM products WHERE price BETWEEN 500 AND 5000
ORDER BY price DESC ;

SELECT *
FROM customers
WHERE city = 'Chennai';

SELECT name, email, city
FROM customers
WHERE city = 'Bangalore';

SELECT name, price
FROM products
ORDER BY price DESC
LIMIT 5;

SELECT *
FROM products
WHERE stock_qty < 10;

SELECT COUNT(*) AS total_customers
FROM customers;

SELECT COUNT(*) AS total_products
FROM products;

SELECT
    (SELECT COUNT(*) FROM customers) AS total_customers,
    (SELECT COUNT(*) FROM products) AS total_products;
    
    SELECT
    orders.order_id,
    customers.name,
    orders.order_date,
    orders.total_amount
FROM orders
INNER JOIN customers
ON orders.customer_id = customers.customer_id;

SELECT
    products.product_id,
    products.name AS product_name,
    categories.category_name
FROM products
INNER JOIN categories
ON products.category_id = categories.category_id

SELECT
    categories.category_name,
    SUM(order_items.quantity *
        order_items.unit_price) AS total_sales
FROM categories
INNER JOIN products
ON categories.category_id = products.category_id
INNER JOIN order_items
ON products.product_id = order_items.product_id
GROUP BY categories.category_id,
         categories.category_name;
         
SELECT
    customers.customer_id,
    customers.name,
    COUNT(orders.order_id) AS total_orders
FROM customers
INNER JOIN orders
ON customers.customer_id = orders.customer_id
GROUP BY customers.customer_id, customers.name
HAVING COUNT(orders.order_id) > 2;

SELECT
    MONTH(order_date) AS month_number,
    MONTHNAME(order_date) AS month_name,
    SUM(total_amount) AS monthly_revenue
FROM orders
WHERE YEAR(order_date) = YEAR(CURDATE())
GROUP BY MONTH(order_date),
         MONTHNAME(order_date)
ORDER BY MONTH(order_date);

SELECT
    products.product_id,
    products.name,
    AVG(reviews.rating) AS average_rating
FROM products
LEFT JOIN reviews
ON products.product_id = reviews.product_id
GROUP BY products.product_id, products.name;

SELECT
    products.product_id,
    products.name,
    SUM(order_items.quantity) AS total_quantity_sold
FROM products
INNER JOIN order_items
ON products.product_id = order_items.product_id
GROUP BY products.product_id, products.name
ORDER BY total_quantity_sold DESC,
         products.product_id ASC
LIMIT 3

 
SELECT
    p.product_id,
    p.name,
    p.price
FROM products p
WHERE NOT EXISTS (
    SELECT 1
    FROM order_items oi
    WHERE oi.product_id = p.product_id
);

SELECT
    c.customer_id,
    c.name,
    SUM(o.total_amount) AS total_spent
FROM customers c
JOIN orders o
    ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.name
HAVING SUM(o.total_amount) > (
    SELECT AVG(total_amount)
    FROM orders
);

SELECT
    product_id,
    name,
    price
FROM products
WHERE price = (
    SELECT MAX(price)
    FROM products
    WHERE price < (
        SELECT MAX(price)
        FROM products
    )
);

SELECT
    c.customer_id,
    c.name
FROM customers c
WHERE NOT EXISTS (
    SELECT 1
    FROM categories cat
    WHERE NOT EXISTS (
        SELECT 1
        FROM orders o
        JOIN order_items oi
            ON o.order_id = oi.order_id
        JOIN products p
            ON oi.product_id = p.product_id
        WHERE o.customer_id = c.customer_id
          AND p.category_id = cat.category_id
    )
);

SELECT
    c.customer_id,
    c.name,
    COUNT(DISTINCT p.category_id) AS category_count
FROM customers c
JOIN orders o
    ON c.customer_id = o.customer_id
JOIN order_items oi
    ON o.order_id = oi.order_id
JOIN products p
    ON oi.product_id = p.product_id
GROUP BY c.customer_id, c.name
HAVING COUNT(DISTINCT p.category_id) = (
    SELECT MAX(category_count)
    FROM (
        SELECT
            COUNT(DISTINCT p2.category_id) AS category_count
        FROM orders o2
        JOIN order_items oi2
            ON o2.order_id = oi2.order_id
        JOIN products p2
            ON oi2.product_id = p2.product_id
        GROUP BY o2.customer_id
    ) AS category_totals
);

CREATE VIEW order_summary AS
SELECT
    o.order_id,
    c.name AS customer_name,
    SUM(oi.quantity) AS items_count,
    o.total_amount AS total,
    o.status
FROM orders o
JOIN customers c
    ON o.customer_id = c.customer_id
LEFT JOIN order_items oi
    ON o.order_id = oi.order_id
GROUP BY
    o.order_id,
    c.name,
    o.total_amount,
    o.status;
CREATE INDEX idx_product_name
ON products(name);

CREATE INDEX idx_order_customer
ON orders(customer_id);
    
SHOW INDEX FROM products;

SHOW INDEX FROM orders;
EXPLAIN
SELECT *
FROM products
WHERE name = 'Laptop';

DELIMITER //

CREATE PROCEDURE place_order(
    IN p_customer_id INT,
    IN p_product_id INT,
    IN p_qty INT
)
BEGIN
    DECLARE v_stock INT;
    DECLARE v_price DECIMAL(10,2);
    DECLARE v_order_id INT;

    -- Validate quantity
    IF p_qty <= 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Quantity must be greater than zero';
    END IF;

    -- Check product stock and price
    SELECT stock_qty, price
    INTO v_stock, v_price
    FROM products
    WHERE product_id = p_product_id
    FOR UPDATE;

    -- Check stock availability
    IF v_stock < p_qty THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Insufficient stock';
    END IF;

    -- Create order
    INSERT INTO orders(customer_id, total_amount)
    VALUES(p_customer_id, 0);

    SET v_order_id = LAST_INSERT_ID();

    -- Insert order item
    INSERT INTO order_items(
        order_id,
        product_id,
        quantity,
        unit_price
    )
    VALUES(
        v_order_id,
        p_product_id,
        p_qty,
        v_price
    );

    -- Calculate total amount
    UPDATE orders
    SET total_amount = v_price * p_qty
    WHERE order_id = v_order_id;

END //

DELIMITER ;
SELECT * FROM orders;

SELECT * FROM order_items;

SELECT * FROM products;

CREATE TABLE price_history (
    history_id INT AUTO_INCREMENT PRIMARY KEY,
    product_id INT,
    old_price DECIMAL(10,2),
    new_price DECIMAL(10,2),
    changed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

DELIMITER //

CREATE TRIGGER log_price_change
AFTER UPDATE ON products
FOR EACH ROW
BEGIN

    IF OLD.price <> NEW.price THEN

        INSERT INTO price_history(
            product_id,
            old_price,
            new_price
        )
        VALUES(
            OLD.product_id,
            OLD.price,
            NEW.price
        );

    END IF;

END //

DELIMITER ;

UPDATE products
SET price = 55000
WHERE product_id = 1;

SELECT * FROM price_history;

DELIMITER //

CREATE FUNCTION get_customer_total(
    p_customer_id INT
)
RETURNS DECIMAL(10,2)
READS SQL DATA
BEGIN

    DECLARE total_spending DECIMAL(10,2);

    SELECT COALESCE(SUM(total_amount), 0)
    INTO total_spending
    FROM orders
    WHERE customer_id = p_customer_id
      AND status <> 'Cancelled';
      
      

    RETURN total_spending;

END //

DELIMITER ;

 SELECT get_customer_total(1) AS total_spending;
 
 START TRANSACTION;

-- Create order
INSERT INTO orders(
    customer_id,
    total_amount
)
VALUES(1, 0);

SET @order_id = LAST_INSERT_ID();

-- Insert product into order
INSERT INTO order_items(
    order_id,
    product_id,
    quantity,
    unit_price
)
SELECT
    @order_id,
    product_id,
    2,
    price
FROM products
WHERE product_id = 1;

-- Update order total
UPDATE orders
SET total_amount = (
    SELECT SUM(quantity * unit_price)
    FROM order_items
    WHERE order_id = @order_id
)
WHERE order_id = @order_id;

-- Insert successful payment
INSERT INTO payments(
    order_id,
    payment_method,
    payment_status,
    paid_at
)
VALUES(
    @order_id,
    'UPI',
    'Success',
    CURRENT_TIMESTAMP
);

-- Save all changes
COMMIT;

START TRANSACTION;

INSERT INTO orders(customer_id, total_amount)
VALUES(1, 0);

SET @order_id = LAST_INSERT_ID();

INSERT INTO order_items(
    order_id,
    product_id,
    quantity,
    unit_price
)
SELECT
    @order_id,
    product_id,
    2,
    price
FROM products
WHERE product_id = 1;

UPDATE orders
SET total_amount = (
    SELECT SUM(quantity * unit_price)
    FROM order_items
    WHERE order_id = @order_id
)
WHERE order_id = @order_id;

-- Payment failed
INSERT INTO payments(
    order_id,
    payment_method,
    payment_status
)
VALUES(
    @order_id,
    'UPI',
    'Failed'
);

-- Cancel the entire transaction
ROLLBACK;

CREATE USER 'shop_admin'@'localhost'
IDENTIFIED BY 'Admin@12345';

GRANT ALL PRIVILEGES
ON shopeasy.*
TO 'shop_admin'@'localhost';

CREATE USER 'shop_app'@'localhost'
IDENTIFIED BY 'App@12345';

GRANT SELECT, INSERT, UPDATE
ON shopeasy.customers
TO 'shop_app'@'localhost';

GRANT SELECT, INSERT, UPDATE
ON shopeasy.categories
TO 'shop_app'@'localhost';

GRANT SELECT, INSERT, UPDATE
ON shopeasy.products
TO 'shop_app'@'localhost';

GRANT SELECT, INSERT, UPDATE
ON shopeasy.orders
TO 'shop_app'@'localhost';

GRANT SELECT, INSERT, UPDATE
ON shopeasy.order_items
TO 'shop_app'@'localhost';

GRANT SELECT, INSERT, UPDATE
ON shopeasy.payments
TO 'shop_app'@'localhost';

GRANT SELECT, INSERT, UPDATE
ON shopeasy.reviews
TO 'shop_app'@'localhost';

SHOW GRANTS FOR 'shop_admin'@'localhost';

SHOW GRANTS FOR 'shop_app'@'localhost';

REVOKE UPDATE
ON shopeasy.products
FROM 'shop_app'@'localhost';

DROP USER 'shop_app'@'localhost';

