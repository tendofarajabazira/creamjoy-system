```sql
CREATE DATABASE IF NOT EXISTS creamjoy_db;
USE creamjoy_db;

CREATE TABLE staff (
    staff_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    role VARCHAR(50),
    contact VARCHAR(50)
);

CREATE TABLE customers (
    customer_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    phone VARCHAR(50),
    customer_type VARCHAR(50),
    credit_status VARCHAR(50)
);

CREATE TABLE raw_materials (
    material_id INT AUTO_INCREMENT PRIMARY KEY,
    material_name VARCHAR(100) NOT NULL,
    current_stock DECIMAL(10,2),
    minimum_stock DECIMAL(10,2),
    cost_per_unit DECIMAL(10,2)
);

CREATE TABLE products (
    product_id INT AUTO_INCREMENT PRIMARY KEY,
    flavour VARCHAR(50) NOT NULL,
    size VARCHAR(20) NOT NULL,
    unit_price DECIMAL(10,2)
);

CREATE TABLE batches (
    batch_id INT AUTO_INCREMENT PRIMARY KEY,
    batch_number VARCHAR(20) NOT NULL,
    batch_date DATE NOT NULL,
    expiry_date DATE,
    status VARCHAR(50)
);

CREATE TABLE batch_products (
    batch_product_id INT AUTO_INCREMENT PRIMARY KEY,
    batch_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity_produced INT,
    FOREIGN KEY (batch_id) REFERENCES batches(batch_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);

CREATE TABLE batch_materials (
    batch_material_id INT AUTO_INCREMENT PRIMARY KEY,
    batch_id INT NOT NULL,
    material_id INT NOT NULL,
    quantity_used DECIMAL(10,2),
    FOREIGN KEY (batch_id) REFERENCES batches(batch_id),
    FOREIGN KEY (material_id) REFERENCES raw_materials(material_id)
);

CREATE TABLE orders (
    order_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_id INT NOT NULL,
    order_date DATE,
    payment_method VARCHAR(50),
    payment_status VARCHAR(50),
    total_amount DECIMAL(10,2),
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

CREATE TABLE order_lines (
    order_line_id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity INT,
    line_total DECIMAL(10,2),
    FOREIGN KEY (order_id) REFERENCES orders(order_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);

CREATE TABLE deliveries (
    delivery_id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT NOT NULL,
    staff_id INT NOT NULL,
    delivery_date DATE,
    status VARCHAR(50),
    updated_at DATETIME,
    FOREIGN KEY (order_id) REFERENCES orders(order_id),
    FOREIGN KEY (staff_id) REFERENCES staff(staff_id)
);

CREATE TABLE delivery_audit (
    audit_id INT AUTO_INCREMENT PRIMARY KEY,
    delivery_id INT NOT NULL,
    old_status VARCHAR(50),
    new_status VARCHAR(50),
    changed_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    changed_by VARCHAR(100),
    FOREIGN KEY (delivery_id) REFERENCES deliveries(delivery_id)
);

CREATE TABLE expenditures (
    expenditure_id INT AUTO_INCREMENT PRIMARY KEY,
    category VARCHAR(100),
    item_name VARCHAR(100),
    amount DECIMAL(10,2),
    expenditure_date DATE
);

CREATE TABLE credit_accounts (
    credit_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_id INT,
    amount_ugx DECIMAL(10,2),
    payment_status VARCHAR(50),
    notes TEXT,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);
```

