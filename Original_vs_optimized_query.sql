
-- Create Tables

CREATE TABLE customers (
    customer_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100),
    city VARCHAR(100)
);

CREATE TABLE orders (
    order_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_id INT,
    order_date DATE,
    total_amount DECIMAL(10,2),
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);


--Insert Sample Data

INSERT INTO customers (name, city) VALUES
('Ravi Kumar', 'Delhi'),
('Anita Sharma', 'Mumbai'),
('Suresh Reddy', 'Delhi'),
('Priya Singh', 'Bangalore');

INSERT INTO orders (customer_id, order_date, total_amount) VALUES
(1, '2024-01-05', 1200.50),
(2, '2024-01-10', 800.00),
(3, '2024-02-12', 1500.75),
(4, '2024-03-01', 600.00),
(1, '2024-03-15', 2200.00);


--  Original Slow Query

EXPLAIN
SELECT o.order_id, o.order_date, o.total_amount, c.name
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
WHERE c.city = 'Delhi'
  AND o.order_date >= '2024-01-01';


--  Index Creation

CREATE INDEX idx_customers_city ON customers(city);
CREATE INDEX idx_orders_order_date ON orders(order_date);
CREATE INDEX idx_orders_customer_id ON orders(customer_id);


--Optimized Query

EXPLAIN
SELECT o.order_id, o.order_date, o.total_amount, c.name
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
WHERE c.city = 'Delhi'
  AND o.order_date >= '2024-01-01';
