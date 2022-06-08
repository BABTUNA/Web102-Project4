CREATE OR REPLACE VIEW product_sales_summary AS
SELECT
    p.product_id,
    p.sku,
    p.name,
    coalesce(sum(oi.quantity), 0)::bigint AS units_sold,
    coalesce(sum(oi.quantity * oi.unit_price), 0)::numeric(12, 2) AS revenue
FROM products AS p
LEFT JOIN order_items AS oi ON oi.product_id = p.product_id
GROUP BY p.product_id, p.sku, p.name;

CREATE OR REPLACE VIEW inventory_status AS
SELECT
    p.product_id,
    p.sku,
    p.name,
    i.quantity,
    CASE
        WHEN i.quantity = 0 THEN 'out_of_stock'
        WHEN i.quantity < 10 THEN 'low_stock'
        ELSE 'in_stock'
    END AS stock_status,
    i.updated_at
FROM products AS p
JOIN inventory AS i ON i.product_id = p.product_id
WHERE p.active = true;

CREATE OR REPLACE VIEW customer_summary AS
SELECT
    c.customer_id,
    c.email,
    c.display_name,
    count(DISTINCT o.order_id) AS order_count,
    coalesce(sum(oi.quantity * oi.unit_price), 0)::numeric(12, 2) AS lifetime_value,
    max(o.ordered_at) AS last_ordered_at
FROM customers AS c
LEFT JOIN customer_orders AS o ON o.customer_id = c.customer_id
LEFT JOIN order_items AS oi ON oi.order_id = o.order_id
GROUP BY c.customer_id, c.email, c.display_name;
