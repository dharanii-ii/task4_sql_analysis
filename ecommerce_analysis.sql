-- Task 4: SQL for Data Analysis
-- Database: SQLite ecommerce sample database
-- How to run:
--   sqlite3 ecommerce.db < ecommerce_analysis.sql

PRAGMA foreign_keys = ON;

DROP VIEW IF EXISTS customer_lifetime_value;
DROP VIEW IF EXISTS product_sales_summary;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customers;

CREATE TABLE customers (
    customer_id INTEGER PRIMARY KEY,
    customer_name TEXT NOT NULL,
    city TEXT,
    state TEXT,
    signup_date TEXT NOT NULL
);

CREATE TABLE products (
    product_id INTEGER PRIMARY KEY,
    product_name TEXT NOT NULL,
    category TEXT NOT NULL,
    price REAL NOT NULL
);

CREATE TABLE orders (
    order_id INTEGER PRIMARY KEY,
    customer_id INTEGER NOT NULL,
    order_date TEXT NOT NULL,
    status TEXT NOT NULL,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

CREATE TABLE order_items (
    order_item_id INTEGER PRIMARY KEY,
    order_id INTEGER NOT NULL,
    product_id INTEGER NOT NULL,
    quantity INTEGER NOT NULL,
    unit_price REAL NOT NULL,
    FOREIGN KEY (order_id) REFERENCES orders(order_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);

INSERT INTO customers (customer_id, customer_name, city, state, signup_date) VALUES
(1, 'Aarav Sharma', 'Delhi', 'Delhi', '2025-01-12'),
(2, 'Meera Iyer', 'Bengaluru', 'Karnataka', '2025-02-08'),
(3, 'Kabir Khan', 'Mumbai', 'Maharashtra', '2025-03-19'),
(4, 'Ananya Rao', 'Hyderabad', 'Telangana', '2025-04-05'),
(5, 'Rohan Gupta', 'Pune', 'Maharashtra', '2025-05-22'),
(6, 'Priya Nair', NULL, 'Kerala', '2025-06-02');

INSERT INTO products (product_id, product_name, category, price) VALUES
(101, 'Wireless Mouse', 'Electronics', 799.00),
(102, 'Bluetooth Headphones', 'Electronics', 2499.00),
(103, 'Cotton T-Shirt', 'Fashion', 599.00),
(104, 'Running Shoes', 'Fashion', 3199.00),
(105, 'Coffee Mug', 'Home', 349.00),
(106, 'Desk Lamp', 'Home', 1199.00);

INSERT INTO orders (order_id, customer_id, order_date, status) VALUES
(1001, 1, '2026-01-05', 'Delivered'),
(1002, 2, '2026-01-11', 'Delivered'),
(1003, 1, '2026-01-20', 'Cancelled'),
(1004, 3, '2026-02-02', 'Delivered'),
(1005, 4, '2026-02-13', 'Delivered'),
(1006, 5, '2026-03-08', 'Shipped'),
(1007, 2, '2026-03-15', 'Delivered'),
(1008, 6, '2026-04-01', 'Delivered');

INSERT INTO order_items (order_item_id, order_id, product_id, quantity, unit_price) VALUES
(1, 1001, 101, 2, 799.00),
(2, 1001, 105, 1, 349.00),
(3, 1002, 102, 1, 2499.00),
(4, 1002, 103, 3, 599.00),
(5, 1003, 104, 1, 3199.00),
(6, 1004, 104, 1, 3199.00),
(7, 1004, 106, 2, 1199.00),
(8, 1005, 103, 2, 599.00),
(9, 1005, 105, 4, 349.00),
(10, 1006, 102, 2, 2499.00),
(11, 1007, 101, 1, 799.00),
(12, 1007, 106, 1, 1199.00),
(13, 1008, 105, 2, 349.00);

-- Optimization indexes
CREATE INDEX idx_orders_customer_id ON orders(customer_id);
CREATE INDEX idx_orders_status_date ON orders(status, order_date);
CREATE INDEX idx_order_items_order_id ON order_items(order_id);
CREATE INDEX idx_order_items_product_id ON order_items(product_id);

-- View 1: customer-level revenue analysis
CREATE VIEW customer_lifetime_value AS
SELECT
    c.customer_id,
    c.customer_name,
    COALESCE(c.city, 'Unknown') AS city,
    COUNT(DISTINCT o.order_id) AS completed_orders,
    ROUND(COALESCE(SUM(oi.quantity * oi.unit_price), 0), 2) AS total_revenue
FROM customers c
LEFT JOIN orders o
    ON c.customer_id = o.customer_id
    AND o.status IN ('Delivered', 'Shipped')
LEFT JOIN order_items oi
    ON o.order_id = oi.order_id
GROUP BY c.customer_id, c.customer_name, c.city;

-- View 2: product-level sales analysis
CREATE VIEW product_sales_summary AS
SELECT
    p.product_id,
    p.product_name,
    p.category,
    COALESCE(SUM(CASE WHEN o.status IN ('Delivered', 'Shipped') THEN oi.quantity ELSE 0 END), 0) AS units_sold,
    ROUND(COALESCE(SUM(CASE WHEN o.status IN ('Delivered', 'Shipped') THEN oi.quantity * oi.unit_price ELSE 0 END), 0), 2) AS revenue
FROM products p
LEFT JOIN order_items oi
    ON p.product_id = oi.product_id
LEFT JOIN orders o
    ON oi.order_id = o.order_id
GROUP BY p.product_id, p.product_name, p.category;

-- Query 1: SELECT, WHERE, ORDER BY
SELECT
    order_id,
    customer_id,
    order_date,
    status
FROM orders
WHERE status = 'Delivered'
ORDER BY order_date DESC;

-- Query 2: INNER JOIN for complete order details
SELECT
    o.order_id,
    c.customer_name,
    p.product_name,
    oi.quantity,
    oi.unit_price,
    ROUND(oi.quantity * oi.unit_price, 2) AS line_total
FROM orders o
INNER JOIN customers c ON o.customer_id = c.customer_id
INNER JOIN order_items oi ON o.order_id = oi.order_id
INNER JOIN products p ON oi.product_id = p.product_id
WHERE o.status = 'Delivered'
ORDER BY o.order_id;

-- Query 3: LEFT JOIN to include customers with missing or zero completed revenue
SELECT
    customer_name,
    city,
    completed_orders,
    total_revenue
FROM customer_lifetime_value
ORDER BY total_revenue DESC;

-- Query 4: GROUP BY with SUM and AVG
SELECT
    p.category,
    SUM(oi.quantity) AS units_sold,
    ROUND(SUM(oi.quantity * oi.unit_price), 2) AS category_revenue,
    ROUND(AVG(oi.unit_price), 2) AS average_selling_price
FROM order_items oi
INNER JOIN products p ON oi.product_id = p.product_id
INNER JOIN orders o ON oi.order_id = o.order_id
WHERE o.status IN ('Delivered', 'Shipped')
GROUP BY p.category
ORDER BY category_revenue DESC;

-- Query 5: Subquery to find above-average revenue customers
SELECT
    customer_name,
    total_revenue
FROM customer_lifetime_value
WHERE total_revenue > (
    SELECT AVG(total_revenue)
    FROM customer_lifetime_value
)
ORDER BY total_revenue DESC;

-- Query 6: View usage for top products
SELECT
    product_name,
    category,
    units_sold,
    revenue
FROM product_sales_summary
ORDER BY revenue DESC
LIMIT 5;

-- Query 7: Null handling with COALESCE
SELECT
    customer_id,
    customer_name,
    COALESCE(city, 'Unknown city') AS cleaned_city,
    state
FROM customers
ORDER BY customer_id;
