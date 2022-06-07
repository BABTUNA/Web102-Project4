-- Products priced above the active catalog average.
SELECT sku, name, price
FROM products
WHERE active = true
  AND price > (SELECT avg(price) FROM products WHERE active = true)
ORDER BY price DESC;

-- Customers whose lifetime spend is above the customer average.
WITH customer_spend AS (
    SELECT
        c.customer_id,
        c.display_name,
        coalesce(sum(oi.quantity * oi.unit_price), 0) AS total_spend
    FROM customers AS c
    LEFT JOIN customer_orders AS o ON o.customer_id = c.customer_id
    LEFT JOIN order_items AS oi ON oi.order_id = o.order_id
    GROUP BY c.customer_id, c.display_name
)
SELECT display_name, total_spend
FROM customer_spend
WHERE total_spend > (SELECT avg(total_spend) FROM customer_spend)
ORDER BY total_spend DESC;

-- Recursive traversal from each root category.
WITH RECURSIVE category_tree AS (
    SELECT category_id, parent_id, name, name::text AS path, 0 AS depth
    FROM categories
    WHERE parent_id IS NULL

    UNION ALL

    SELECT child.category_id,
           child.parent_id,
           child.name,
           tree.path || ' > ' || child.name,
           tree.depth + 1
    FROM categories AS child
    JOIN category_tree AS tree ON tree.category_id = child.parent_id
)
SELECT category_id, path, depth
FROM category_tree
ORDER BY path;
