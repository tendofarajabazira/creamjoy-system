```sql
USE creamjoy_db;

-- Staff
INSERT INTO staff (name, role, contact) VALUES
('Jack', 'delivery', '0700000001'),
('Olivia', 'delivery', '0700000002'),
('Florence', 'sales', '0700000003');

-- Customers
INSERT INTO customers
(customer_name, location, phone, customer_type, credit_status)
VALUES
('Shell Kibuye', 'Kampala', '0755680180', 'Supermarket', 'active'),
('Internal Affairs', 'Kampala', '0771934488', 'Government', 'active'),
('Hajjat Bunamwaya', 'Bunamwaya', '0773084184', 'Retailer', 'active');

-- Products
INSERT INTO products
(flavour, size, unit_price)
VALUES
('Millet', '300ml', 1200),
('Vanilla', '300ml', 1200),
('Chocolate', '300ml', 1200),
('Strawberry', '300ml', 1200),
('Mango', '300ml', 1200),
('Millet', '1L', 5000);

-- Raw Materials
INSERT INTO raw_materials
(material_name, current_stock, minimum_stock, cost_per_unit)
VALUES
('Milk', 500, 100, 2000),
('Sugar', 100, 20, 3000),
('Starch', 50, 10, 2500),
('Bottles', 1000, 100, 500);

-- Batches
INSERT INTO batches
(batch_number, batch_date, expiry_date, status)
VALUES
('03', '2025-10-28', '2025-11-11', 'completed'),
('08', '2025-12-17', '2025-12-31', 'completed');

-- Batch Products
INSERT INTO batch_products
(batch_id, product_id, quantity_produced)
VALUES
(1,1,82),
(1,2,76),
(1,3,32),
(2,1,257),
(2,4,240),
(2,2,214);

-- Orders
INSERT INTO orders
(customer_id, order_date, payment_method, payment_status, total_amount)
VALUES
(1,'2025-10-31','cash','completed',8400),
(2,'2025-11-02','cash','completed',30000),
(3,'2025-11-11','credit','pending',12000);

-- Order Lines
INSERT INTO order_lines
(order_id, product_id, quantity, line_total)
VALUES
(1,1,2,2400),
(1,2,2,2400),
(2,6,5,25000),
(3,1,10,12000);

-- Deliveries
INSERT INTO deliveries
(order_id, staff_id, delivery_date, status)
VALUES
(1,1,'2025-10-31','delivered'),
(2,2,'2025-11-02','delivered'),
(3,1,'2025-11-11','pending');

-- Expenditures
INSERT INTO expenditures
(category, item_name, amount, expenditure_date)
VALUES
('Raw Material','Milk',250000,'2025-10-28'),
('Packaging','Bottles',120000,'2025-10-28'),
('Delivery','Transport',80000,'2025-10-28');

-- Credit Accounts
INSERT INTO credit_accounts
(customer_id, amount_ugx, payment_status, notes)
VALUES
(3,12000,'pending','Outstanding balance');
```
