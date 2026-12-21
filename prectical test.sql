-- CREATE DATABASE ecommerce_management;

-- USE ecommerce_management;

-- CREATE TABLE Categories (
--     category_id INT AUTO_INCREMENT PRIMARY KEY,
--     category_name VARCHAR(100) NOT NULL UNIQUE
-- );

-- CREATE TABLE Products (
--     product_id INT AUTO_INCREMENT PRIMARY KEY,
--     name VARCHAR(150) NOT NULL,
--     category_id INT,
--     price DECIMAL(10,2) NOT NULL,
--     stock_quantity INT DEFAULT 0,
--     added_date DATE DEFAULT (CURRENT_DATE),

--     FOREIGN KEY (category_id)
--     REFERENCES Categories(category_id),

--     CHECK (price >= 0),
--     CHECK (stock_quantity >= 0)
-- );

-- CREATE TABLE Customers (
--     customer_id INT AUTO_INCREMENT PRIMARY KEY,
--     name VARCHAR(150) NOT NULL,
--     email VARCHAR(150),
--     phone_number VARCHAR(20),
--     address VARCHAR(255),
--     registration_date DATE DEFAULT (CURRENT_DATE)
-- );

-- CREATE TABLE Orders (
--     order_id INT AUTO_INCREMENT PRIMARY KEY,
--     customer_id INT NOT NULL,
--     order_date DATE DEFAULT (CURRENT_DATE),
--     total_amount DECIMAL(12,2) NOT NULL,
--     status ENUM(
--         'Pending',
--         'Shipped',
--         'Delivered',
--         'Cancelled'
--     ) DEFAULT 'Pending',

--     FOREIGN KEY (customer_id)
--     REFERENCES Customers(customer_id)
-- );

-- CREATE TABLE Order_Items (
--     order_item_id INT AUTO_INCREMENT PRIMARY KEY,
--     order_id INT NOT NULL,
--     product_id INT NOT NULL,
--     quantity INT NOT NULL,
--     subtotal DECIMAL(12,2) NOT NULL,

--     FOREIGN KEY (order_id)
--     REFERENCES Orders(order_id)
--     ON DELETE CASCADE,

--     FOREIGN KEY (product_id)
--     REFERENCES Products(product_id),

--     CHECK (quantity > 0),
--     CHECK (subtotal >= 0)
-- );

-- CREATE TABLE Payments (
--     payment_id INT AUTO_INCREMENT PRIMARY KEY,
--     order_id INT NOT NULL,
--     payment_date DATE,
--     payment_method ENUM(
--         'Credit Card',
--         'PayPal',
--         'UPI'
--     ),
--     payment_status ENUM(
--         'Paid',
--         'Pending',
--         'Failed'
--     ) DEFAULT 'Pending',

--     FOREIGN KEY (order_id)
--     REFERENCES Orders(order_id)
--     ON DELETE CASCADE
-- );

-- CREATE TABLE Shipping (
--     shipping_id INT AUTO_INCREMENT PRIMARY KEY,
--     order_id INT NOT NULL UNIQUE,
--     shipping_date DATE,
--     delivery_date DATE,
--     shipping_status ENUM(
--         'Dispatched',
--         'In Transit',
--         'Delivered'
--     ) DEFAULT 'Dispatched',

--     FOREIGN KEY (order_id)
--     REFERENCES Orders(order_id)
--     ON DELETE CASCADE
-- );

-- INSERT INTO Categories (category_name)
-- VALUES
-- ('Electronics'),
-- ('Clothing'),
-- ('Books'),
-- ('Furniture'),
-- ('Accessories');

-- INSERT INTO Products
-- (name, category_id, price, stock_quantity, added_date)
-- VALUES
-- ('Laptop', 1, 55000, 20, '2024-01-10'),
-- ('Mobile Phone', 1, 25000, 30, '2024-02-15'),
-- ('T-Shirt', 2, 800, 100, '2024-03-10'),
-- ('Python Book', 3, 600, 200, '2024-04-05'),
-- ('Office Chair', 4, 4500, 40, '2024-05-12'),
-- ('Headphones', 1, 2000, 50, '2024-06-20'),
-- ('Smart Watch', 1, 5000, 35, '2024-07-15');

-- INSERT INTO Customers
-- (name, email, phone_number, address, registration_date)
-- VALUES
-- ('Rahul Sharma', 'rahul@gmail.com', '9876543210',
--  'Mumbai', '2021-05-10'),

-- ('Priya Patel', 'priya@gmail.com', '9876543211',
--  'Ahmedabad', '2023-02-15'),

-- ('Amit Shah', 'amit@gmail.com', '9876543212',
--  'Surat', '2022-08-20'),

-- ('Neha Verma', NULL, '9876543213',
--  'Delhi', '2024-01-12'),

-- ('Rohan Mehta', 'rohan@gmail.com', '9876543214',
--  'Pune', '2023-06-25');

-- INSERT INTO Orders
-- (customer_id, order_date, total_amount, status)
-- VALUES
-- (1, '2024-01-15', 55000, 'Delivered'),
-- (2, '2024-03-20', 25800, 'Shipped'),
-- (1, '2024-05-10', 3000, 'Pending'),
-- (3, '2024-07-12', 4500, 'Delivered'),
-- (4, '2024-09-18', 5000, 'Cancelled'),
-- (2, '2024-11-05', 600, 'Delivered'),
-- (5, '2025-01-10', 25000, 'Pending');

-- INSERT INTO Order_Items
-- (order_id, product_id, quantity, subtotal)
-- VALUES
-- (1, 1, 1, 55000),
-- (2, 2, 1, 25000),
-- (2, 3, 1, 800),
-- (3, 6, 1, 2000),
-- (3, 3, 1, 1000),
-- (4, 5, 1, 4500),
-- (5, 7, 1, 5000),
-- (6, 4, 1, 600),
-- (7, 2, 1, 25000);

-- INSERT INTO Payments
-- (order_id, payment_date, payment_method, payment_status)
-- VALUES
-- (1, '2024-01-15', 'UPI', 'Paid'),
-- (2, '2024-03-20', 'Credit Card', 'Paid'),
-- (3, '2024-05-10', 'PayPal', 'Pending'),
-- (4, '2024-07-12', 'UPI', 'Paid'),
-- (5, '2024-09-18', 'Credit Card', 'Failed'),
-- (6, '2024-11-05', 'UPI', 'Paid'),
-- (7, '2025-01-10', 'PayPal', 'Pending');

-- INSERT INTO Shipping
-- (order_id, shipping_date, delivery_date, shipping_status)
-- VALUES
-- (1, '2024-01-16', '2024-01-20', 'Delivered'),
-- (2, '2024-03-21', NULL, 'In Transit'),
-- (4, '2024-07-13', '2024-07-18', 'Delivered'),
-- (6, '2024-11-06', '2024-11-10', 'Delivered');

-- INSERT INTO Products
-- (name, category_id, price, stock_quantity)
-- VALUES
-- ('Gaming Mouse', 1, 1500, 25);

-- INSERT INTO Customers
-- (name, email, phone_number, address)
-- VALUES
-- ('Karan Patel', 'karan@gmail.com',
--  '9876500000', 'Vadodara');

-- INSERT INTO Orders
-- (customer_id, order_date, total_amount, status)
-- VALUES
-- (1, CURRENT_DATE, 1500, 'Pending');

-- UPDATE Products
-- SET price = 1800
-- WHERE product_id = 7;

-- UPDATE Customers
-- SET address = 'Surat'
-- WHERE customer_id = 1;

-- UPDATE Products p
-- JOIN (
--     SELECT product_id, SUM(quantity) AS total_quantity
--     FROM Order_Items
--     WHERE order_id = 1
--     GROUP BY product_id
-- ) oi ON p.product_id = oi.product_id
-- SET p.stock_quantity =
--     p.stock_quantity - oi.total_quantity
-- WHERE p.stock_quantity >= oi.total_quantity;

-- DELETE FROM Orders
-- WHERE status = 'Cancelled'
-- AND order_date < DATE_SUB(CURRENT_DATE, INTERVAL 30 DAY);

-- SELECT *
-- FROM Orders
-- WHERE order_date >= DATE_SUB(CURRENT_DATE, INTERVAL 6 MONTH);

-- SELECT *
-- FROM Products
-- ORDER BY price DESC
-- LIMIT 5;

-- SELECT
--     c.customer_id,
--     c.name,
--     COUNT(o.order_id) AS total_orders
-- FROM Customers c
-- JOIN Orders o
-- ON c.customer_id = o.customer_id
-- GROUP BY c.customer_id, c.name
-- HAVING COUNT(o.order_id) > 3;

-- SELECT o.*, p.payment_status
-- FROM Orders o
-- JOIN Payments p
-- ON o.order_id = p.order_id
-- WHERE o.status = 'Pending'
-- AND p.payment_status = 'Paid';

-- SELECT *
-- FROM Products
-- WHERE NOT stock_quantity = 0;

-- SELECT *
-- FROM Customers
-- WHERE registration_date >= '2023-01-01'

-- OR customer_id IN (
--     SELECT customer_id
--     FROM Orders
--     GROUP BY customer_id
--     HAVING SUM(total_amount) > 10000
-- );

-- SELECT *
-- FROM Products
-- ORDER BY price DESC;

-- SELECT
--     c.customer_id,
--     c.name,
--     COUNT(o.order_id) AS total_orders
-- FROM Customers c
-- LEFT JOIN Orders o
-- ON c.customer_id = o.customer_id
-- GROUP BY c.customer_id, c.name;

-- SELECT
--     c.category_name,
--     SUM(oi.subtotal) AS total_revenue
-- FROM Categories c
-- JOIN Products p
-- ON c.category_id = p.category_id
-- JOIN Order_Items oi
-- ON p.product_id = oi.product_id
-- JOIN Orders o
-- ON oi.order_id = o.order_id
-- WHERE o.status != 'Cancelled'
-- GROUP BY c.category_id, c.category_name;

-- SELECT
--     SUM(total_amount) AS total_revenue
-- FROM Orders
-- WHERE status != 'Cancelled';

-- SELECT
--     p.product_id,
--     p.name,
--     SUM(oi.quantity) AS total_sold
-- FROM Products p
-- JOIN Order_Items oi
-- ON p.product_id = oi.product_id
-- JOIN Orders o
-- ON oi.order_id = o.order_id
-- WHERE o.status != 'Cancelled'
-- GROUP BY p.product_id, p.name
-- ORDER BY total_sold DESC
-- LIMIT 1;

-- SELECT
--     AVG(total_amount) AS average_order_value
-- FROM Orders
-- WHERE status != 'Cancelled';

-- SELECT
--     COUNT(*) AS total_orders,
--     SUM(total_amount) AS total_amount,
--     AVG(total_amount) AS average_amount,
--     MAX(total_amount) AS highest_order,
--     MIN(total_amount) AS lowest_order
-- FROM Orders;

-- SELECT
--     p.product_id,
--     p.name,
--     c.category_name
-- FROM Products p
-- JOIN Categories c
-- ON p.category_id = c.category_id;

-- SELECT
--     o.order_id,
--     c.customer_id,
--     c.name,
--     o.total_amount
-- FROM Orders o
-- JOIN Customers c
-- ON o.customer_id = c.customer_id;

-- SELECT
--     o.order_id,
--     o.total_amount,
--     p.payment_method,
--     p.payment_status
-- FROM Orders o
-- JOIN Payments p
-- ON o.order_id = p.order_id;

-- SELECT
--     p.product_id,
--     p.name,
--     c.category_name,
--     p.price
-- FROM Products p
-- INNER JOIN Categories c
-- ON p.category_id = c.category_id;

-- SELECT
--     o.order_id,
--     c.name,
--     c.email,
--     o.order_date,
--     o.total_amount
-- FROM Customers c
-- LEFT JOIN Orders o
-- ON c.customer_id = o.customer_id;

-- SELECT
--     o.order_id,
--     o.order_date,
--     s.shipping_id,
--     s.shipping_status
-- FROM Shipping s
-- RIGHT JOIN Orders o
-- ON s.order_id = o.order_id
-- WHERE s.shipping_id IS NULL;

-- WITH AllCustomerOrders AS (
--     SELECT
--         c.customer_id,
--         c.name,
--         o.order_id
--     FROM Customers c
--     LEFT JOIN Orders o
--     ON c.customer_id = o.customer_id

--     UNION ALL

--     SELECT
--         c.customer_id,
--         c.name,
--         o.order_id
--     FROM Customers c
--     RIGHT JOIN Orders o
--     ON c.customer_id = o.customer_id
--     WHERE c.customer_id IS NULL
-- )
-- SELECT *
-- FROM AllCustomerOrders
-- WHERE order_id IS NULL;

-- SELECT *
-- FROM Orders
-- WHERE customer_id IN (
--     SELECT customer_id
--     FROM Customers
--     WHERE registration_date >= '2023-01-01'
-- );

-- SELECT
--     c.customer_id,
--     c.name,
--     SUM(o.total_amount) AS total_spending
-- FROM Customers c
-- JOIN Orders o
-- ON c.customer_id = o.customer_id
-- WHERE o.status != 'Cancelled'
-- GROUP BY c.customer_id, c.name
-- HAVING SUM(o.total_amount) = (
--     SELECT MAX(customer_total)
--     FROM (
--         SELECT SUM(total_amount) AS customer_total
--         FROM Orders
--         WHERE status != 'Cancelled'
--         GROUP BY customer_id
--     ) AS spending
-- );

-- SELECT *
-- FROM Products
-- WHERE product_id NOT IN (
--     SELECT product_id
--     FROM Order_Items
-- );

-- SELECT
--     order_id,
--     MONTH(order_date) AS order_month,
--     MONTHNAME(order_date) AS month_name
-- FROM Orders;

-- SELECT
--     YEAR(order_date) AS order_year,
--     MONTHNAME(order_date) AS month_name,
--     COUNT(*) AS total_orders
-- FROM Orders
-- GROUP BY YEAR(order_date), MONTH(order_date),
--          MONTHNAME(order_date)
-- ORDER BY order_year, MONTH(order_date);

-- SELECT
--     order_id,
--     shipping_date,
--     delivery_date,
--     DATEDIFF(delivery_date, shipping_date)
--     AS delivery_days
-- FROM Shipping
-- WHERE shipping_date IS NOT NULL
-- AND delivery_date IS NOT NULL;

-- SELECT
--     order_id,
--     DATE_FORMAT(order_date, '%d-%m-%Y')
--     AS formatted_order_date
-- FROM Orders;

-- SELECT
--     CURDATE() AS current_date,
--     NOW() AS current_datetime;

-- SELECT
--     product_id,
--     UPPER(name) AS uppercase_product_name
-- FROM Products;

-- UPDATE Customers
-- SET name = TRIM(name);

-- UPDATE Customers
-- SET email = 'Not Provided'
-- WHERE email IS NULL OR TRIM(email) = '';

-- SELECT
--     customer_id,
--     UPPER(TRIM(name)) AS customer_name
-- FROM Customers;

-- SELECT
--     customer_id,
--     LOWER(email) AS customer_email
-- FROM Customers;

-- SELECT
--     customer_id,
--     name,
--     total_spending,
--     RANK() OVER (
--         ORDER BY total_spending DESC
--     ) AS customer_rank
-- FROM (
--     SELECT
--         c.customer_id,
--         c.name,
--         SUM(o.total_amount) AS total_spending
--     FROM Customers c
--     JOIN Orders o
--     ON c.customer_id = o.customer_id
--     WHERE o.status != 'Cancelled'
--     GROUP BY c.customer_id, c.name
-- ) AS customer_spending;

-- WITH MonthlyRevenue AS (
--     SELECT
--         DATE_FORMAT(order_date, '%Y-%m') AS order_month,
--         SUM(total_amount) AS monthly_revenue
--     FROM Orders
--     WHERE status != 'Cancelled'
--     GROUP BY DATE_FORMAT(order_date, '%Y-%m')
-- )
-- SELECT
--     order_month,
--     monthly_revenue,
--     SUM(monthly_revenue) OVER (
--         ORDER BY order_month
--         ROWS BETWEEN UNBOUNDED PRECEDING
--         AND CURRENT ROW
--     ) AS cumulative_revenue
-- FROM MonthlyRevenue;

-- SELECT
--     order_id,
--     customer_id,
--     order_date,
--     total_amount,
--     COUNT(*) OVER (
--         ORDER BY order_date, order_id
--         ROWS BETWEEN UNBOUNDED PRECEDING
--         AND CURRENT ROW
--     ) AS running_total_orders
-- FROM Orders;

-- SELECT
--     c.customer_id,
--     c.name,
--     COALESCE(SUM(
--         CASE
--             WHEN o.status != 'Cancelled'
--             THEN o.total_amount
--             ELSE 0
--         END
--     ), 0) AS total_spending,

--     CASE
--         WHEN COALESCE(SUM(
--             CASE
--                 WHEN o.status != 'Cancelled'
--                 THEN o.total_amount
--                 ELSE 0
--             END
--         ), 0) > 50000
--         THEN 'Gold'

--         WHEN COALESCE(SUM(
--             CASE
--                 WHEN o.status != 'Cancelled'
--                 THEN o.total_amount
--                 ELSE 0
--             END
--         ), 0) BETWEEN 20000 AND 50000
--         THEN 'Silver'

--         ELSE 'Bronze'
--     END AS Loyalty_Status

-- FROM Customers c
-- LEFT JOIN Orders o
-- ON c.customer_id = o.customer_id
-- GROUP BY c.customer_id, c.name;

-- SELECT
--     p.product_id,
--     p.name,
--     COALESCE(SUM(
--         CASE
--             WHEN o.status != 'Cancelled'
--             THEN oi.quantity
--             ELSE 0
--         END
--     ), 0) AS total_sold,

--     CASE
--         WHEN COALESCE(SUM(
--             CASE
--                 WHEN o.status != 'Cancelled'
--                 THEN oi.quantity
--                 ELSE 0
--             END
--         ), 0) > 500
--         THEN 'Best Seller'

--         WHEN COALESCE(SUM(
--             CASE
--                 WHEN o.status != 'Cancelled'
--                 THEN oi.quantity
--                 ELSE 0
--             END
--         ), 0) BETWEEN 200 AND 500
--         THEN 'Popular'

--         ELSE 'Regular'
--     END AS Product_Category

-- FROM Products p
-- LEFT JOIN Order_Items oi
-- ON p.product_id = oi.product_id
-- LEFT JOIN Orders o
-- ON oi.order_id = o.order_id
-- GROUP BY p.product_id, p.name;

-- SELECT COUNT(*) AS total_customers
-- FROM Customers;

-- SELECT COUNT(*) AS total_products
-- FROM Products;

-- SELECT
--     status,
--     COUNT(*) AS total_orders
-- FROM Orders
-- GROUP BY status;

-- SELECT
--     payment_status,
--     COUNT(*) AS total_payments
-- FROM Payments
-- GROUP BY payment_status;

-- SELECT
--     shipping_status,
--     COUNT(*) AS total_shipments
-- FROM Shipping
-- GROUP BY shipping_status;

-- SELECT
--     c.customer_id,
--     c.name,
--     COUNT(o.order_id) AS total_orders,
--     COALESCE(SUM(
--         CASE
--             WHEN o.status != 'Cancelled'
--             THEN o.total_amount
--             ELSE 0
--         END
--     ), 0) AS total_spending
-- FROM Customers c
-- LEFT JOIN Orders o
-- ON c.customer_id = o.customer_id
-- GROUP BY c.customer_id, c.name
-- ORDER BY total_spending DESC;

-- SELECT *
-- FROM Products
-- WHERE stock_quantity < 10
-- ORDER BY stock_quantity ASC;

-- SELECT
--     p.payment_method,
--     SUM(o.total_amount) AS total_sales
-- FROM Payments p
-- JOIN Orders o
-- ON p.order_id = o.order_id
-- WHERE p.payment_status = 'Paid'
-- GROUP BY p.payment_method;

-- SHOW TABLES;

-- DESCRIBE Products;
-- DESCRIBE Categories;
-- DESCRIBE Customers;
-- DESCRIBE Orders;
-- DESCRIBE Order_Items;
-- DESCRIBE Payments;
-- DESCRIBE Shipping;



SELECT * FROM Categories;
SELECT * FROM Products;
SELECT * FROM Customers;
SELECT * FROM Orders;
SELECT * FROM Order_Items;
SELECT * FROM Payments;
SELECT * FROM Shipping;