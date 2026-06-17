USE creamjoy_db;

-- 18. Product list report: shows all products alphabetically by flavour and largest size first.
SELECT product_id, flavour, size, unit_price
FROM products
ORDER BY flavour,
  CASE size
    WHEN '5L' THEN 1
    WHEN '2L' THEN 2
    WHEN '1L' THEN 3
    WHEN '300ml' THEN 4
  END;

-- 19. Batch history report: shows all batches from newest to oldest.
SELECT batch_id, batch_number, batch_date, status
FROM batches
ORDER BY batch_date DESC;

-- 20. Delivery staff report: shows staff members whose role is delivery.
SELECT name, role
FROM staff
WHERE role = 'delivery';

-- 21. Low-stock warning report: shows materials below minimum stock.
SELECT material_name, current_stock, minimum_stock
FROM raw_materials
WHERE current_stock < minimum_stock;

-- 22. Batch production totals: shows total units produced per batch.
SELECT b.batch_number, b.batch_date, SUM(bp.quantity_produced) AS total_units_produced
FROM batches b
JOIN batch_products bp ON b.batch_id = bp.batch_id
GROUP BY b.batch_id, b.batch_number, b.batch_date
ORDER BY b.batch_date;

-- 23. Customer order report: shows every order with customer name and payment status.
SELECT o.order_id, c.customer_name, o.order_date, o.payment_status
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
ORDER BY o.order_date DESC;

-- 24. Order line report: shows products ordered, quantity, and line total.
SELECT p.flavour, p.size, ol.quantity, ol.line_total
FROM order_lines ol
JOIN products p ON ol.product_id = p.product_id;

-- 25. Delivery report: shows delivery staff, date, customer, and status.
SELECT d.delivery_id, s.name AS staff_name, d.delivery_date, c.customer_name, d.status
FROM deliveries d
JOIN staff s ON d.staff_id = s.staff_id
JOIN orders o ON d.order_id = o.order_id
JOIN customers c ON o.customer_id = c.customer_id
ORDER BY d.delivery_date DESC;

-- 26. Revenue per customer: shows total completed sales per customer.
SELECT c.customer_name, SUM(o.total_amount) AS total_revenue
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
WHERE o.payment_status = 'completed'
GROUP BY c.customer_id, c.customer_name
ORDER BY total_revenue DESC;

-- 27. Delivery count per staff member: shows how many deliveries each staff member made.
SELECT s.name AS staff_name, COUNT(d.delivery_id) AS delivery_count
FROM staff s
JOIN deliveries d ON s.staff_id = d.staff_id
GROUP BY s.staff_id, s.name
ORDER BY delivery_count DESC;

-- 28. 300ml production by flavour: shows total 300ml units produced per flavour.
SELECT p.flavour, SUM(bp.quantity_produced) AS total_300ml_produced
FROM batch_products bp
JOIN products p ON bp.product_id = p.product_id
WHERE p.size = '300ml'
GROUP BY p.flavour
ORDER BY total_300ml_produced DESC;

-- 29. Repeat credit customers: customers with more than one credit order.
SELECT c.customer_name, COUNT(o.order_id) AS number_of_orders
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
WHERE o.payment_method = 'credit'
GROUP BY c.customer_id, c.customer_name
HAVING COUNT(o.order_id) > 1;

-- 30. Below-average batches: batches whose total production is below the average batch total.
SELECT batch_number, batch_date, total_units
FROM (
  SELECT b.batch_id, b.batch_number, b.batch_date, SUM(bp.quantity_produced) AS total_units
  FROM batches b
  JOIN batch_products bp ON b.batch_id = bp.batch_id
  GROUP BY b.batch_id, b.batch_number, b.batch_date
) AS batch_totals
WHERE total_units < (
  SELECT AVG(total_units)
  FROM (
    SELECT SUM(quantity_produced) AS total_units
    FROM batch_products
    GROUP BY batch_id
  ) AS avg_table
)
ORDER BY total_units ASC;

-- 31. Top five delivered products: shows products most frequently sent out by quantity.
SELECT p.flavour, p.size, SUM(ol.quantity) AS total_quantity_sent
FROM order_lines ol
JOIN products p ON ol.product_id = p.product_id
GROUP BY p.product_id, p.flavour, p.size
ORDER BY total_quantity_sent DESC
LIMIT 5;

-- 32. Expenditure category report: shows total spending per category.
SELECT category, SUM(amount) AS total_spent
FROM expenditures
GROUP BY category
ORDER BY total_spent DESC;
