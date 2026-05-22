CREATE TABLE customers (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(150) UNIQUE NOT NULL,
    country VARCHAR(50),
    created_at TIMESTAMP DEFAULT NOW()
);
CREATE TABLE products (
    id SERIAL PRIMARY KEY,
    name VARCHAR(150) NOT NULL,
    category VARCHAR(50),
    price NUMERIC(10, 2) NOT NULL,
    stock INTEGER DEFAULT 0
);
CREATE TABLE orders (
    id SERIAL PRIMARY KEY,
    customer_id INTEGER REFERENCES customers(id),
    order_date TIMESTAMP DEFAULT NOW(),
    status VARCHAR(20) DEFAULT 'pending',
    total NUMERIC(10, 2)
);
CREATE TABLE order_items (
    id SERIAL PRIMARY KEY,
    order_id INTEGER REFERENCES orders(id),
    product_id INTEGER REFERENCES products(id),
    quantity INTEGER NOT NULL,
    unit_price NUMERIC(10, 2) NOT NULL
);
INSERT INTO customers (name, email, country) VALUES
('Alice Sharma', 'alice@example.com', 'India'),
('Bob Kumar', 'bob@example.com', 'India'),
('Carol Smith', 'carol@example.com', 'USA'),
('David Lee', 'david@example.com', 'UK'),
('Esha Patel', 'esha@example.com', 'India');
INSERT INTO products (name, category, price, stock) VALUES
('Wireless Mouse', 'Electronics', 599.00, 150),
('Mechanical Keyboard', 'Electronics', 4299.00, 40),
('Coffee Mug', 'Kitchen', 249.00, 200),
('Notebook A5', 'Stationery', 99.00, 500),
('USB-C Cable', 'Electronics', 199.00, 300),
('Desk Lamp', 'Home', 1299.00, 60);
INSERT INTO orders (customer_id, status, total) VALUES
(1, 'completed', 4898.00),
(1, 'pending', 198.00),
(2, 'completed', 1548.00),
(3, 'completed', 4299.00),
(4, 'cancelled', 599.00),
(5, 'completed', 348.00);
INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES
(1, 2, 1, 4299.00),
(1, 1, 1, 599.00),
(2, 5, 1, 199.00),
(2, 4, 1, 99.00),
(3, 6, 1, 1299.00),
(3, 3, 1, 249.00),
(4, 2, 1, 4299.00),
(5, 1, 1, 599.00),
(6, 3, 1, 249.00),
(6, 4, 1, 99.00);