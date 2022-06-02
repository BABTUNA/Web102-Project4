-- Create a customer and return the database-generated identifier.
INSERT INTO customers (email, display_name)
VALUES ('new.customer@example.com', 'New Customer')
RETURNING customer_id, created_at;

-- Read active products with a caller-supplied maximum price.
SELECT product_id, sku, name, price
FROM products
WHERE active = true AND price <= 100.00
ORDER BY price, name;

-- Adjust a price and return the changed row.
UPDATE products
SET price = round(price * 1.05, 2)
WHERE sku = 'KEY-001'
RETURNING sku, name, price;

-- Add stock without replacing the current quantity.
UPDATE inventory
SET quantity = quantity + 10,
    updated_at = now()
WHERE product_id = 1
RETURNING product_id, quantity;

-- Remove an unused pending order before deleting its customer in a later lab.
DELETE FROM order_items
WHERE order_id = 3;

DELETE FROM customer_orders
WHERE order_id = 3 AND status = 'pending'
RETURNING order_id;

-- Restore the deterministic values so the file can be discussed repeatedly.
UPDATE products SET price = 59.00 WHERE sku = 'KEY-001';
UPDATE inventory SET quantity = 25 WHERE product_id = 1;
