-- Inner join: line items with their product descriptions.
SELECT oi.order_id, p.sku, p.name, oi.quantity, oi.unit_price
FROM order_items AS oi
JOIN products AS p ON p.product_id = oi.product_id
ORDER BY oi.order_id, p.sku;

-- Left join: include customers who have never placed an order.
SELECT c.customer_id, c.display_name, count(o.order_id) AS order_count
FROM customers AS c
LEFT JOIN customer_orders AS o ON o.customer_id = c.customer_id
GROUP BY c.customer_id, c.display_name
ORDER BY c.customer_id;

-- Self join: show child categories beside their parent.
SELECT child.name AS category, parent.name AS parent_category
FROM categories AS child
LEFT JOIN categories AS parent ON parent.category_id = child.parent_id
ORDER BY parent.name NULLS FIRST, child.name;

-- Grouped order totals.
SELECT
    o.order_id,
    c.display_name,
    sum(oi.quantity * oi.unit_price) AS order_total
FROM customer_orders AS o
JOIN customers AS c ON c.customer_id = o.customer_id
JOIN order_items AS oi ON oi.order_id = o.order_id
GROUP BY o.order_id, c.display_name
ORDER BY order_total DESC;

-- Cross join: build every category/status reporting combination.
SELECT category.name, status.value AS order_status
FROM categories AS category
CROSS JOIN (VALUES ('pending'), ('paid'), ('shipped')) AS status(value)
ORDER BY category.name, status.value;
