-- Index on customers.city to speed up WHERE filter
CREATE INDEX idx_customers_city ON customers(city);

-- Index on orders.order_date to speed up date filtering
CREATE INDEX idx_orders_order_date ON orders(order_date);

-- Index on orders.customer_id to speed up the JOIN with customers
CREATE INDEX idx_orders_customer_id ON orders(customer_id);


