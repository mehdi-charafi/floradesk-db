-- Query 1: Combining category & plant tables and sort them
SELECT
    p.id,
    p.name AS plant_name,
    c.name AS category_name,
    p.selling_price,
    p.stock,
    p.alert_threshold
FROM plant p
INNER JOIN category c
    ON p.category_id = c.id
ORDER BY p.name ASC;

-- Query 2: Filter only critical stock
SELECT
    p.id,
    p.name AS plant_name,
    c.name AS category_name,
    p.selling_price,
    p.stock,
    p.alert_threshold
FROM plant p
INNER JOIN category c
    ON p.category_id = c.id
WHERE p.stock <= p.alert_threshold
ORDER BY p.name ASC;

-- Query 3: Show each category total of plants
SELECT
    c.id,
    c.name AS category_name,
    COUNT(p.id) AS plant_count
FROM category c
LEFT JOIN plant p
    ON p.category_id = c.id
GROUP BY c.id, c.name
ORDER BY plant_count DESC, c.name ASC;

-- Query 4: Show the stock value of each category
SELECT
    c.id,
    c.name,
    SUM(p.selling_price * p.stock) AS stock_value
FROM category c
LEFT JOIN plant p
    ON p.category_id = c.id
GROUP BY c.id, c.name
ORDER BY stock_value DESC, c.name ASC;

-- Query 5: Show the non ordered Plants
SELECT
    p.id,
    p.name,
    p.selling_price,
    p.stock
FROM plant p
LEFT JOIN order_item oi
    ON oi.plant_id = p.id
WHERE oi.plant_id IS NULL
ORDER BY p.name ASC;

-- Query 6: Show customers with no orders
SELECT
    c.id,
    c.name,
    c.city,
    c.phone,
    c.email
FROM customer c
LEFT JOIN orders o
    ON o.customer_id = c.id
WHERE o.customer_id IS NULL
ORDER BY c.name ASC;

-- Query 7: Show the details of one order
SELECT
    oi.order_id,
    p.name AS plant_name,
    oi.unit_price,
    oi.quantity,
    oi.quantity * oi.unit_price AS subtotal
FROM order_item oi
INNER JOIN orders o
    ON o.id = oi.order_id
INNER JOIN plant p
    ON p.id = oi.plant_id
WHERE oi.order_id = 1;

-- Query 8: Show the total amount of each order
SELECT
    o.order_id,
    SUM(o.quantity * o.unit_price) AS total_amount
FROM order_item o
GROUP BY o.order_id;

-- Query 9: Show the revenue of each city
SELECT
    c.city,
    SUM(oi.quantity * oi.unit_price) AS revenue
FROM orders o
INNER JOIN customer c
    ON o.customer_id = c.id
INNER JOIN order_item oi
    ON oi.order_id = o.id
WHERE o.status = 'delivered'
GROUP BY c.city
ORDER BY revenue DESC;

-- Query 10: Show top 3 selling Plants
SELECT
    p.id,
    p.name,
    SUM(oi.quantity) AS total_quantity
FROM plant p
INNER JOIN order_item oi
    ON oi.plant_id = p.id
GROUP BY p.id, p.name
ORDER BY total_quantity DESC, p.name ASC
LIMIT 3;

-- Query 11: Show the cheapest plant supplier
SELECT
    p.id,
    p.name,
    s.id,
    s.name,
    sp.purchase_price AS min_purchase_price
FROM supplier_plant sp
INNER JOIN plant p
    ON p.id = sp.plant_id
INNER JOIN supplier s
    ON s.id = sp.supplier_id
WHERE NOT EXISTS (
    SELECT 1
    FROM supplier_plant sp2
    WHERE sp2.plant_id = sp.plant_id
      AND sp2.purchase_price < sp.purchase_price
)
ORDER BY p.name ASC, s.name ASC;

-- Query 12: Show the margin of plants
SELECT
    p.id,
    p.name AS plant_name,
    MIN(sp.purchase_price) AS min_purchase_price,
    p.selling_price - MIN(sp.purchase_price) AS margin
FROM plant p
LEFT JOIN supplier_plant sp
    ON sp.plant_id = p.id
GROUP BY p.id, p.name, p.selling_price
ORDER BY margin DESC, p.name ASC;

-- Query 13: Show the most spend customer
SELECT
    c.id,
    c.name,
    SUM(oi.unit_price * oi.quantity) AS total_spent
FROM customer c
LEFT JOIN orders o
    ON o.customer_id = c.id
LEFT JOIN order_item oi
    ON oi.order_id = o.id
WHERE o.status = 'delivered'
GROUP BY c.id, c.name
ORDER BY total_spent DESC, c.name ASC
LIMIT 1;

-- Query 14: Show the critical stock plants
CREATE OR REPLACE VIEW vstockcritique AS
SELECT
    p.id,
    p.name AS plant_name,
    p.stock AS current_stock
FROM plant p
WHERE p.stock <= p.alert_threshold;

SELECT *
FROM vstockcritique
ORDER BY current_stock DESC, plant_name ASC;

-- Query 15:
-- INSERT
INSERT INTO plant (name, selling_price, stock, alert_threshold, category_id)
VALUES ('Aloe Vera Test', 14.50, 12, 4, 1);

-- UPDATE
UPDATE plant
SET
    stock = 10,
    selling_price = 50
WHERE name = 'Aloe Vera Test';

-- DELETE
DELETE FROM plant
WHERE name = 'Aloe Vera Test';